#!/usr/bin/env bash
# Smoke test for dgcosenza/syslog-ng.
# Verifies rootless + read-only + cap_drop ALL execution (uid 1000),
# syslog-ng-ctl healthcheck, and end-to-end TCP syslog ingestion on port 6601.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/syslog-ng:latest}}"
NAME="${NAME:-syslog-ng-smoke}"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "== 1. Hardened rootless + read-only run (uid 1000, cap_drop ALL)"
docker run -d --name "$NAME" \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /var/log/syslog-ng:uid=1000,gid=1000,mode=0750 \
  --tmpfs /var/lib/syslog-ng:uid=1000,gid=1000,mode=0750 \
  --tmpfs /run/syslog-ng:uid=1000,gid=1000,mode=0750 \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  "$IMAGE"

for _ in $(seq 1 30); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$NAME"; exit 1; }
  sleep 2
done
test "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" = "healthy"
test "$(docker exec "$NAME" id -u)" = "1000"

echo "== 2. Send real RFC syslog message over TCP 6601 and verify ingestion"
docker exec "$NAME" bash -c 'printf "<134>Dec 14 00:00:00 smoke-host smoke-app: fnx-syslog-smoke-ok\n" > /dev/tcp/127.0.0.1/6601'
sleep 2
docker exec "$NAME" grep -q "fnx-syslog-smoke-ok" /var/log/syslog-ng/messages.log

echo "== 3. Version check"
docker exec "$NAME" syslog-ng --version
echo "Smoke test passed."
