#!/usr/bin/env bash
set -euo pipefail

source "$(dirname "$0")/check_func.sh"

check_func "$@" || exit 1

echo "$1"