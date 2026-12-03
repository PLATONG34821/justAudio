# Plug-in documentation template

Use these outlines when adding a plug-in or updating its documentation. Replace `justX`, `JUSTX`
and `justx` with the product's spelling. Keep existing product details, screenshots and additional
technical sections. The naming, identity, paths and release rules are in [CONVENTIONS.md](../CONVENTIONS.md).

## README.md

Start with `# justX`, a one-sentence description and a screenshot from the UI test, then use:

1. **Features** — describe the controls and results a musician can use.
2. **Install** — link to releases and explain the supported formats and installation locations.
3. **Supported and tested** — list operating systems, architectures and hosts actually tested.
4. **How to use** — give a short workflow, including any model downloads or external dependencies.
5. **Contributing** — link to `docs/DEVELOPMENT.md` for build and test instructions.
6. **License** — name the project's licence and link to its file and third-party notices.

## docs/DEVELOPMENT.md

Start with `# Developing justX`, then use:

1. **Building** — list toolchain versions and platform packages, dependency/model setup, CMake
   configure and build commands, artefact locations, and `JUSTX_INSTALL_PLUGINS` behaviour.
2. **Testing** — give runnable self-test, UI-test, host-test and validator commands. Explain what
   each verifies, required models, screenshot output, and how `JUSTX_DATA_DIR` isolates test files.
3. **Code layout** — describe `src/core/`, `src/io/`, `src/plugin/`, `tools/`, `scripts/`,
   `resources/`, `docs/`, `cmake/` and `.github/`, including product-specific modules.
4. **Where files go** — tabulate presets, caches, models and output files with per-OS paths.
   Explain what a DAW session saves and what remains after uninstalling.
5. **Under the hood** — explain the product's algorithms, limitations and optional training or
   analysis workflows. Product-specific sections can follow here.
6. **Third-party licences** — list dependencies and any bundled or downloaded assets, with links
   to their notices.
7. **Shared files** — explain that common files come from justAudio's `shared/` folder; edit the
   source there, run `python3 shared/sync.py`, and verify `python3 shared/sync.py --check` before
   committing the affected repositories. Link to justAudio's `CONVENTIONS.md`.

Use commands from the product's CMake targets and CI workflow. Preserve shipped plug-in IDs and
preset extensions, and document product-specific requirements such as justStem's model preparation.
