# Contributing to justAudio

`justAudio` is the umbrella repository for the **just** plug-in suite, containing [CONVENTIONS.md](CONVENTIONS.md), canonical shared files under [`shared/`](shared), and the product submodules (`justComp`, `justEq`, `justStem`).

## Suite rules

- Read [CONVENTIONS.md](CONVENTIONS.md) for naming (`justX` / `JUSTX` / `justx`), `JUSTX_*` CMake options, disk paths, saved-state versioning, and release steps.
- Never change shipped plug-in identifiers (`COMPANY_NAME`, `PLUGIN_MANUFACTURER_CODE`, `PLUGIN_CODE`, `BUNDLE_ID`, AU type) or existing preset extensions (`.jcpreset`, `.jeqpreset`).
- Bump `kStateVersion` and write a load migration whenever a saved property changes meaning.
- Keep plug-in `README.md` and `docs/DEVELOPMENT.md` aligned with [docs/PLUGIN_TEMPLATE.md](docs/PLUGIN_TEMPLATE.md).

## Editing shared files

1. Edit the canonical template under [`shared/`](shared), not a copy inside a submodule.
2. Propagate changes into the submodules and verify sync:
   ```sh
   python3 shared/sync.py
   python3 shared/sync.py --check
   ```
3. Commit and push changes inside the affected submodules (`justComp`, `justEq`, `justStem`) first, then update the submodule pointers in `justAudio` (or let [Update Submodules](.github/workflows/update-submodules.yml) do it automatically on push to `main`).

## Code style

Follow `.clang-format` (JUCE C++20 style: Allman braces, 4 spaces, space before call parentheses, 120-column limit) and `.editorconfig`. Run `git clang-format` on new or modified C/C++/Obj-C++ code before committing.

## Building and testing

Pass `-DJUSTX_INSTALL_PLUGINS=OFF` when configuring if you do not want builds copied into your user plug-in folders. Isolate test runs with `JUSTX_DATA_DIR` (`JUSTCOMP_DATA_DIR`, `JUSTEQ_DATA_DIR`, `JUSTSTEM_DATA_DIR`) so tests do not touch user presets, caches, or shared memory (this also disables update checks; `JUSTX_NO_UPDATE_CHECK=1` disables them standalone).

Before opening a pull request, run the affected plug-in's test targets from its `docs/DEVELOPMENT.md`:

| Plug-in | Test targets |
| --- | --- |
| `justComp` | `justcomp_selftest`, `justcomp_uitest`, `justcomp_host_test` |
| `justEq` | `justeq_selftest`, `justeq_uitest`, `justeq_host_test`, `justeq_daw_test` |
| `justStem` | `juststem_cli` (`analyze-selftest`, `selftest`, `midi-selftest`), `juststem_uitest`, `juststem_host_test` |

## Pull requests

- Keep each commit focused on one fix with a clear imperative message.
- Run `python3 shared/sync.py --check` before submitting changes that touch `shared/` or submodule files.
- Ensure CI ([Shared files in sync](.github/workflows/shared-check.yml) and each submodule's `build.yml`) passes before merging.
