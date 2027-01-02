# syslog-ng for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/syslog-ng-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/syslog-ng-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/syslog-ng-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/syslog-ng-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/syslog-ng-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/syslog-ng-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/syslog-ng-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/syslog-ng-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/syslog-ng-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/syslog-ng-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/syslog-ng-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/syslog-ng-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18135/badge)](https://www.bestpractices.dev/projects/18135)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fsyslog-ng%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/syslog-ng-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fsyslog-ng%2Fsupply-chain.json)](https://github.com/dgcosenza/syslog-ng-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fsyslog-ng%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/syslog-ng-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/syslog-ng-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/syslog-ng-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/syslog-ng-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/syslog-ng-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/syslog-ng-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/syslog-ng-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/syslog-ng-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/syslog-ng-docker?label=version&logo=github)](https://github.com/dgcosenza/syslog-ng-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/syslog-ng-docker?label=released&logo=github)](https://github.com/dgcosenza/syslog-ng-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/syslog-ng-docker?logo=github)](https://github.com/dgcosenza/syslog-ng-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/syslog-ng?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/syslog-ng)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/syslog-ng/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/syslog-ng)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/syslog-ng-docker/pkgs/container/syslog-ng)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/syslog-ng-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-GPL--2.0--or--later-green?logo=opensourceinitiative&logoColor=white)](https://github.com/syslog-ng/syslog-ng/blob/master/COPYING)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/syslog-ng-docker?logo=github)](https://github.com/dgcosenza/syslog-ng-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Observability & Alerts):** Centralized log collector and router that ingests syslog, TLS, JSON, and HTTP events from servers and network gear, filters them, and forwards them to storage or SIEMs.

A source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [syslog-ng](https://www.syslog-ng.com/) compiled with OpenSSL TLS, JSON, HTTP destination, PCRE2, and system `libivykis`. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/syslog-ng`](https://hub.docker.com/r/dgcosenza/syslog-ng)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/syslog-ng`](https://github.com/dgcosenza/syslog-ng-docker/pkgs/container/syslog-ng) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/syslog-ng`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/syslog-ng-docker`](https://github.com/dgcosenza/syslog-ng-docker)
- **Upstream Application:** [`syslog-ng/syslog-ng`](https://www.syslog-ng.com/) (`GPL-2.0-or-later`)

---

## Overview

`dgcosenza/syslog-ng` compiles official verified `syslog-ng` releases natively on `linux/amd64` and `linux/arm64`:

- **Rootless & read-only rootfs ready:** Runs as `USER syslogng` (`1000:1000`) with `--no-caps`, verified under `--read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **Drop-in config extensibility:** Mount custom `*.conf` files into `/etc/syslog-ng/conf.d/` or replace `/etc/syslog-ng/syslog-ng.conf`.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| syslog-ng | `4.13.1` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 40.0 MB, arm64: 40.4 MB` |
| Last verified build (UTC) | `2027-01-02` |
| Published multi-arch digest | `dgcosenza/syslog-ng@sha256:4ba3b6d8927a8e26f595a2b47b239ac4a250ddb7c16a768c9ee844bb846a1769` |
| GHCR mirror | `ghcr.io/dgcosenza/syslog-ng@sha256:4ba3b6d8927a8e26f595a2b47b239ac4a250ddb7c16a768c9ee844bb846a1769` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/syslog-ng@sha256:4ba3b6d8927a8e26f595a2b47b239ac4a250ddb7c16a768c9ee844bb846a1769` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (22 upstream-unfixed) |

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-12064`, `CVE-2026-137717`, `CVE-2026-144713`, `CVE-2026-144715`, `CVE-2026-146838` (+12 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/syslog-ng`), **GHCR** (`ghcr.io/dgcosenza/syslog-ng`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/syslog-ng`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/syslog-ng-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `4.13.1-20261214`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `4.13.1`) | Moving | Latest Debian 13 rebuild of that syslog-ng release. |
| `4` | Moving | Latest verified syslog-ng 4.x build. |
| `latest` | Moving | Latest verified syslog-ng build. |

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/syslog-ng:4.13.1@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/syslog-ng:4.13.1@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/syslog-ng:4.13.1@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Source-built, end-to-end TCP syslog smoke-tested (`--read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Source-built, end-to-end TCP syslog smoke-tested (`--read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

```bash
docker run -d --name syslog-ng \
  --restart unless-stopped \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /run/syslog-ng:uid=1000,gid=1000,mode=0750 \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  -v syslog_logs:/var/log/syslog-ng \
  -v syslog_state:/var/lib/syslog-ng \
  -p 5514:5514/udp \
  -p 6601:6601/tcp \
  dgcosenza/syslog-ng:latest
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/syslog-ng-docker/blob/main/docker-compose.example.yml) for a hardened compose configuration.

---

## Configuration

### Ports & Volumes

| Resource | Details | Purpose |
| --- | --- | --- |
| `5514/udp` | Unprivileged UDP syslog | Default UDP syslog listener |
| `6601/tcp` | Unprivileged TCP syslog | Default TCP syslog listener |
| `6514/tcp` | Syslog over TLS (RFC 5425) | Optional TLS listener configured via `/etc/syslog-ng/conf.d/` |
| `/var/log/syslog-ng` | Owner `syslogng:syslogng` (`1000:1000`) | Default log output directory (`messages.log`) |
| `/var/lib/syslog-ng` | Owner `syslogng:syslogng` (`1000:1000`) | Persistent state (`syslog-ng.persist`) |
| `/etc/syslog-ng/conf.d` | Read-only config drop-in | Additional `*.conf` rules automatically included |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD ["/usr/local/sbin/syslog-ng-ctl", "--control=/run/syslog-ng/syslog-ng.ctl", "healthcheck", "--timeout=5"]
```

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/syslog-ng-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/syslog-ng:latest

gh attestation verify oci://ghcr.io/dgcosenza/syslog-ng:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/syslog-ng-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/syslog-ng-docker.git
cd syslog-ng-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/syslog-ng:local \
  .

./tests/smoke.sh dgcosenza/syslog-ng:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/syslog-ng-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application (syslog-ng):** `GPL-2.0-or-later` - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/syslog-ng-docker/blob/main/THIRD-PARTY-NOTICES.md) and [upstream license](https://github.com/syslog-ng/syslog-ng/blob/master/COPYING).
