#!/bin/sh
# Install the native LowIR library and driver used by the GM backend.
set -eu

version=${URUSTC_VERSION:-0.19.0}
case "$(uname -s)-$(uname -m)" in
  Linux-x86_64)  platform=linux-x86_64 ;;
  Linux-aarch64) platform=linux-aarch64 ;;
  Darwin-x86_64) platform=macos-x86_64 ;;
  Darwin-arm64)  platform=macos-arm64 ;;
  *) echo "urustc needs Linux or macOS on x86-64 or Arm64" >&2; exit 1 ;;
esac

url="https://github.com/urustc/urustc/releases/download/v$version"
archive="urustc-v$version-$platform.tar.gz"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
curl -fsSL "$url/$archive" -o "$tmp/$archive"
curl -fsSL "$url/SHA256SUMS" -o "$tmp/SHA256SUMS"
(
  cd "$tmp"
  awk -v file="$archive" '$2 == file' SHA256SUMS | shasum -a 256 -c -
)

mkdir -p plugins/urustc
tar -xzf "$tmp/$archive" -C plugins/urustc --strip-components=1
