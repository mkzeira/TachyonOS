#!/usr/bin/env bash
set -euo pipefail

BASE_ISO="${1:?uso: remaster.sh <base.iso> [saida.iso]}"
OUT_ISO="${2:-TachyonOS.iso}"
WORK="${WORKDIR:-/work}"
I="$WORK/iso"
R="$WORK/root"

rm -rf "$I" "$R"
mkdir -p "$I"

xorriso -osirrox on -indev "$BASE_ISO" -extract / "$I"
chmod -R u+w "$I"

SQUASH="$I/casper/filesystem.squashfs"
unsquashfs -d "$R" "$SQUASH"

if [ -d "$WORK/overlay" ]; then
  rsync -a "$WORK/overlay/" "$R/"
fi

echo "TachyonOS" > "$R/etc/hostname"

cat > "$R/etc/os-release" <<'EOF'
NAME="TachyonOS"
PRETTY_NAME="TachyonOS 1.0 (Pt-BR)"
ID=tachyonos
ID_LIKE=ubuntu
VERSION="1.0"
VERSION_CODENAME=noble
HOME_URL="https://github.com/mkzeira/TachyonOS"
EOF

PO="$R/usr/share/plasma/plasmoids/menu11/translate/pt_BR.po"
if [ -f "$PO" ]; then
  mkdir -p "$R/usr/share/locale/pt_BR/LC_MESSAGES"
  msgfmt -o "$R/usr/share/locale/pt_BR/LC_MESSAGES/plasma_applet_menu11.mo" "$PO" || true
fi

mksquashfs "$R" "$SQUASH.new" -comp xz -noappend
mv "$SQUASH.new" "$SQUASH"

cd "$I"
xorriso -as mkisofs -r -V "TACHYONOS" -o "$OUT_ISO" \
  -isohybrid-mbr "$I/isolinux/isohdpfx.bin" \
  -c isolinux/boot.cat \
  -b isolinux/isolinux.bin \
  -no-emul-boot -boot-load-size 4 -boot-info-table \
  -eltorito-alt-boot \
  -e boot/grub/efi.img -no-emul-boot -isohybrid-gpt-basdat \
  "$I"

echo "OK: $OUT_ISO"
