# justAudio

Monorepo index for the **just** suite of open-source AI-assisted VST3 / AU audio plug-ins. Each plug-in lives in its own repository and is linked here as a Git submodule tracking `main`.

## Repositories

| Submodule | Description | Repository |
| --- | --- | --- |
| `justEq` | Parametric & dynamic EQ with AI Smart Learn and Smart Unmask | [PLATONG34821/justEq](https://github.com/PLATONG34821/justEq) |
| `justComp` | AI-assisted compressor plug-in | [PLATONG34821/justComp](https://github.com/PLATONG34821/justComp) |
| `justStem` | 6-stem splitter, key/tempo/chords & MIDI generator | [PLATONG34821/justStem](https://github.com/PLATONG34821/justStem) |

## Usage

Clone with all submodules:

```bash
git clone --recurse-submodules https://github.com/PLATONG34821/justAudio.git
```

Or initialize submodules in an existing clone:

```bash
git submodule update --init --recursive
```

Pull the latest `main` commits across all submodules locally:

```bash
git submodule update --remote
```

## Automatic Submodule Sync

Submodule pointers in `justAudio` stay up to date automatically via [Update Submodules](.github/workflows/update-submodules.yml):

- **Instant on push:** Each child repository's `notify-justaudio.yml` workflow triggers `repository_dispatch` (`submodule-updated`) on push to `main` using `JUSTAUDIO_SYNC_TOKEN`.
- **Manual run:** Can also be triggered on demand via `workflow_dispatch` in the Actions tab.

## Shared code and conventions

Files that every plug-in carries unchanged (update check, support paths, test harness, packaging, CI)
live in [`shared/`](shared). Edit them there and run `python3 shared/sync.py` to copy them into the
submodules; `python3 shared/sync.py --check` (also run by CI) reports any copy that drifted.
Naming, plug-in codes, file locations and saved-state rules are in [CONVENTIONS.md](CONVENTIONS.md).
The common documentation outline is in [docs/PLUGIN_TEMPLATE.md](docs/PLUGIN_TEMPLATE.md).

## Contributing, Security & License

- **Contributing:** See [CONTRIBUTING.md](CONTRIBUTING.md) for shared-file workflow, code style, and test requirements.
- **Security:** See [SECURITY.md](SECURITY.md) for private vulnerability reporting and release integrity details.
- **License:** GNU Affero General Public License v3.0 — see [LICENSE](LICENSE).
