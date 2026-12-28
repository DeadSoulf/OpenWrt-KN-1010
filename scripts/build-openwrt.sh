#!/usr/bin/env bash
set -Eeuo pipefail

# Exact SHA of upstream openwrt/openwrt#24183; contains the KN-1010 device support commit.
OPENWRT_SHA=f612ace6c7cef3f937bd53b993502541c6bde793
WORKDIR="${GITHUB_WORKSPACE:-$PWD}"
git clone --no-checkout --filter=blob:none https://github.com/andyboxerdev/openwrt.git "$WORKDIR/openwrt"
cd "$WORKDIR/openwrt"
git checkout --detach "$OPENWRT_SHA"
test "$(git rev-parse HEAD)" = "$OPENWRT_SHA"
grep -q '^TARGET_DEVICES += keenetic_kn-1010' target/linux/ramips/image/mt7621.mk

grep -E '^src-git(-full)? (packages|luci|routing) ' feeds.conf.default > feeds.conf
./scripts/feeds update -a
./scripts/feeds install -a
cp "$WORKDIR/config/kn-1010.config" .config
make defconfig
grep -q '^CONFIG_TARGET_ramips_mt7621_DEVICE_keenetic_kn-1010=y$' .config || {
  echo "ERROR: KN-1010 image target is missing after defconfig" >&2; exit 1;
}
make download -j4
make -j"$(nproc)" V=s || make -j1 V=s

mkdir -p "$WORKDIR/output"
find bin/targets/ramips/mt7621 -maxdepth 1 -type f \( -name '*keenetic_kn-1010*' -o -name 'sha256sums' -o -name 'profiles.json' \) -exec cp -v {} "$WORKDIR/output/" \;
for pattern in '*keenetic_kn-1010*squashfs-factory.bin' '*keenetic_kn-1010*squashfs-sysupgrade.bin' '*keenetic_kn-1010*initramfs-kernel.bin'; do
  compgen -G "$WORKDIR/output/$pattern" >/dev/null || { echo "ERROR: missing image: $pattern" >&2; exit 1; }
done
(cd "$WORKDIR/output" && sha256sum *keenetic_kn-1010*.bin > SHA256SUMS-KN1010)
echo "Source SHA: $OPENWRT_SHA" > "$WORKDIR/output/BUILD-SOURCE.txt"
echo "Experimental and untested on user's hardware; DO NOT FLASH without review." >> "$WORKDIR/output/BUILD-SOURCE.txt"
