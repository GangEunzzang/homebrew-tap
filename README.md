# GangEunzzang's Homebrew tap

## Threadline

[Threadline](https://github.com/GangEunzzang/threadline) traces each feature from spec to shipped code with AI coding agents. macOS 12 or later, Apple silicon or Intel.

```sh
brew install --cask gangeunzzang/tap/threadline
```

Prereleases:

```sh
brew install --cask gangeunzzang/tap/threadline@beta
```

The two casks install the same app, so only one can be installed at a time. Threadline updates itself after that; `brew upgrade --cask --greedy` also moves it to the cask's version.

## How the casks stay current

`.github/workflows/bump.yml` runs every 6 hours and on demand (**Actions → Bump casks → Run workflow**). It reads the releases of GangEunzzang/threadline and:

- moves `threadline` to the newest published release that is not a prerelease,
- moves `threadline@beta` to the newest published release, prereleases included,

downloading both DMGs to compute their sha256 and committing the change. It uses only this repository's `GITHUB_TOKEN`.

`.github/workflows/audit.yml` runs `brew style`, `brew audit --online` and `brew livecheck` on every push and pull request; the bump workflow starts it after each update.
