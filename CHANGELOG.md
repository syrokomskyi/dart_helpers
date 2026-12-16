# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

## 1.0.0

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.
- Widened the `json_dart` constraint to accept both the previously published 0.x line and the 1.x stabilization line.
- Corrected repository metadata and bounded the `dartx` dependency.

### Fixed

- Fixed anchor value equality.
- Fixed signed random integer ranges.
- Fixed color hex validation and partial-byte color access.
- Fixed nullable vector JSON output.
- Fixed newline selection on modern macOS.

## 0.2.0

### Added

- Extended file and directory helpers with `firstFileSync()` and `firstDirectorySync()`.
- Added `pauseInMilliseconds()`.
- Added `sjsonWithoutWrappers` for converting JSON root lists and maps to strings without wrappers.
- Added string extensions for duplicate characters and newline conversion.
- Added the `strings` library and the `localHost` constant for local client/server development.

### Changed

- `BaseEquatable.toString()` can now disable shrinking.
- Reorganized tests and removed the deprecated `dart_code_metrics` plugin.

### CI/Infra

- Added VS Code and codeconv environment configuration.

## 0.1.1

### CI/Infra

- Added CI and updated analysis options.

## 0.1.0

### Added

- Initial release.
