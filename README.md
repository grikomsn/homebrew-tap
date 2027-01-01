# homebrew-tap

Homebrew casks for apps that aren't in Homebrew itself.

```bash
brew install --cask grikomsn/tap/snatch
```

Or in a `Brewfile`:

```ruby
tap "grikomsn/tap"
cask "grikomsn/tap/snatch", trusted: true
```

| Cask | App |
| --- | --- |
| `bleed` | [Bleed](https://github.com/anomalyco/bleed), a design tool for layout, photo editing, shaders and code. Alpha releases. It also updates itself |
| `enquadre` | [Enquadre](https://github.com/Microck/enquadre), a small offline screenshot and annotation tool |
| `isocast` | [Isocast](https://github.com/anomalyco/isocast), a screen recorder and streaming app that saves every source as its own file. It also updates itself |
| `snatch` | [Snatch](https://github.com/pmndre/snatch), a macOS firewall, encrypted DNS proxy and WireGuard VPN |

The apps belong to their own developers. This repo only says where to download them.

## Updates

[`bump.yml`](.github/workflows/bump.yml) looks for new releases every day and opens a pull request for each one. [`tests.yml`](.github/workflows/tests.yml) then installs the new version and checks that it is notarized and signed by the expected developer. Nothing reaches `brew upgrade` until the pull request is merged.

To check right away: `gh workflow run bump.yml`.

## Adding a cask

1. Add `Casks/<name>.rb` with a `livecheck` block.
2. Add the developer's Apple Team ID to [`signing-teams.txt`](signing-teams.txt). `codesign -dv <app>` prints it.
3. Add a row to the table above.
