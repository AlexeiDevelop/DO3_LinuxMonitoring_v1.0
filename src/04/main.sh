#!/usr/bin/env bash

set -euo pipefail

source "$(dirname "$0")/validate.sh"
source "$(dirname "$0")/colors.sh"
source "$(dirname "$0")/sysinfo.sh"

give_args

print_all "$LBG" "$LFG" "$VBG" "$VFG" || exit 1

print_info || exit 1