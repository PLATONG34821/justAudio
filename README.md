# justAudio

Monorepo index for the **just** suite of open-source AI-assisted VST3 / AU audio plug-ins. All processing runs locally on your machine with no audio uploaded, and all plug-ins appear under the **just** vendor name in your DAW.

Each plug-in lives in its own repository and is linked here as a Git submodule tracking `main`.

## Repositories

| Plug-in | Description | Plugin Code / AU Type | Repository |
| --- | --- | --- | --- |
| `justEq` | Parametric & dynamic EQ with Smart Learn and Smart Unmask | `Je01` / `aufx` | [PLATONG34821/justEq](https://github.com/PLATONG34821/justEq) |
| `justComp` | AI-assisted compressor with Smart Learn and Auto-Ride | `Jc01` / `aumf` | [PLATONG34821/justComp](https://github.com/PLATONG34821/justComp) |
| `justStem` | 6-stem splitter, key/tempo/chords & MIDI generator | `Ctst` / `aufx` | [PLATONG34821/justStem](https://github.com/PLATONG34821/justStem) |

## Usage

Clone with all submodules:

```sh
git clone --recurse-submodules https://github.com/PLATONG34821/justAudio.git
```

Initialize submodules in an existing clone:

```sh
git submodule update --init --recursive
```

Pull the latest `main` commits across all submodules locally:

```sh
git submodule update --remote
```

## Shared code and conventions

Files shared unchanged across the plug-ins live under [`shared/`](shared). Edit them there, propagate changes, and verify sync before committing:

```sh
python3 shared/sync.py
python3 shared/sync.py --check
```

- **Sync check:** [Shared files in sync](.github/workflows/shared-check.yml) runs `python3 shared/sync.py --check` on pushes to `main`, pull requests, and manual runs (using `JUSTAUDIO_READ_TOKEN`, `JUSTAUDIO_SYNC_TOKEN`, or `github.token`).
- **Automatic submodule sync:** [Update Submodules](.github/workflows/update-submodules.yml) updates submodule pointers on `main` when a child repository's `notify-justaudio.yml` sends a `submodule-updated` `repository_dispatch` event (using `JUSTAUDIO_SYNC_TOKEN`), or on manual `workflow_dispatch`.
- **Rules & templates:** Naming, shared file manifest, IDs, paths, and saved-state rules are in [CONVENTIONS.md](CONVENTIONS.md). The documentation outline for every plug-in is in [docs/PLUGIN_TEMPLATE.md](docs/PLUGIN_TEMPLATE.md).

## Contributing, Security & License

- **Contributing:** See [CONTRIBUTING.md](CONTRIBUTING.md) for the shared-file workflow, code style, and test targets.
- **Security:** See [SECURITY.md](SECURITY.md) for private vulnerability reporting and release integrity details.
- **License:** GNU Affero General Public License v3.0 — see [LICENSE](LICENSE).
