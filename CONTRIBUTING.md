# Contributing to justAudio

`justAudio` is the umbrella repository for the **just** plug-in suite, containing [CONVENTIONS.md](CONVENTIONS.md), the shared templates in [`shared/`](shared), and the product submodules (`justComp`, `justEq`, `justStem`).

## Suite rules and documentation

- Read [CONVENTIONS.md](CONVENTIONS.md) for naming (`justX` / `JUSTX` / `justx`), `just_*` / `JUSTX_*` CMake conventions, file paths, saved-state versioning, and release rules.
- Preserve shipped plug-in identities (`PLUGIN_MANUFACTURER_CODE`, `PLUGIN_CODE`, `BUNDLE_ID`) and preset file extensions; raise `kStateVersion` (with migration on load) if any saved property changes meaning.
- Keep documentation aligned with [docs/PLUGIN_TEMPLATE.md](docs/PLUGIN_TEMPLATE.md) and each plug-in's `docs/DEVELOPMENT.md`.

## Editing shared files

1. Edit the canonical template under [`shared/`](shared) rather than a submodule copy.
2. Propagate changes into the submodules and verify sync:
   ```sh
   python3 shared/sync.py
   python3 shared/sync.py --check
   ```
3. Commit submodule updates first in `justComp`, `justEq`, and `justStem`, then pin the resulting submodule commits in `justAudio`.

## Code style

Follow `.clang-format` (JUCE C++20 style: Allman braces, 4-space indentation, space before call parentheses, 120-column limit) and `.editorconfig`. Run `git clang-format` on new or modified C/C++/Obj-C++ code before committing.

## Building and testing

Isolate local test runs with `JUSTX_DATA_DIR` (`JUSTCOMP_DATA_DIR`, `JUSTEQ_DATA_DIR`, `JUSTSTEM_DATA_DIR`) so presets, caches, and shared memory do not touch user folders. Before opening a pull request, run the affected plug-in's test targets from its `docs/DEVELOPMENT.md`:

- `justComp`: `justcomp_selftest`, `justcomp_uitest`, `justcomp_host_test`
- `justEq`: `justeq_selftest`, `justeq_uitest`, `justeq_host_test`, `justeq_daw_test`
- `justStem`: `juststem_cli analyze-selftest` / `selftest` / `midi-selftest`, `juststem_uitest`, `juststem_host_test`

## Commits and pull requests

- Keep commits focused per fix with clear imperative subjects.
- Run `python3 shared/sync.py --check` before submitting changes that touch `shared/` or submodule code.
