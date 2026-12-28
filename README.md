# OpenWrt for Keenetic KN-1010

Experimental OpenWrt build for **Keenetic Giga KN-1010** (MediaTek MT7621, 128 MiB NAND).

## Upstream support

Device support is proposed in [openwrt/openwrt#24183](https://github.com/openwrt/openwrt/pull/24183), currently unmerged. The build must use that specific patch/revision rather than the generic ramips/mt7621 image. **Do not flash images for other Keenetic models.**

## Status

- [x] Project initialized in `main`.
- [x] Identified upstream device-support PR.
- [ ] GitHub Actions build validated.
- [ ] Generated factory/sysupgrade/initramfs artifacts verified.
- [ ] Tested on the owner's hardware.

No firmware image in this repository has yet been validated for installation. SFP remains untested upstream.

## Expected artifact types

- `*squashfs-factory.bin`: initial installation via Keenetic recovery TFTP (rename to `KN-1010_recovery.bin` for recovery).
- `*squashfs-sysupgrade.bin`: OpenWrt-to-OpenWrt upgrade only.
- `*initramfs-kernel.bin`: transient RAM image for diagnostics (when supported by bootloader workflow).

Always back up the original firmware and configuration and confirm exact hardware model/revision before writing NAND. Document verification and SHA-256 checksums before any installation.

## Initial scope

Build with LuCI, Russian localization, WireGuard, IPv6, Ethernet/VLAN, USB, Wi-Fi and SSH. ZeroTier and SFTP packages should only be enabled after feed/package compatibility checks. Hardware NAT offloading is subject to actual driver/kernel support; it must not be treated as guaranteed.

Changes should be committed directly to `main` and documented here and in `CHANGELOG.md`.
