#!/bin/sh
# Builds borch and installs it into ~/.local/bin (or $PREFIX/bin).
set -eu
cd "$(dirname "$0")/.."
bin=${PREFIX:-$HOME/.local}/bin
if ! command -v blood >/dev/null 2>&1; then
  PATH="$HOME/.blood/bin:$PATH"
  export PATH
fi
if ! command -v blood >/dev/null 2>&1; then
  printf 'Blood is not installed. Install Blood 0.0.25? [Y/n] '
  read -r answer || answer=n
  case "$answer" in
    ""|y|Y|yes|YES) ;;
    *) echo "Blood is required to build borch." >&2; exit 1 ;;
  esac
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  curl -fsSL --proto '=https' https://raw.githubusercontent.com/anomalyco/blood/v0.0.25/tools/install/install.sh -o "$tmp/install.sh"
  sh "$tmp/install.sh" --version 0.0.25
fi
mkdir -p "$bin"
blood build -o "$bin/borch"
echo "Installed $bin/borch"
case ":$PATH:" in
  *":$bin:"*) ;;
  *) echo "Add it to your PATH: export PATH=\"$bin:\$PATH\"" ;;
esac
