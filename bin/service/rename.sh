#!/bin/sh
set -o errexit -o nounset

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
DIR="${1:-${HOME}/Downloads/output}"

python3 "$SCRIPT_DIR/../../lib/rename.py" "$DIR"
