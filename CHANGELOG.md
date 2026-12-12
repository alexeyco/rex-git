# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [0.2.1] - 2026-12-13

### Changed

- Brought the seven repository artifacts to the `artifacts` skill format.
- Moved `docs/design.md` and `docs/constraints.md` into the specification's
  Global Constraints and `AGENTS.md`.
- Dated the release headings of this changelog.

### Removed

- `docs/design.md` and `docs/constraints.md`.

## [0.2.0] - 2026-12-09

### Added

- Open lazygit in an overlay with the `overlay` option.

## [0.1.0] - 2026-12-04

### Added

- Open lazygit in a Rex tab for the focused terminal's Git working tree.
- Close the tab on exit and return to the original tab when the tab order is
  unchanged.
- Configure the key binding through Amber; the default is `cmd+shift+k`.
