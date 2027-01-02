# Scramble Tools' Homebrew tap

Homebrew casks for the Scramble Tools apps, each installing the signed and
notarized macOS build from the app's own GitHub release, or from viib.run for viib.

| App | What it is | Install |
|---|---|---|
| [prev](https://prev.run) | View, mark up and sign PDFs and images | `brew install --cask scrambletools/tap/prev` |
| [triib](https://triib.run) | Discover, connect and set up AVB and Milan devices | `brew install --cask scrambletools/tap/triib` |
| [plaa](https://plaa.run) | Play video and audio files and streams | `brew install --cask scrambletools/tap/plaa` |
| [foon](https://foon.run) | Video chat over WebRTC and AVB networks | `brew install --cask scrambletools/tap/foon` |
| [dreem](https://dreem.run) | Interactive 3D robot simulator | `brew install --cask scrambletools/tap/dreem` |
| [viib](https://viib.run) | Make personal apps and run them everywhere | `brew install --cask scrambletools/tap/viib` |

Installing by the full name, as above, also tells Homebrew to trust that
cask from this tap. `brew upgrade` keeps each app current: once a day, a
workflow here moves every cask to its app's latest release, with the new
checksums. An app that fails stays as it was, and the others still move.

## Adding an app

Add `Casks/NAME.rb`, installing the app's release from GitHub, with a
`livecheck` block using `strategy :github_latest`, so the daily update
finds new releases. A pull request is checked by `brew audit` and
`brew style`, and the cask is installed and uninstalled on macOS.
