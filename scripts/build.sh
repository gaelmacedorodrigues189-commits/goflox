#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
: "${LIMINE_DIR:?Defina LIMINE_DIR para a pasta do Limine}"
make iso
