# Changelog

All notable changes to `dgcosenza/syslog-ng` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [4.13.1] - 2026-12-14

### Automated Daily Build
- Verified components: syslog-ng `4.13.1`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (13 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/syslog-ng@sha256:12d60620e6cde653c4a2c0d0f0389f4c23ac0082fa3258c5f2f6c90ab27d4085` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
