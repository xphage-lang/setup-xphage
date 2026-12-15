# Setup XPhage

[![Test](https://github.com/xphage-lang/setup-xphage/actions/workflows/test.yml/badge.svg)](https://github.com/xphage-lang/setup-xphage/actions/workflows/test.yml)
[![Latest Release](https://img.shields.io/github/v/release/xphage-lang/setup-xphage?style=flat&label=release&color=6C63FF)](https://github.com/xphage-lang/setup-xphage/releases/latest)
[![License](https://img.shields.io/badge/license-AGPL--3.0-00B8D4?style=flat)](LICENSE)

The official GitHub Action for the
[XPhage](https://github.com/xphage-lang/XPhage) programming language.
It installs the XPhage compiler, [XPM](https://github.com/xphage-lang/XPM)
(the package manager) and [xforge](https://github.com/xphage-lang/xforge)
(the toolchain manager) on GitHub-hosted runners, adds them to `PATH`,
and caches the toolchain between runs.

Everything is downloaded as checksum-verified release archives from
GitHub Releases through the official xforge installer. The action
runs no server of its own and needs no secrets or tokens.

## Usage

```yaml
name: CI
on: [push, pull_request]

jobs:
  build:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@v4
      - uses: xphage-lang/setup-xphage@v1
      - run: xphage --version
      - run: xpm build
```

Pin exact versions for reproducible builds:

```yaml
      - uses: xphage-lang/setup-xphage@v1
        with:
          version: 0.2.9
          xpm-version: 0.1.7
          xforge-version: 0.1.1
```

Install only the compiler and xforge, without XPM:

```yaml
      - uses: xphage-lang/setup-xphage@v1
        with:
          components: none
```

## Inputs

| Input | Default | Description |
|---|---|---|
| `version` | `latest` | XPhage compiler version, for example `0.2.9` |
| `xpm-version` | `latest` | XPM version |
| `xforge-version` | `latest` | xforge version |
| `components` | `xpm` | Extra components: `xpm`, or `none` |
| `cache` | `true` | Cache the installed toolchain between runs |

## Outputs

| Output | Description |
|---|---|
| `xphage-version` | Installed XPhage compiler version |
| `xpm-version` | Installed XPM version (empty if disabled) |
| `xforge-version` | Installed xforge version |
| `cache-hit` | Whether the toolchain cache was restored |

```yaml
      - uses: xphage-lang/setup-xphage@v1
        id: xphage
      - run: echo "XPhage ${{ steps.xphage.outputs.xphage-version }}"
```

The action also exports `XFORGE_HOME` and `XPHAGE_HOME` for later
steps.

## Supported runners

Release archives are published for:

- Linux x86_64 and ARM64 (`ubuntu-24.04`, `ubuntu-24.04-arm`)
- macOS arm64 (`macos-26`)
- Windows x86_64 and ARM64 (`windows-2022`, `windows-11-arm`)

macOS x86_64 (Intel) is no longer supported: GitHub and Apple have
retired the Intel Mac platform, and the extra build time and
maintenance cost are not sustainable. Compiling programs also needs
a system C++ compiler for the final link; Linux and macOS runners
already provide one. On Windows the final link needs the MSYS2 g++
toolchain the release was built with — add MSYS2 to your workflow
before building binaries there.

## Versioning

Use `@v1` to follow compatible updates, or pin an exact release such
as `@v1.0.0`. Tool versions are independent of the action version:
pin them with the inputs above when reproducibility matters.

## Ecosystem

- [XPhage](https://github.com/xphage-lang/XPhage) — compiler and standard library
- [XPM](https://github.com/xphage-lang/XPM) — package manager
- [Spore](https://github.com/xphage-lang/Spore) — package registry
- [xforge](https://github.com/xphage-lang/xforge) — toolchain manager
- [The XPhage Book](https://xphage-lang.github.io/book)

## License

AGPL-3.0, consistent with the rest of the XPhage ecosystem. See
[LICENSE](LICENSE).
