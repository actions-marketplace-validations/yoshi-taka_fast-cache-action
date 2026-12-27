#!/usr/bin/env bash
# Prints the release binary for this platform, or explains why it is unsupported.
# Blood cross-compiles macOS, Linux and Windows for arm64 and x86_64.
set -euo pipefail
os=$(uname -s)
arch=$(uname -m)
case "$os-$arch" in
    Darwin-arm64) echo "fast-cache-macos-arm64" ;;
    Darwin-x86_64) echo "fast-cache-macos-x64" ;;
    Linux-x86_64) echo "fast-cache-linux-x86_64" ;;
    Linux-aarch64|Linux-arm64) echo "fast-cache-linux-arm64" ;;
    MINGW*-x86_64|MSYS*-x86_64|CYGWIN*-x86_64) echo "fast-cache-windows-x64.exe" ;;
    MINGW*-aarch64|MINGW*-arm64|MSYS*-aarch64|MSYS*-arm64|CYGWIN*-aarch64|CYGWIN*-arm64)
        echo "fast-cache-windows-arm64.exe" ;;
    *)
        echo "unsupported platform: $os-$arch (supported: macOS, Linux and Windows on arm64/x86_64)" >&2
        exit 1
        ;;
esac
