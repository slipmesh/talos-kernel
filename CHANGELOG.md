# Changelog

All notable changes to this project will be documented in this file.

This project adheres to [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
and follows [Semantic Versioning](https://semver.org/).

## [1.14.9+sm.2] - 2026-12-31

### CI/CD ⚙️

- Pin actions/checkout by commit (#68)

### Fixed 🐛

- Carry the kernel fix for CVE-2026-157840 (#74)

## [1.14.9+sm.1] - 2026-12-22

### Added ✨

- Build against Talos v1.14.9 (#58)

## [1.14.8+sm.1] - 2026-12-09

### Added ✨

- Build against Talos v1.14.8 (#54)

## [1.14.7+sm.1] - 2026-11-25

### Added ✨

- Build against Talos v1.14.7 (#50)

### CI/CD ⚙️

- Open the release PR as the organisation's ci app (release-1.14) (#46)
- Move the shared workflows to v4.0.2 (release-1.14) (#49)

## [1.14.6+sm.1] - 2026-11-13

### Added ✨

- Build against Talos v1.14.6 (#41)

### CI/CD ⚙️

- Release-1.14 builds only the merged release PR, through slipmesh/.github@v2.1 (#23)
- Release-1.14 promotes before tagging, through slipmesh/.github@v2.2 (#26)
- Release-1.14 calls the shared workflows at slipmesh/.github@v2.3 (#28)
- Release-1.14 keeps the next line's alpha.0 out of its changelog, through slipmesh/.github@v2.4 (#31)

### Fixed 🐛

- Build amneziawg v3.1.20261113-02 with five mainline wireguard fixes (#40)

## [1.14.5+sm.1] - 2026-10-28

### Added ✨

- Build against Talos v1.14.5 (#18)

### CI/CD ⚙️

- Build every change and release through the shared flow (#17)

### Documentation 📚

- State the release tag rule without pointing at the retired bird repository
- Drop the remaining comparisons with the bird repository
- Cut the release workflow and image tag comments to their constraints

## [0.1.8+talos1.14.4] - 2026-10-16

### Added ✨

- Build against Talos v1.14.4

## [0.1.7+talos1.14.3] - 2026-10-16

### Added ✨

- Build against Talos v1.14.3

## [0.1.6+talos1.14.2] - 2026-09-29

### Added ✨

- Build against Talos v1.14.2

### Style 🎨

- Spell it license, as the rest of the repo does

## [0.1.5+talos1.14.0] - 2026-09-11

### Added ✨

- Ship the module's licence with it, and take upstream's trailers fix

## [0.1.4+talos1.14.0] - 2026-09-04

### Added ✨

- Build against Talos v1.14.0

### Changed 🔧

- Pin pkgs by the describe string Talos publishes

### Documentation 📚

- Trim the pkgs pin comments to the constraint

### Fixed 🐛

- Resolve the abbreviated pkgs id after fetching, not during

### Performance 🚀

- Fetch pkgs only when the pinned commit is missing

## [0.1.3+talos1.13.9] - 2026-08-27

### Added ✨

- Build AmneziaWG 3.1

### Documentation 📚

- Say why the pkgs pin is a commit and not a tag
- State the pkgs tagging rule without dating it

### Miscellaneous 🧹

- Move markdownlint config to the cli2 file

## [0.1.2+talos1.13.9] - 2026-08-26

### CI/CD ⚙️

- Pin amd64 matrix runner to ubuntu-24.04, not the floating ubuntu-latest alias

### Documentation 📚

- Update stale v1.13.8 example refs to v1.13.9
- Address the reader who cloned one repository, not five
- State the facts, drop how they were found
- Scope the QEMU note to local builds

### Miscellaneous 🧹

- Add the standard markdownlint config, fix what it found

## [0.1.1+talos1.13.9] - 2026-08-19

### Fixed 🐛

- Bump to Talos 1.13.9, pull AWG use-after-free fix

## [0.1.0+talos1.13.8] - 2026-08-18

### Added ✨

- Initial commit: split out of talos-awg-extension

### CI/CD ⚙️

- Migrate to ghcr.io/slipmesh, add license files and release CI
- Tag releases like the bird repo: git release tag = published image tag

### Documentation 📚

- Document the fifth repo (talos-nftables-extension) in the split pipeline

### Fixed 🐛

- Split kernel build into per-arch native-runner jobs, avoid QEMU timeout
