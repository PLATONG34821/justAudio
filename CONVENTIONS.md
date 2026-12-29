# just plug-in conventions

Rules every plug-in in the **just** suite follows so they build, look, and behave like one family.

## Shared files

All 44 canonical shared files listed in [`shared/sync.py`](shared/sync.py) (`MANIFEST`) live under [`shared/`](shared). Run `python3 shared/sync.py` to copy them into the submodules, and `python3 shared/sync.py --check` to detect drift (enforced in CI by [Shared files in sync](.github/workflows/shared-check.yml)).

In `shared/`, product names are written `justX` / `JUSTX` / `justx`; `sync.py` substitutes `justComp` / `JUSTCOMP` / `justcomp` and so on. Edit only in `shared/`, sync, then commit in each submodule before updating `justAudio`.

| # | File in `shared/` | Used by | Purpose |
| --- | --- | --- | --- |
| 1 | `src/core/AnalysisMath.h` | justComp, justEq | Shared spectral/dB/smoothing math and NaN-safe `clampf` |
| 2 | `src/core/DenseLayer.h` | justComp, justEq | Shared Eigen dense neural-network layer (`denseLayer`) and `silu` |
| 3 | `src/core/FeatureAnalyzer.h` | justComp, justEq | 10 ms feature extraction & spectrum/envelope accumulation |
| 4 | `src/core/FeatureAnalyzer.cpp` | justComp, justEq | `FeatureAnalyzer` implementation |
| 5 | `src/core/Loudness.h` | justComp, justEq | K-weighting filter coefficients (EBU R128 / BS.1770) |
| 6 | `src/core/SourceProfile.h` | justComp, justEq | Append-only `SourceProfile` enum and names |
| 7 | `src/io/SupportPaths.h` | all | `paths::supportRoot()`, `paths::support()`, `paths::presets()`, `paths::dataOverride()`, `updateCheckDisabled()`, `pinPluginBinary()` |
| 8 | `src/io/UpdateCheck.h` | all | Daily GitHub release check interface |
| 9 | `src/io/UpdateCheck.cpp` | all | Cached GitHub release check implementation |
| 10 | `src/plugin/MessageBridge.h` | all | Safe worker→message-thread posting, lifetime gate, `Ticker`, and off-thread cleanup |
| 11 | `src/plugin/StateParameters.h` | justComp, justEq | APVTS parameter sanitization and snapped value restoration |
| 12 | `src/plugin/ui/Gauge.h` | justComp, justStem | Horizontal bar / meter gauge widget |
| 13 | `src/plugin/ui/Gauge.cpp` | justComp, justStem | `Gauge` implementation |
| 14 | `src/plugin/ui/ParameterWidgets.h` | justComp, justEq | Shared parameter rotary knob, choice menu, segmented tabs, wheel stepping, and text formatting |
| 15 | `src/plugin/ui/ParameterWidgets.cpp` | justComp, justEq | `ParameterWidgets` implementation |
| 16 | `src/plugin/ui/PresetMenu.h` | justComp, justEq | Preset dropdown actions (save, delete, reveal, factory) |
| 17 | `src/plugin/ui/ThemeButtons.h` | all | `PillButton` and `DashboardLookAndFeel` declarations |
| 18 | `src/plugin/ui/ThemeButtons.cpp` | all | `PillButton` and `DashboardLookAndFeel` implementation |
| 19 | `src/plugin/ui/ThemeCore.h` | all | `BasePalette`, Inter font ownership, `capsFont`, backgrounds, cards, tooltips, Phosphor icons |
| 20 | `src/plugin/ui/ThemeCore.cpp` | all | `ThemeCore` implementation |
| 21 | `tools/AnalyzerChecks.h` | justComp, justEq | `FeatureAnalyzer` / `AnalysisMath` regression checks |
| 22 | `tools/Check.h` | all | `check()` / `finishChecks()` test helpers |
| 23 | `tools/StateChecks.h` | justComp, justEq | `StateParameters` roundtrip, malformed-state, and preset save checks |
| 24 | `tools/UiTest.h` | all | `waitFor`, PNG snapshot verification, `findChild`, `findButton` |
| 25 | `tools/WavReader.h` | justComp, justEq | Shared JUCE WAV segment/file reader for offline tools |
| 26 | `tools/host_test.cpp` | all | Real VST3 / AU hosting checks (`justEq` also adds `tools/daw_test.cpp`) |
| 27 | `cmake/SuiteCli.cmake` | all | Shared pinned CLI11 `FetchContent` for developer tools |
| 28 | `cmake/SuiteCore.cmake` | justComp, justEq | Shared pinned `Eigen` + `xsimd` `FetchContent` and core library helpers |
| 29 | `cmake/SuitePackaging.cmake` | all | Shared plug-in target wiring, license copying, macOS ad-hoc codesign, and local install (`justStem` adds ONNX Runtime & models in `cmake/Packaging.cmake`) |
| 30 | `cmake/SuitePlatform.cmake` | all | Platform defaults (`SUITE_MACOS_MINIMUM`, default `12.0`, `14.0` in `justStem`) and `arm64` / static MSVC runtime policy |
| 31 | `cmake/SuiteSetup.cmake` | all | Compiler visibility/C++20 policy and pinned JUCE `8.0.15` `FetchContent` |
| 32 | `cmake/SuiteTargets.cmake` | all | `justx_add_fonts`, pinned `Neargye/semver`, and `justx_juce_settings` |
| 33 | `.github/workflows/build.yml` | justComp, justEq | CI (Linux on pull requests and `main`; macOS, Windows and Linux on `v*` tags and manual runs), `pluginval`, `auval`, `vtool` minos check, release zips & `.pkg` (`justStem` adds models & Standalone) |
| 34 | `.github/workflows/notify-justaudio.yml` | all | Triggers `justAudio` `submodule-updated` dispatch on push to `main` via `JUSTAUDIO_SYNC_TOKEN` |
| 35 | `.clang-format` | all | JUCE C++20 formatting rules |
| 36 | `.editorconfig` | all | Line endings, indentation, and charset |
| 37 | `.gitignore` | justComp, justEq | Build and IDE ignores (`justStem` also ignores models and test audio) |
| 38 | `src/plugin/PresetSelection.h` | justComp, justEq | Current program and preset name, with rollback on failed preset writes |
| 39 | `src/plugin/ui/EditorHeader.h` | justComp, justEq | Header and readout alert controls |
| 40 | `src/plugin/ui/EditorHeader.cpp` | justComp, justEq | Presets, Undo/Redo, A/B, Learn, Bypass, warnings and update notices |
| 41 | `src/plugin/ui/EditorLayout.h` | justComp, justEq | Button setup, typed `TabStrip` and glass `ControlPanel` layout |
| 42 | `src/plugin/ui/LearnPanel.h` | justComp, justEq | Match Reference control and result display style |
| 43 | `src/plugin/ui/LearnPanel.cpp` | justComp, justEq | Asynchronous reference file chooser and Smart Learn result painting |
| 44 | `tools/EditorChecks.h` | justComp, justEq | Shared UI checks for tab order, Learn/Cancel, Bypass, history, A/B copy and warning fixes |

### CI tokens

- `JUSTAUDIO_SYNC_TOKEN`: used by `notify-justaudio.yml` in each plug-in repo and by `.github/workflows/update-submodules.yml` in `justAudio` to update submodule pointers on `main`.
- `JUSTAUDIO_READ_TOKEN`: optional read-only token used by `.github/workflows/shared-check.yml` to check out submodules (falls back to `JUSTAUDIO_SYNC_TOKEN`, then `github.token`).

## Shared analysis and UI behavior

- `FeatureAnalyzer.{h,cpp}` and `AnalysisMath.h` provide the 10 ms feature pipeline for `justComp` and `justEq`. Thin `Analyzer.h` wrappers keep product learning limits (1500/2000 frames) and meter windows. Keep feature vector ordering stable because trained models depend on it. Non-finite input samples are treated as silence.
- `Loudness.h` provides EBU R128 / ITU-R BS.1770 K-weighting coefficients to `justComp` and `justEq` (`justStem` uses `libebur128`).
- `StateParameters.h` sanitizes saved parameter values before APVTS state replacement and restores snapped values without host notifications. Product-specific learned state, undo history, and migrations stay in each processor.
- `ThemeCore` font ownership lasts for the lifetime of each `LookAndFeel`. `ThemeButtons.{h,cpp}`, `Gauge.{h,cpp}`, `ParameterWidgets.{h,cpp}`, and `PresetMenu.h` share controls and preset actions; factory preset lists and extensions stay in each plug-in. `justComp` keeps its custom Peak label.
- `EditorHeader`, `AlertBar`, `TabStrip`, `ControlPanel` and `LearnPanel` own the common editor behavior for `justComp` and `justEq`. Buttons remain direct children of the editor. List tabs in display order with explicit page IDs, not enum indices. Keep the visualizers, readouts, product-specific controls and warning fixes in each plug-in. Exercise shared controls in `tools/EditorChecks.h` via both UI test targets.
- `MessageBridge.h` centralizes safe worker→message-thread callbacks, lifetime gating, and periodic UI/processor dispatch across all three plug-ins.
- `SuitePlatform.cmake` and `SuiteSetup.cmake` pin JUCE `8.0.15` (with SHA-256 verification), set C++20, hidden symbol visibility, macOS `arm64` (`SUITE_MACOS_MINIMUM` = `12.0` default, `14.0` in `justStem` for ONNX Runtime), and static MSVC runtime (`/MT`). `SuiteCore.cmake`, `SuiteTargets.cmake`, and `SuitePackaging.cmake` configure `Eigen`/`xsimd`, embedded Inter fonts, licenses, ad-hoc signing, and shared JUCE target definitions.

## Identity (never change a shipped value)

DAW hosts store these identifiers inside project files. Changing any shipped value breaks existing sessions.

| Field | justComp | justEq | justStem |
| --- | --- | --- | --- |
| `COMPANY_NAME` | `just` | `just` | `just` |
| `PLUGIN_MANUFACTURER_CODE` | `Cvtl` | `Cvtl` | `Cvtl` |
| `PLUGIN_CODE` | `Jc01` | `Je01` | `Ctst` (legacy) |
| AU type | `aumf` (MusicEffect: MIDI in) | `aufx` (Effect) | `aufx` (Effect) |
| `BUNDLE_ID` | `com.justcomp.justcomp` | `com.justeq.justeq` | `com.juststem.juststem` |

New plug-ins must use `COMPANY_NAME = just`, `PLUGIN_MANUFACTURER_CODE = Cvtl`, `PLUGIN_CODE = J<letter>NN` (unused letter, `01` first), and `BUNDLE_ID = com.just<name>.just<name>`.

## Naming conventions

- **CMake:** `project(justX VERSION ...)`, targets `justx_core`, `justx_fonts`, `justx_selftest` (`juststem_cli` in `justStem`), `justx_uitest`, `justx_host_test` (plus `justeq_daw_test` in `justEq`), helper `justx_package`, and options `JUSTX_*` (e.g., `JUSTX_INSTALL_PLUGINS`, `ON` by default).
- **C++:** namespace `justx`, processor `justXProcessor`, version macro `JUSTX_VERSION` (from CMake `PROJECT_VERSION`).
- **Git tags:** `vMAJOR.MINOR.PATCH` matching `CMakeLists.txt`; a suffix such as `v0.1.0-rc1` creates a GitHub prerelease.

## Files on disk

| What | Location |
| --- | --- |
| Support data (caches, update check, shared memory) | `paths::supportRoot()`: `~/Library/Application Support/justX` (macOS), `%APPDATA%\justX` (Windows), `~/.config/justX` (Linux) |
| User presets | `paths::presets()`: `~/Library/Audio/Presets/justX` (macOS), `%APPDATA%\Audio\Presets\justX` (Windows), `~/.config/Audio/Presets/justX` (Linux), or `<JUSTX_DATA_DIR>/presets` |
| Preset files | XML from `createStateXml()`: `.jcpreset` (`justComp`), `.jeqpreset` (`justEq`), `.j<code>preset` for new plug-ins |

## Environment variables

| Variable | Effect |
| --- | --- |
| `JUSTX_NO_UPDATE_CHECK` | Disables the daily GitHub release check when non-empty and not `0` (set in CI) |
| `JUSTX_DATA_DIR` | Absolute directory override: redirects `support/` and `presets/` away from user folders and disables update checks |

## Saved state

- Every DAW session and preset stores `stateVersion` (`kStateVersion` in the processor, currently `1`; older sessions without it read as `0`).
- Increment `kStateVersion` and migrate on load whenever a saved property changes meaning; otherwise only add new properties.
- `SourceProfile` (`shared/src/core/SourceProfile.h`) is saved as an integer and is strictly append-only across the suite. Each plug-in's classifier uses a leading subset (`kNumProfiles`: `9` in `justEq`, `12` in `justComp`).

## Code style

- Use `.clang-format` (JUCE C++20 style: Allman braces, 4 spaces, space before call parentheses, 120-column limit) and `.editorconfig`.
- Run `git clang-format` on new or modified C/C++/Obj-C++ code before committing. Keep comments concise and focused on why.

## Documentation

Keep every plug-in's `README.md` and `docs/DEVELOPMENT.md` aligned with the section order and tables in [docs/PLUGIN_TEMPLATE.md](docs/PLUGIN_TEMPLATE.md).

## Standard test suite

Every plug-in provides:

- `justx_selftest` — headless DSP and analysis checks (`juststem_cli` subcommands `analyze-selftest`, `selftest`, `midi-selftest` in `justStem`).
- `justx_uitest` — renders UI PNGs and checks editor/processor behavior without a DAW (supports `--offline-checks` in `justStem` when models are absent).
- `justx_host_test` — loads installed/built VST3 (and AU on macOS) via JUCE's plug-in host; `justEq` also runs `justeq_daw_test`.
- `pluginval` (strictness 10 on macOS, Windows, and Linux) and `auval` (macOS) in CI.

## Release checklist

1. Bump `project(... VERSION ...)` in `CMakeLists.txt` (and `kStateVersion` if any saved property changed meaning).
2. Confirm `python3 shared/sync.py --check` passes in `justAudio`.
3. Confirm CI is green on `main` (Linux only) and run **Actions > build > Run workflow** on `main` for the full macOS, Windows and Linux check (`selftest`, `uitest`, `host_test`, `pluginval` on all 3 OSes, `auval` on macOS); it also fills the caches the tagged release build reuses.
4. Tag `vX.Y.Z` matching the CMake version and push; CI builds release zips, the macOS `.pkg`, and a draft GitHub release with `SHA256SUMS`.
5. Review the draft release, add release notes, and publish. Existing installs detect the update within 24 hours.
