# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG SYSLOG_NG_VERSION=4.13.1
ARG SYSLOG_NG_SHA256=aba5e2d59185974c6fcfa3ea0b9841d51e11d5ed5563809aa2049cb3993db13b

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/syslog-ng-docker"

# ---- Stage 1: compile syslog-ng from verified official release tarball -----
FROM ${DEBIAN_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG SYSLOG_NG_VERSION
ARG SYSLOG_NG_SHA256
ARG DEBIAN_FRONTEND=noninteractive

WORKDIR /usr/src/syslog-ng

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        bison \
        build-essential \
        ca-certificates \
        curl \
        flex \
        libcap-dev \
        libcurl4-openssl-dev \
        libglib2.0-dev \
        libivykis-dev \
        libjson-c-dev \
        libnet1-dev \
        libpcre2-dev \
        libssl-dev \
        pkg-config; \
    rm -rf /var/lib/apt/lists/*; \
    curl -fsSL --retry 3 \
        "https://github.com/syslog-ng/syslog-ng/releases/download/syslog-ng-${SYSLOG_NG_VERSION}/syslog-ng-${SYSLOG_NG_VERSION}.tar.gz" \
        -o /tmp/syslog-ng.tar.gz; \
    printf '%s  /tmp/syslog-ng.tar.gz\n' "${SYSLOG_NG_SHA256}" | sha256sum -c -; \
    tar -xzf /tmp/syslog-ng.tar.gz -C /usr/src/syslog-ng --strip-components=1; \
    rm -f /tmp/syslog-ng.tar.gz; \
    ./configure \
        --prefix=/usr/local \
        --sysconfdir=/etc/syslog-ng \
        --localstatedir=/var/lib/syslog-ng \
        --with-pidfile-dir=/run/syslog-ng \
        --with-ivykis=system \
        --enable-ssl \
        --enable-json \
        --enable-http \
        --disable-java \
        --disable-python \
        --disable-mongodb \
        --disable-riemann \
        --disable-amqp \
        --disable-stomp \
        --disable-smtp \
        --disable-mqtt \
        --disable-afsnmp \
        --disable-kafka \
        --disable-geoip2 \
        --disable-sql \
        --disable-systemd \
        --disable-grpc \
        --disable-cloud-auth \
        --disable-manpages; \
    make -j"$(nproc)"; \
    make install DESTDIR=/staging; \
    rm -rf \
        /staging/usr/local/include \
        /staging/usr/local/lib/pkgconfig \
        /staging/usr/local/share/man; \
    find /staging \( -name '*.la' -o -name '*.a' \) -delete; \
    find /staging/usr/local/bin /staging/usr/local/sbin /staging/usr/local/lib \
        -type f \( -executable -o -name '*.so*' \) -exec strip --strip-unneeded '{}' + 2>/dev/null || true; \
    install -d /staging/usr/share/doc/syslog-ng-notices; \
    install -m 0644 COPYING GPL.txt LGPL.txt /staging/usr/share/doc/syslog-ng-notices/

# ---- Stage 2: hardened, rootless Debian 13 runtime -------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        libcap2 \
        libcurl4t64 \
        libglib2.0-0t64 \
        libivykis0t64 \
        libjson-c5 \
        libnet1 \
        libpcre2-8-0 \
        libssl3t64 \
        tini \
        tzdata; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*; \
    groupadd --gid 1000 syslogng; \
    useradd --uid 1000 --gid 1000 --home-dir /var/lib/syslog-ng --no-create-home --shell /usr/sbin/nologin syslogng; \
    install -d -o syslogng -g syslogng -m 0750 /var/log/syslog-ng /var/lib/syslog-ng /run/syslog-ng; \
    install -d -m 0755 /etc/syslog-ng/conf.d

COPY --from=builder /staging/usr/local/ /usr/local/
COPY --from=builder /staging/etc/syslog-ng/ /etc/syslog-ng/
COPY --from=builder /staging/usr/share/doc/syslog-ng-notices/ /usr/share/doc/syslog-ng-notices/
COPY syslog-ng.conf /etc/syslog-ng/syslog-ng.conf

RUN set -eux; \
    ldconfig; \
    if ldd /usr/local/sbin/syslog-ng /usr/local/sbin/syslog-ng-ctl | grep 'not found'; then exit 1; fi; \
    /usr/local/sbin/syslog-ng --version; \
    /usr/local/sbin/syslog-ng --syntax-only --cfgfile=/etc/syslog-ng/syslog-ng.conf

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG SYSLOG_NG_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    TZ=Etc/UTC

VOLUME ["/var/log/syslog-ng", "/var/lib/syslog-ng"]
EXPOSE 5514/udp 6601/tcp 6514/tcp

USER syslogng

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD ["/usr/local/sbin/syslog-ng-ctl", "--control=/run/syslog-ng/syslog-ng.ctl", "healthcheck", "--timeout=5"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/sbin/syslog-ng"]
CMD ["-F", "--no-caps", "--control=/run/syslog-ng/syslog-ng.ctl", "--persist-file=/var/lib/syslog-ng/syslog-ng.persist", "--pidfile=/run/syslog-ng/syslog-ng.pid"]

LABEL org.opencontainers.image.title="syslog-ng (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch syslog-ng log collector compiled from official source on Debian 13 (trixie-slim) with TLS, JSON, and HTTP support, maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/syslog-ng" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${SYSLOG_NG_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="GPL-2.0-or-later AND MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.syslog_ng.upstream_version="${SYSLOG_NG_VERSION}"
