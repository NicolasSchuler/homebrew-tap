# homebrew-tap

[![CI](https://github.com/NicolasSchuler/homebrew-tap/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/NicolasSchuler/homebrew-tap/actions/workflows/ci.yml)

[Homebrew](https://brew.sh/) tap for CLI tools and apps by [Nicolas Schuler](https://github.com/NicolasSchuler).

## Install

Install a package by its full name. Homebrew adds the tap and [trusts](https://docs.brew.sh/Tap-Trust) only that package:

```bash
brew install NicolasSchuler/tap/delgui
brew install NicolasSchuler/tap/hpc-compose
brew install NicolasSchuler/tap/taskvoice
brew install NicolasSchuler/tap/trending-new
brew install --cask NicolasSchuler/tap/rangierplatz
```

To use short names, add the tap and trust all of it first. Homebrew 6 and later won't load packages from an untrusted tap:

```bash
brew tap NicolasSchuler/tap
brew trust NicolasSchuler/tap
brew install trending-new
brew install --cask rangierplatz
```

In a [`Brewfile`](https://docs.brew.sh/Brew-Bundle-and-Brewfile):

```ruby
tap "NicolasSchuler/tap"
brew "NicolasSchuler/tap/trending-new", trusted: true
cask "NicolasSchuler/tap/rangierplatz", trusted: true
```

To get new versions later, run `brew update && brew upgrade`.

## Available Formulae

| Formula | Description | Platforms |
| --- | --- | --- |
| [`delgui`](https://github.com/NicolasSchuler/delgui) | Desktop GUI for delta diffs and click-by-click interactive merging | macOS (`arm64`, `x86_64`), Linux (`x86_64`) |
| [`hpc-compose`](https://github.com/NicolasSchuler/hpc-compose) | Compose-like specs for single-allocation Slurm jobs across HPC runtime backends | macOS (`arm64`, `x86_64`), Linux (`arm64`, `x86_64`) |
| [`taskvoice`](https://github.com/NicolasSchuler/taskwarrior-asr) | Voice and text task capture for Taskwarrior, scoped to your Git repo | macOS (`arm64`, `x86_64`), Linux (`arm64`, `x86_64`) |
| [`trending-new`](https://github.com/NicolasSchuler/trending-new) | GitHub Trending and Best GitHub Repos in your terminal, minus repeats | macOS (`arm64`, `x86_64`), Linux (`arm64`, `x86_64`) |

## Available Casks

| Cask | Description | Platforms |
| --- | --- | --- |
| [`rangierplatz`](https://github.com/NicolasSchuler/trailer-simulator) | First-person trailer simulator for German Klasse BE learners | macOS 12+ (`arm64`, `x86_64`) |

## Platform Notes

- **Linux:** `taskvoice` and `trending-new` need glibc 2.39 or later, as in Ubuntu 24.04 and Debian 13. `delgui` needs glibc 2.35 or later. `hpc-compose` is statically linked and runs on any distribution. `taskvoice` also needs the system's ALSA library, such as `libasound2t64` on Ubuntu or `alsa-lib` on Fedora.
- **Intel Macs:** Homebrew [no longer provides new prebuilt packages](https://docs.brew.sh/Support-Tiers) for Intel Macs, so it may build the dependencies of `delgui` and `taskvoice` from source. This can take a long time.
- **`rangierplatz`:** The app isn't notarized by Apple. If macOS blocks the first launch, open **System Settings → Privacy & Security**, scroll to **Security** and click **Open Anyway**.

## Documentation

- [`delgui` documentation](https://nicolasschuler.github.io/delgui/) and [installation guide](https://nicolasschuler.github.io/delgui/install.html)
- [`hpc-compose` manual](https://nicolasschuler.github.io/hpc-compose/) and [installation guide](https://nicolasschuler.github.io/hpc-compose/installation.html)
- [`rangierplatz` documentation](https://github.com/NicolasSchuler/trailer-simulator/blob/main/docs/README.md) and [getting started guide](https://github.com/NicolasSchuler/trailer-simulator/blob/main/docs/getting-started.md), or [try it in your browser](https://nicolasschuler.github.io/trailer-simulator/)
- [`taskvoice` documentation](https://nicolasschuler.github.io/taskwarrior-asr/) and [getting started guide](https://nicolasschuler.github.io/taskwarrior-asr/getting-started.html)
- [`trending-new` guide](https://github.com/NicolasSchuler/trending-new/blob/main/docs/guide.md) and [installation guide](https://github.com/NicolasSchuler/trending-new/blob/main/docs/install.md)

## Help and Contributing

Report installation problems in [this repository](https://github.com/NicolasSchuler/homebrew-tap/issues) and problems with a package in its own repository, linked in the tables above. See [CONTRIBUTING.md](CONTRIBUTING.md) for how packages are updated and tested.

## License

The formulae and casks in this repository are available under the [MIT License](LICENSE).
