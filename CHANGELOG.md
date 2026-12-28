# Changelog

## Unreleased — 2026-12-28

- Initialized the OpenWrt KN-1010 project in `main`.
- Added reproducible, source-SHA-pinned experimental GitHub Actions build configuration.
- Added initial LuCI Russian, WireGuard, USB storage, SFTP and ZeroTier package selections.
- Added artifact verification gate for factory, sysupgrade and initramfs images.
- Firmware remains experimental; device-side installation is not authorized or performed.

- Fixed Ubuntu 24.04 host dependency failure: replaced obsolete python3-distutils with python3-setuptools (already selected) and python3-dev.

- Fixed recursive Qt dependencies by limiting feeds to packages, luci and routing; corrected single-device Kconfig target symbol.
