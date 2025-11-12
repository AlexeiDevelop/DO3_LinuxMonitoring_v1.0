#!/usr/bin/env bash
set -euo pipefail

check_func() {

  if [[ $# -ne 1 ]]; then
    echo "error: скрипт принимает ровно 1 параметр." >&2
    return 1
  fi

  local arg="$1"
  if [[ -z "$arg" ]]; then
    echo "error: параметр пустой." >&2
    return 1
  fi

  if [[ "$arg" =~ ^[+-]?[0-9]+([.][0-9]+)?$ ]]; then
    echo "error: параметр не должен быть числом." >&2
    return 1
  fi

  return 0
}
