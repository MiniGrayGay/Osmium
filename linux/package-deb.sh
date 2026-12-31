#!/usr/bin/env bash
set -euo pipefail
umask 022
export LC_ALL=C

if [[ $# -lt 1 || $# -gt 2 ]]; then
  echo "Usage: $0 RELEASE_BUNDLE [OUTPUT_DIRECTORY]" >&2
  exit 2
fi

repo=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
bundle=$(realpath -- "$1")
output=$(realpath -m -- "${2:-"$repo/linux/build/deliverables"}")
package=osmium-remote
artifact=$package
if [[ -r /etc/os-release ]]; then
  . /etc/os-release
  if [[ ${ID:-} == ubuntu && ${VERSION_ID:-} == 22.04 ]]; then
    artifact="$package-ubuntu22.04"
  fi
fi

if [[ ! -x "$bundle/osmium" || ! -x "$bundle/osmium-remote" ||
      ! -f "$bundle/data/icudtl.dat" ||
      ! -f "$bundle/lib/libapp.so" || ! -f "$bundle/lib/libflutter_linux_gtk.so" ||
      ! -f "$bundle/lib/libosmium_linux_engine.so" ]]; then
  echo "The release bundle is incomplete: $bundle" >&2
  exit 1
fi

machine=$(readelf -h "$bundle/osmium" | awk -F ': *' '/^[[:space:]]*Machine:/ {print $2}')
if [[ $(readelf -h "$bundle/osmium-remote" | awk -F ': *' '/^[[:space:]]*Machine:/ {print $2}') != "$machine" ]]; then
  echo "Wrong ELF architecture: $bundle/osmium-remote" >&2
  exit 1
fi
case "$machine" in
  'Advanced Micro Devices X86-64') arch=amd64 ;;
  AArch64) arch=arm64 ;;
  *) echo "Unsupported bundle architecture: $machine" >&2; exit 1 ;;
esac
if [[ $(dpkg --print-architecture) != "$arch" ]]; then
  echo "Run this script on the target architecture so dpkg-shlibdeps can resolve its Ubuntu libraries." >&2
  exit 1
fi
for lib in "$bundle"/lib/*.so; do
  if [[ $(readelf -h "$lib" | awk -F ': *' '/^[[:space:]]*Machine:/ {print $2}') != "$machine" ]]; then
    echo "Wrong ELF architecture: $lib" >&2
    exit 1
  fi
done

version="$(awk '$1 == "version:" {sub(/\r$/, "", $2); print $2; exit}' "$repo/mac/pubspec.yaml")-7"
if [[ $artifact != "$package" ]]; then
  version+="~ubuntu22.04"
fi
dpkg --validate-version "$version"
work_root=${OSMIUM_PACKAGE_TMPDIR:-"$repo/linux/build/package-tmp"}
mkdir -p -- "$work_root"
chmod 700 -- "$work_root"
work=$(mktemp -d "$work_root/work.XXXXXXXX")
cleanup() {
  rm -rf -- "$work"
}
trap cleanup EXIT
stage="debian/$package"
app_dir="usr/lib/$package"
cd "$work"

mkdir -p "$stage/DEBIAN" "$stage/$app_dir" "$stage/usr/bin"
install -m0755 "$bundle/osmium" "$stage/$app_dir/osmium"
install -m0755 "$bundle/osmium-remote" "$stage/$app_dir/osmium-remote"
cp -a "$bundle/data" "$bundle/lib" "$stage/$app_dir/"
ln -s "../lib/$package/osmium" "$stage/usr/bin/osmium"
ln -s "../lib/$package/osmium-remote" "$stage/usr/bin/$package"

install -Dm644 "$repo/assets/osmium_logo.png" \
  "$stage/usr/share/icons/hicolor/512x512/apps/com.osmium.desktop.png"
install -Dm644 "$repo/LICENSE" "$stage/usr/share/doc/$package/copyright"
install -Dm644 "$repo/NOTICE" "$stage/usr/share/doc/$package/NOTICE"
install -Dm644 "$repo/native/deps/opus/COPYING" "$stage/usr/share/doc/$package/Opus.txt"
install -Dm644 "$repo/mobile/third_party/mbedtls/LICENSE" "$stage/usr/share/doc/$package/MbedTLS.txt"
install -Dm644 "$repo/linux/com.osmium.desktop.desktop" \
  "$stage/usr/share/applications/com.osmium.desktop.desktop"

cat >debian/control <<CONTROL
Source: $package
Section: net
Priority: optional
Maintainer: Osmium Linux Build <osmium@localhost>

Package: $package
Architecture: any
Description: Osmium remote desktop
CONTROL
substvars=$(dpkg-shlibdeps -O -l"$stage/$app_dir/lib" -x"$package" \
  "$stage/$app_dir/osmium" "$stage/$app_dir"/lib/*.so)
if [[ $substvars != shlibs:Depends=?* ]]; then
  echo "Could not resolve Ubuntu library dependencies." >&2
  exit 1
fi
depends=${substvars#shlibs:Depends=}
installed_size=$(du -sk "$stage/usr" | cut -f1)

cat >"$stage/DEBIAN/control" <<CONTROL
Package: $package
Version: $version
Architecture: $arch
Section: net
Priority: optional
Maintainer: Osmium Linux Build <osmium@localhost>
Installed-Size: $installed_size
Depends: $depends, desktop-file-utils, shared-mime-info
Recommends: gnome-keyring, libgl1-mesa-dri, zenity | kdialog, xdg-desktop-portal, pipewire, xclip
Suggests: xdg-desktop-portal-gnome | xdg-desktop-portal-kde
Homepage: https://www.osmium.org.cn
Description: Osmium remote desktop
 Remote desktop assistance and game streaming for Ubuntu.
CONTROL
(cat >"$stage/DEBIAN/postinst" <<'POSTINST'
#!/bin/sh
set -e

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database /usr/share/applications >/dev/null 2>&1 || :
fi
if command -v update-mime-database >/dev/null 2>&1 && [ -d /usr/share/mime ]; then
  update-mime-database /usr/share/mime >/dev/null 2>&1 || :
fi
exit 0
POSTINST
)
chmod 0755 "$stage/DEBIAN/postinst"
(cd "$stage" && find usr -type f -print0 | sort -z | xargs -0 md5sum >DEBIAN/md5sums)

name="${artifact}_${version}_${arch}.deb"
dpkg-deb --root-owner-group --build "$stage" "$work/$name" >&2
mkdir -p -- "$output"
pending=$(mktemp "$output/.$name.XXXXXX")
trap 'rm -f -- "$pending"; cleanup' EXIT
install -m0644 "$work/$name" "$pending"
mv -fT -- "$pending" "$output/$name"
realpath -- "$output/$name"
