# talos-kernel

Builds a Talos Linux kernel package with out-of-tree modules compiled and signed alongside it: they
are signed by the same per-build key the kernel's `CONFIG_SYSTEM_TRUSTED_KEYRING` trusts, so
`sig_enforce` never needs to be disabled. See [kernel-signing.md](docs/kernel-signing.md) for the
mechanism and why lighter alternatives do not work.

| image | carries |
| --- | --- |
| `kernel` | the kernel and its in-tree modules |
| `amneziawg-pkg` | `amneziawg`, at the `AWG_REF` pinned here |
| `zfs-pkg` | OpenZFS, siderolabs' package at `PKGS` |
| `nvidia-open-gpu-kernel-modules-lts-pkg` | NVIDIA's open modules of the LTS driver, `nvidia-uvm` for CUDA included, siderolabs' package at `PKGS` |

[talos-installer](https://github.com/slipmesh/talos-installer) takes the images from a release of
this repository.

## How it works

siderolabs signs out-of-tree modules by compiling them against the output of the same BuildKit
stage that builds the kernel (`siderolabs/pkgs`' `kernel-build`), as their own `zfs` and
`gasket-driver` packages do. `patches/pkgs/amneziawg-pkg/pkg.yaml` does that for `amneziawg`,
overlaid onto a pinned `siderolabs/pkgs` checkout; the zfs and NVIDIA packages are that checkout's
own. `MODULE_PKGS` in the Makefile lists what is built with the kernel.

```text
versions.env                  every pin: Talos version, pkgs commit, AWG ref, registry
patches/pkgs/amneziawg-pkg/   overlaid onto the siderolabs/pkgs checkout; builds the module
                              against the kernel build and shares its signing key
patches/pkgs/amneziawg-pkg/patches/
                              fixes applied to the module source, in name order, until
                              amneziawg carries them
patches/pkgs/kernel/build/patches/
                              mainline fixes added to siderolabs' kernel patches, until the
                              kernel at PKGS carries them
docs/kernel-signing.md        the mechanism, and why the alternatives fail
build/                        (gitignored) the pkgs checkout
```

## Building

Needs Docker with `docker buildx`: `bldr`, siderolabs' build tool, is a BuildKit frontend that
podman and buildah cannot run. A build works on one `TARGET_ARCH` at a time and wants about 40G
free.

```sh
make print-config                  # resolved pins and image names
make check-pins                    # PKGS is what TALOS_VERSION was built from
make check-patches                 # every module patch applies to AWG_REF
make preflight                     # docker, buildx, git, curl, disk space
make kernel TARGET_ARCH=amd64      # build and push the kernel and the modules for this arch
make kernel TARGET_ARCH=arm64      # the other arch, natively or under QEMU
make manifest                      # combine both arches into multi-arch tags
```

Images go to `REGISTRY` (default `ghcr.io/slipmesh`), tagged `TAG`, by default
`sha-<HEAD commit>`, per arch as `<TAG>-<arch>`. `PUSH=false` builds without pushing.

## CI and releases

Pull requests and pushes check the pins and build nothing. Only the push of a merged release PR
builds the images for both arches, each on a runner of its own arch, publishes them as
`sha-<commit>`, merges the arches, then retags the images as the release and tags the commit. See
[RELEASING.md](docs/RELEASING.md).

## Pinning

A module built against the wrong kernel carries the wrong `vermagic` and does not load. Talos
declares which pkgs it was built from, so the pkgs pin follows from the Talos version:

```sh
curl https://raw.githubusercontent.com/siderolabs/talos/$TALOS_VERSION/pkg/machinery/gendata/data/pkgs
```

`PKGS` holds that string verbatim, upstream's own notation, and `make check-pins` asserts the two
match. Not the plain `vX.Y.Z` pkgs tag: upstream tags pkgs once per minor Talos release and keeps
committing afterwards, so for `v1.14.0` the tag carries Linux 6.18.44 while Talos ships 6.18.48.

`PKGS_COMMIT` is the abbreviated object id off its tail. An abbreviated id cannot be fetched, only
resolved, so `checkout-pkgs` reaches for the network only when it does not resolve yet.

## Bumping

Renovate opens a pull request that changes `TALOS_VERSION` or `AWG_REF`; the rest of the steps is
by hand.

- **Talos:** set `TALOS_VERSION` and `PKGS` to what the command under "Pinning" returns, then
  `make check-pins`. Drop each patch in `patches/pkgs/kernel` that kernel already carries: the build
  stops on one.
- **AmneziaWG:** set `AWG_REF`, run `make hashes` and paste both values back, then
  `make check-patches`: drop each patch the new ref already carries. The kernel is always rebuilt
  with the module: there is no way to rebuild only the module and keep the signing key.

Then release, and set `KERNEL_RELEASE` in talos-installer to the new tag.

## License

This repository's own code is MIT or Apache-2.0. The images it builds carry the Linux kernel and
the AmneziaWG module, both GPL-2.0; the module's license text ships inside `amneziawg-pkg`. `zfs-pkg`
carries [OpenZFS](https://github.com/openzfs/zfs), CDDL-1.0, and the NVIDIA package the
[open GPU kernel modules](https://github.com/NVIDIA/open-gpu-kernel-modules), MIT or GPL-2.0.
