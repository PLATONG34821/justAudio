# Security Policy

## Scope

This policy applies to `justAudio` and the **just** plug-in suite (`justComp`, `justEq`, and `justStem`), including audio/media decoders, archive and model installers, automatic update checks, cross-instance shared-memory IPC, and CI/release workflows.

## Supported versions

Security fixes are applied to `main` and shipped in the latest tagged releases of each repository.

## Reporting a vulnerability

Please **do not** open a public issue for security vulnerabilities. Report suspected issues privately using GitHub's **Report a vulnerability** (Private Vulnerability Reporting / Security Advisories) flow on the affected repository (`justAudio`, `justComp`, `justEq`, or `justStem`).

Please include:
- The affected repository, component, and version or commit SHA
- Minimal reproduction steps or sample input
- Impact assessment and any suggested remediation

## Release and download integrity

- Tagged releases publish `SHA256SUMS` for build artefacts and installer packages.
- `justStem` verifies pinned SHA-256 digests when downloading ONNX/Core ML model assets and external helper binaries (`yt-dlp`, Deno).
