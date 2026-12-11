#!/usr/bin/env bash
set -euo pipefail

source dependencies.sh

mkdir -p ~/.byond/bin
download="$(mktemp ~/.byond/bin/.librust_g.XXXXXX)"
trap 'rm -f -- "$download"' EXIT
wget -nv -O "$download" "https://github.com/tgstation/rust-g/releases/download/$RUST_G_VERSION/librust_g.so"
printf '%s  %s\n' "$RUST_G_LINUX_SHA256" "$download" | sha256sum --check
mv "$download" ~/.byond/bin/librust_g.so
chmod +x ~/.byond/bin/librust_g.so
ldd ~/.byond/bin/librust_g.so
