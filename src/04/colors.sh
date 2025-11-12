#!/usr/bin/env bash

color_name() {
  case "$1" in
    1) echo "white"  ;;
    2) echo "red"    ;;
    3) echo "green"  ;;
    4) echo "blue"   ;;
    5) echo "purple" ;;
    6) echo "black"  ;;
    *) echo "unknown";;
  esac
}

fg_code() {
  case "$1" in
    1) echo "37" ;; # white
    2) echo "31" ;; # red
    3) echo "32" ;; # green
    4) echo "34" ;; # blue
    5) echo "35" ;; # purple (magenta)
    6) echo "30" ;; # black
    *) echo "39" ;; # default
  esac
}

bg_code() {
  case "$1" in
    1) echo "47" ;; # white
    2) echo "41" ;; # red
    3) echo "42" ;; # green
    4) echo "44" ;; # blue
    5) echo "45" ;; # purple (magenta)
    6) echo "40" ;; # black
    *) echo "49" ;; # default
  esac
}

make_ansi() {
    local bg="$1" fg="$2"
    printf "\033[%s;%sm" "$(bg_code "$bg")" "$(fg_code "$fg")"
}

reset_ansi() { printf "\033[0m"; }