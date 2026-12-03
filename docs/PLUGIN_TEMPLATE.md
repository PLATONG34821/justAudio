# Plug-in documentation template

Standard outlines for every **just** plug-in's `README.md` and `docs/DEVELOPMENT.md`. Replace `justX`, `JUSTX`, and `justx` with the product's spelling, preserve all product-specific technical details, and follow [CONVENTIONS.md](../CONVENTIONS.md) for IDs, paths, and release rules.

## README.md

1. **`# justX` + summary** — 1 short plain-English paragraph (2–3 sentences) explaining what the plug-in does and noting that all processing runs locally and offline.
2. **Centered screenshot** — rendered from `justx_uitest`:
   ```html
   <p align="center"><img src="docs/screenshots/..." width="600" alt="..."></p>
   ```
3. **One-line family link** — link the two sibling plug-ins and [justAudio](https://github.com/PLATONG34821/justAudio), noting that all plug-ins appear under the **just** vendor name in DAWs.
4. **`## Features`** — scannable bullet list with bold feature leads (e.g., `- **Feature name:** short plain-English description`). Optional screenshot grid below if helpful.
5. **`## Install`** — link to GitHub Releases, explain `SHA256SUMS` verification and supported formats (`VST3`, `AU` on macOS, plus `Standalone` if applicable), note `JUSTX_NO_UPDATE_CHECK=1`, and provide the 3-row OS install path table:

   | OS | Format / File | Install path |
   | --- | --- | --- |
   | **macOS** | `justX.vst3`, `justX.component` (or `.pkg` installer) | `~/Library/Audio/Plug-Ins/VST3/`, `~/Library/Audio/Plug-Ins/Components/` |
   | **Windows** | `justX.vst3` | `C:\Program Files\Common Files\VST3\` |
   | **Linux** | `justX.vst3` | `~/.vst3/` |

6. **`## Supported and tested`** — concise platform compatibility table:

   | Platform | Formats | Tested / CI |
   | --- | --- | --- |
   | **macOS** (12+, Apple Silicon) | VST3, AU | CI build, tests, `pluginval`, `auval` |
   | **Windows** (10+, x64) | VST3 | CI build, tests, `pluginval` |
   | **Linux** (x64, glibc) | VST3 | CI build, tests, `pluginval` |

7. **`## How to use`** — numbered plain-English workflow steps plus quick interaction tips (modifiers, double-click reset, model/tool notes if applicable).
8. **`## Contributing`** — links to `docs/DEVELOPMENT.md`, `justAudio`'s [CONTRIBUTING.md](https://github.com/PLATONG34821/justAudio/blob/main/CONTRIBUTING.md), and [SECURITY.md](https://github.com/PLATONG34821/justAudio/blob/main/SECURITY.md).
9. **`## License`** — state `AGPL-3.0`, link to `LICENSE`, and point to the third-party notices section in `docs/DEVELOPMENT.md`.

## docs/DEVELOPMENT.md

1. **`# Developing justX`**
2. **`## Building`** — list prerequisites (CMake >= 3.28, Ninja, C++20 compiler, Linux X11/OpenGL/curl packages), note pinned JUCE `8.0.15` via `FetchContent` (plus any product-specific model/dependency setup), give copy-paste configure/build commands, explain `-DJUSTX_INSTALL_PLUGINS=OFF`, and list build output paths (`build/justX_artefacts/Release/`).
3. **`## Testing`** — provide copy-paste commands isolated with `JUSTX_DATA_DIR`, plus a table summarizing each test target:

   | Target | What it checks |
   | --- | --- |
   | `justx_selftest` (or `juststem_cli`) | Deterministic DSP, AI, and analysis checks |
   | `justx_uitest` | Headless processor/editor checks and screenshot rendering |
   | `justx_host_test` (plus `justeq_daw_test` if present) | Real VST3 / AU hosting, parameters, latency, and state recall |
   | `pluginval` / `auval` | Strictness-10 host validation across OSes (`auval` on macOS) |

4. **`## Code layout`** — clean table covering the repository directories and product-specific files:

   | Path | Purpose |
   | --- | --- |
   | `src/core/` | Real-time DSP, analyzer, and AI engine (plain C++, no JUCE) |
   | `src/io/` | Disk paths, update checks, and network/file helpers (JUCE) |
   | `src/plugin/` | `AudioProcessor`, `AudioProcessorEditor`, parameters, and `ui/` widgets |
   | `tools/` | Non-shipped developer tests and dataset/evaluation tools |
   | `scripts/` | Model training or asset preparation scripts (include row if present) |
   | `resources/` | Embedded Inter fonts and font/icon licences |
   | `docs/` | Developer docs and README screenshots |
   | `cmake/` | Shared suite setup, target helpers, and packaging |
   | `.github/` | CI build/test/release workflows and submodule sync notification |

5. **`## Where files go`** — clean table of runtime files per OS, followed by short notes on `JUSTX_DATA_DIR`, what DAW sessions save (including `stateVersion`), and what remains after uninstalling:

   | What | macOS | Windows | Linux |
   | --- | --- | --- | --- |
   | User presets (`.jcpreset` / `.jeqpreset`) | `~/Library/Audio/Presets/justX/` | `%APPDATA%\Audio\Presets\justX\` | `~/.config/Audio/Presets/justX/` |
   | Support data (caches, update check, IPC) | `~/Library/Application Support/justX/` | `%APPDATA%\justX\` | `~/.config/justX/` |

6. **`## Under the hood`** — clear, plain-English technical explanation of algorithms, AI models, latency/oversampling, and limitations, split into clean product-specific subsections.
7. **`## Third-party licences`** — concise bullet list naming each bundled or fetched dependency/asset with upstream links and local license file paths.
8. **`## Shared files`** — explain that shared files live in `justAudio/shared/`, document `python3 shared/sync.py` and `python3 shared/sync.py --check`, and link to [CONVENTIONS.md](https://github.com/PLATONG34821/justAudio/blob/main/CONVENTIONS.md).
