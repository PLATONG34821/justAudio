# just plug-in conventions

Rules every plug-in in the suite follows, so they behave and look like one family. Files that must stay
identical live in [`shared/`](shared) and are copied into each plug-in by `python3 shared/sync.py`
(CI runs `--check`, see [Shared files in sync](.github/workflows/shared-check.yml)).

## Shared files

| File in `shared/` | Used by | Notes |
| --- | --- | --- |
| `src/io/SupportPaths.h` | all | `paths::supportRoot()`, `paths::support()`, `paths::dataOverride()`, `pinPluginBinary()` |
| `src/io/UpdateCheck.{h,cpp}` | all | GitHub release check, at most once a day, cached |
| `src/plugin/ui/ThemeCore.{h,cpp}` | all | `BasePalette`, Inter fonts, `capsFont`, baselines, background, `icons::phosphor()` and the common icons, `drawIcon`; each `Theme.h` adds its own on top |
| `src/plugin/ui/ThemeButtons.{h,cpp}` | justComp, justEq | `PillButton` and `DashboardLookAndFeel`; justStem has different sizing and additional control overrides |
| `src/core/SourceProfile.h` | justComp, justEq | the source kinds, their names and colours |
| `tools/Check.h` | all | `check()` / `finishChecks()` for selftest, uitest and host_test |
| `tools/host_test.cpp` | all | justEq adds `tools/daw_test.cpp` (`justeq_daw_test`), which CI runs too |
| `cmake/Packaging.cmake` | justComp, justEq | justStem's also places ONNX Runtime and the models |
| `.github/workflows/build.yml` | justComp, justEq | justStem's also builds the models and the Standalone app |
| `.github/workflows/notify-justaudio.yml`, `.editorconfig`, `.clang-format` | all | |
| `.gitignore` | justComp, justEq | justStem adds downloaded models and test audio |

In `shared/` the product is written `justX` / `JUSTX` / `justx`; each copy gets `justComp` / `JUSTCOMP` /
`justcomp` and so on. Edit the file in `shared/`, run the script, and commit in each plug-in.

## Shared analysis and controls

`FeatureAnalyzer.{h,cpp}` and `AnalysisMath.h` provide the common 10 ms feature pipeline for justComp and
justEq. Their thin `Analyzer.h` wrappers retain the learning limits (1500/2000 frames) and default
meter windows. `Loudness.h` supplies K-weighting coefficients to all three products. Keep feature
vector order stable: trained models depend on it. Non-finite input samples are treated as silence.

`StateParameters.h` sanitizes saved parameter values before APVTS replacement and restores snapped
values without explicit host notifications. Product-specific learned state, undo and migrations remain
in the processors. `ThemeCore` font ownership lasts for each LookAndFeel's lifetime.

`TabButton.h`, `ParameterText.h` and `PresetMenu.h` share common controls and preset actions; product
factory menus and preset extensions stay in the editors. The compressor retains its special Peak label.
`SuiteSetup.cmake` pins JUCE and compiler policy; `SuiteTargets.cmake` configures fonts and target
settings, with explicit extra libraries/MP3 support for justStem. `UiTest.h` checks screenshot writes,
pumps messages and locates components; analyzer/state regression checks live beside it in `tools/`.

## Identity (never change a shipped value)

Hosts store these in sessions; changing one makes saved projects lose the plug-in.

| | justComp | justEq | justStem |
| --- | --- | --- | --- |
| `PLUGIN_MANUFACTURER_CODE` | `Cvtl` | `Cvtl` | `Cvtl` |
| `PLUGIN_CODE` | `Jc01` | `Je01` | `Ctst` (legacy) |
| AU type | `aumf` (MusicEffect: MIDI in) | `aufx` | `aufx` |
| `BUNDLE_ID` | `com.justcomp.justcomp` | `com.justeq.justeq` | `com.juststem.juststem` |
| `COMPANY_NAME` | `just` | `just` | `just` |

New plug-ins use `PLUGIN_CODE J<letter>NN` (a letter not yet taken, `01` first), the manufacturer `Cvtl`,
and `BUNDLE_ID com.just<name>.just<name>` to match the existing ones.

## Names

- CMake: project `justX`, targets `justx_core`, `justx_fonts`, `justx_selftest`, `justx_uitest`, `justx_host_test`;
  functions `justx_package`; options `JUSTX_*` (e.g. `JUSTX_INSTALL_PLUGINS`, on by default).
- C++: namespace `justx`, processor `justXProcessor`, version macro `JUSTX_VERSION` (from the CMake version).
- Releases: tag `vMAJOR.MINOR.PATCH` matching `project(... VERSION ...)`; a suffix (`v0.1.0-rc1`) makes a prerelease.

## Files on disk

| What | Where |
| --- | --- |
| Support data (caches, update check, shared memory) | `paths::supportRoot()`: `~/Library/Application Support/justX`, `%APPDATA%\justX`, `~/.config/justX` |
| User presets | `paths::presets()`: `userApplicationDataDirectory/Audio/Presets/justX` (`~/Library/Audio/Presets/justX` on macOS), or `<JUSTX_DATA_DIR>/presets` |
| Preset files | XML from `createStateXml()`; justComp `.jcpreset`, justEq `.jeqpreset` (kept for existing presets); new plug-ins `.j<code>preset` |

## Environment variables

| Variable | Effect |
| --- | --- |
| `JUSTX_NO_UPDATE_CHECK` | no update check (CI sets it) |
| `JUSTX_DATA_DIR` | an absolute folder: everything goes there instead of the user's folders (tests, screenshots); also turns the update check off |

## Saved state

Every session and preset carries `stateVersion` (`kStateVersion` in the processor, now `1`; older sessions
have none and read as `0`). Raise it and migrate on load whenever a saved property changes meaning;
only ever add properties otherwise.

`SourceProfile` (`shared/src/core/SourceProfile.h`) is saved as an integer: values are append-only and mean the
same in every plug-in. Each plug-in's model detects a leading subset (`kNumProfiles`: justEq 9, justComp 12).

## Code style

Use `.clang-format` (JUCE style: Allman braces, 4 spaces, space before call parentheses, 120 columns) for new
and edited code (`git clang-format`). Comments say why, briefly.

## Documentation

Keep the common README and development-guide sections in the order shown in
[docs/PLUGIN_TEMPLATE.md](docs/PLUGIN_TEMPLATE.md). Fill them with product-specific facts and commands;
the outline is a starting point, not a generated copy of each plug-in's documentation.

## Tests every plug-in has

`justx_selftest` (DSP / analysis, no JUCE GUI), `justx_uitest` (editor screenshots and layout),
`justx_host_test` (the installed VST3 / AU through JUCE's hosting: load, parameters, recall, editor),
plus `pluginval` at strictness 10 and `auval` in CI.

## Release checklist

1. Raise `project(... VERSION ...)` in `CMakeLists.txt`; if a saved property changed meaning, raise `kStateVersion` too.
2. `python3 shared/sync.py --check` in justAudio passes.
3. CI is green on `main` (selftest, uitest, pluginval, auval, host_test on every OS).
4. Tag `vX.Y.Z` (same number as CMake) and push it; CI builds the zips, the macOS `.pkg` and a draft release with `SHA256SUMS`.
5. Read the draft, add notes, publish. The update check of older installs then announces it within a day.
