# Homebrew tap for Tupley

[Tupley](https://tupley.ai) is undo for coding agents: `tupley undo` takes back the
last tool call, the files and the conversation together. The source is at
[tupleyai/tupley-cli](https://github.com/tupleyai/tupley-cli). Status: alpha.

## Install

```sh
brew install tupleyai/tap/tupley
tupley version
```

macOS and Linux, x86-64 and arm64.

## What the formula does

It downloads the released binary for your system from `https://dl.tupley.ai/<version>/`,
the same file that `https://tupley.ai/install.sh` and the
[release page](https://github.com/tupleyai/tupley-cli/releases) deliver, compares it with
the SHA-256 written in [`Formula/tupley.rb`](Formula/tupley.rb), and links it as `tupley`.
Nothing is compiled, and there are no dependencies.

## Update and remove

```sh
brew update && brew upgrade tupley

tupley hooks uninstall        # in each workspace, before you remove the program
brew uninstall tupley
brew untap tupleyai/tap
```

Your steps stay in `~/.tupley` after an uninstall. Delete that directory only when you
no longer need them.

## What has been run

`brew install`, `brew test` and `brew audit --strict` on an Apple silicon Mac, for
v0.2.1. The workflow in this repository repeats them on GitHub's runners (Linux x86-64
and Apple silicon macOS) on every change; its result is the badge below. Homebrew on an
Intel Mac and on Linux arm64 has not been run by us.

[![CI](https://github.com/tupleyai/homebrew-tap/actions/workflows/ci.yml/badge.svg)](https://github.com/tupleyai/homebrew-tap/actions/workflows/ci.yml)

## Licence

Apache-2.0, see [`LICENSE`](LICENSE). Tupley itself is Apache-2.0 as well.
