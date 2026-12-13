# Changelog

All notable changes to this project are documented here. The format
is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- Documentation and test examples now pin the current releases:
  XPhage compiler 0.1.3, XPM 0.1.6 and xforge 0.1.1.

## [1.0.0] - 2026-12-12

### Added

- Composite GitHub Action that installs the XPhage compiler, XPM
  and xforge through the official xforge installer, using
  checksum-verified GitHub Release archives.
- Inputs for pinned compiler, XPM and xforge versions, optional
  components, and toolchain caching with `actions/cache`.
- Outputs for the installed versions and cache status; `PATH`,
  `XFORGE_HOME` and `XPHAGE_HOME` are set for later steps.
- Test workflow covering Linux, macOS arm64 and Windows runners.
