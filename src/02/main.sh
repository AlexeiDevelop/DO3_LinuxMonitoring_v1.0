#!/usr/bin/env bash
set -euo pipefail

source "$(dirname "$0")/printf_func.sh"

source "$(dirname "$0")/log_func.sh"

printf_func "$@" || exit 1

log_func "$@" || exit 1