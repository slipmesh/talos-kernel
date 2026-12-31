# Changelog

All notable changes to this project will be documented in this file.

This project adheres to [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
and follows [Semantic Versioning](https://semver.org/).

## [1.15.0+sm.3] - 2026-12-31

### Fixed 🐛

- Carry the kernel fixes for CVE-2026-157840 (#73)

## [1.15.0+sm.2] - 2026-12-24

### Added ✨

- Build every siderolabs package of out-of-tree modules (#71)

### CI/CD ⚙️

- Pin actions/checkout by commit (#67)

### Fixed 🐛

- Build the kernel on processors with AMX (#65)

## [1.15.0+sm.1] - 2026-12-23

### Added ✨

- Build the zfs and NVIDIA open modules with the kernel (#60)

### Build system 🛠️

- Build against Talos v1.15.0 (#61)

### CI/CD ⚙️

- Call the shared workflows from SvarogLab/.github v4.1.1 (#57)

## [1.15.0-rc.0+sm.1] - 2026-12-09

### Added ✨

- Build against Talos v1.15.0-rc.0 (#53)

### Build system 🛠️

- Raise the minor version for a breaking change before 1.0 (#47)

### CI/CD ⚙️

- Open the release PR as the organisation's ci app (#45)
- Move the shared workflows to v4.0.2 (#48)
- Move the shared workflows to v4.0.3 (#52)

### Miscellaneous 🧹

- Put breaking changes in a changelog section of their own (#44)

## [1.15.0-beta.0+sm.2] - 2026-11-13

### Fixed 🐛

- Build amneziawg v3.1.20261113-02 with four more mainline wireguard fixes (#39)

## [1.15.0-beta.0+sm.1] - 2026-11-10

### Build system 🛠️

- Build the kernel for talos v1.15.0-beta.0 (#37)

### Miscellaneous 🧹

- Name slipmesh contributors as the copyright holder in LICENSE-MIT (#36)

## [1.15.0-alpha.2+sm.1] - 2026-11-07

### Build system 🛠️

- Build against Talos v1.15.0-alpha.2 (#32)

### CI/CD ⚙️

- Skip the build for Markdown-only changes (#20)
- Build only the merged release PR, through the v2 shared workflows (#21)
- Mark the newest stable release latest, through slipmesh/.github@v2.1 (#22)
- Promote before tagging, through slipmesh/.github@v2.2 (#25)
- Call the shared workflows at slipmesh/.github@v2.3 (#27)
- Call the shared workflows at slipmesh/.github@v2.4 (#30)

### Documentation 📚

- Tag alpha.0 when branching a line, and how to withdraw a broken release (#24)

### Fixed 🐛

- Reject a handshake response consumed after an intermediate initiation (#34)

## [1.15.0-alpha.0] - 2026-10-28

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
