#!/usr/bin/env bash

set -euo pipefail

source "$(dirname "$0")/validate.sh"
source "$(dirname "$0")/colors.sh"
source "$(dirname "$0")/sysinfo.sh"

validate_args "$@" || exit 1

LBG="$1"
LFG="$2"
VBG="$3"
VFG="$4"

print_all "$LBG" "$LFG" "$VBG" "$VFG" || exit 1
