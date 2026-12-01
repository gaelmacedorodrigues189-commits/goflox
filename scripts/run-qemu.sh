#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
test -f build/goflox.iso || { echo "Gere a ISO primeiro."; exit 1; }
qemu-system-x86_64 -m 512M -cdrom build/goflox.iso -serial stdio -no-reboot -no-shutdown
