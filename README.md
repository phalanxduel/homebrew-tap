# phalanxduel/homebrew-tap

Homebrew tap for [Phalanx Duel](https://github.com/phalanxduel/phalanxduel).

**Status: alpha.** Both packages install unnotarized, ad-hoc signed builds.

## Install

```bash
brew tap phalanxduel/tap
brew trust phalanxduel/tap  # required once — Homebrew blocks unrecognized taps by default

# Go CLI client (builds from source)
brew install duel-cli

# Native macOS GUI client
brew install --cask phalanx-duel-client
```

## Contents

- `Formula/duel-cli.rb` — builds [`clients/go/duel-cli`](https://github.com/phalanxduel/phalanxduel/tree/main/clients/go/duel-cli)
  from the tagged release source tarball via `go build`.
- `Casks/phalanx-duel-client.rb` — installs the pre-built, ad-hoc-signed `.app`
  from [phalanxduel/game-swiftui](https://github.com/phalanxduel/game-swiftui) releases.

## Maintaining

Both files are bumped automatically by the source repos' release workflows
(`release-duel-cli.yml` in `phalanxduel/phalanxduel`, `release.yml` in
`phalanxduel/game-swiftui`) on every tagged release, authenticated via a
fine-grained `HOMEBREW_TAP_PAT` secret scoped to `Contents: write` on this
repo only. No manual edits needed under normal operation.
