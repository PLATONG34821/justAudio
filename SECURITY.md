# Security Policy

## Scope

This policy covers `justAudio` and the **just** plug-in suite (`justComp`, `justEq`, and `justStem`), including:

- Audio/media decoders (including `justStem`'s FAAD2 M4A/AAC decoder and optional `yt-dlp` / Deno downloads)
- Archive, installer, and model asset handling
- Daily GitHub release update checks (`UpdateCheck`)
- Cross-instance shared-memory IPC (`InstanceShare` in `justEq`)
- CI/CD and submodule sync workflows (`shared-check.yml`, `update-submodules.yml`, `build.yml`)

## Supported versions

Security fixes land on `main` and ship in the latest tagged release of each affected repository.

## Reporting a vulnerability

**Do not** open a public GitHub issue for security vulnerabilities. Report issues privately using GitHub's **Report a vulnerability** (Private Vulnerability Reporting / Security Advisories) flow on the affected repository (`justAudio`, `justComp`, `justEq`, or `justStem`).

Include:

- Affected repository, component, and version or commit SHA
- Minimal reproduction steps or sample input
- Impact assessment and any suggested fix

## Release and download integrity

- All AI processing runs locally and offline; plug-ins never upload audio.
- Update checks fetch only the latest GitHub release tag once per day and can be disabled with `JUSTX_NO_UPDATE_CHECK=1` (or `JUSTX_DATA_DIR`).
- Tagged releases publish `SHA256SUMS` covering all zip archives and macOS `.pkg` installers.
- JUCE `8.0.15` (and `justStem`'s FAAD2, Signalsmith Stretch/Linear, ONNX Runtime, AI models, `yt-dlp`, and Deno downloads) are verified against pinned SHA-256 checksums.
- CI workflows isolate credentials: `JUSTAUDIO_READ_TOKEN` is scoped to read-only submodule checkouts in `shared-check.yml`, and `JUSTAUDIO_SYNC_TOKEN` is restricted to `notify-justaudio.yml` / `update-submodules.yml`.
