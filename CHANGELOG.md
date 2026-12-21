# Changelog

## Unreleased

### Added

- SigmaOS backend via sigmaos-pacman/localdb (2026-12-03, `84c0640`)
- Add CONTRIBUTING.md (2026-12-02, `d851521`)
- Add SECURITY.md (2026-12-02, `117e388`)
- Add docs directory (2026-12-02, `a73585d`)
- Add CHANGELOG.md (2026-12-02, `c838f59`)
- Add shell CI workflow (2026-11-30, `0ea9406`)
- Add missing component files (2026-11-30, `3ba745e`)
- add sigmaos-pkgfile file-to-package lookup (2026-11-29, `a33a44e`)

### Fixed

- Fix COMPONENT.toml to standard format (2026-11-29, `9d33e9a`)
- add shebang and exec bit to tools-sigmaos.sh (2026-11-29, `f55b1f3`)

### Changed

- sigmaos-pkgfile: add --json search output; fix arg plumbing in main (2026-12-07, `aed7ad8`)
- sigmaos-pkgfile: mktemp for db download/local db (no predictable /tmp) (2026-12-07, `a7377cf`)
