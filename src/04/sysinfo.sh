#!/usr/bin/env bash

kv() {
    local key="$1" val="$2" lhs="$3" rhs="$4" rs="$5"
    printf "%b%s%b: %b%s%b\n" "$lhs" "$key" "$rs" "$rhs" "$val" "$rs"
}

print_all() {
    local LBG="$1" LFG="$2" VBG="$3" VFG="$4"

  # ANSI цвета
    local LHS RHS RS
    LHS=$(make_ansi "$LBG" "$LFG")
    RHS=$(make_ansi "$VBG" "$VFG")
    RS=$(reset_ansi)

    HOSTNAME="$(hostname)"
    TIMEZONE="$(timedatectl | grep 'Time zone:' | sed 's/.*Time zone: //')"
    USERNAME="$(whoami)"
    OS="$(hostnamectl | grep 'Operating System:' | sed 's/.*Operating System: //')"
    DATE_STR="$(date +"%d %b %Y %H:%M:%S")"
    UPTIME="$(uptime | awk '{print $1, $2, $3, $4, $5}')"
    UPTIME_SEC="$(awk '{print int($1)}' /proc/uptime)"

    IP="$(ip -4 a | awk '/^[0-9]+: / {getline; if ($2 ~ /\//) {print $2; exit}}' | cut -d/ -f1)"
    MASK="$(ipcalc "$IP"| grep -w "Netmask" | awk '{print $2}')"
    GATEWAY="$(ip route | awk '/^default/ {print $3; exit}')"

    RAM_TOTAL="$(free -b | awk '/Mem:/ {printf "%.3f GB", $2/1024/1024/1024}')"
    RAM_USED="$( free -b | awk '/Mem:/ {printf "%.3f GB", $3/1024/1024/1024}')"
    RAM_FREE="$( free -b | awk '/Mem:/ {printf "%.3f GB", $4/1024/1024/1024}')"

    SPACE_ROOT="$(      df -B1 / | awk 'NR==2 {printf "%.2f MB", $2/1024/1024}')"
    SPACE_ROOT_USED="$( df -B1 / | awk 'NR==2 {printf "%.2f MB", $3/1024/1024}')"
    SPACE_ROOT_FREE="$( df -B1 / | awk 'NR==2 {printf "%.2f MB", $4/1024/1024}')"

  # === Печать ===
    kv "HOSTNAME"       "$HOSTNAME"       "$LHS" "$RHS" "$RS"
    kv "TIMEZONE"       "$TIMEZONE"       "$LHS" "$RHS" "$RS"
    kv "USER"           "$USERNAME"       "$LHS" "$RHS" "$RS"
    kv "OS"             "$OS"             "$LHS" "$RHS" "$RS"
    kv "DATE"           "$DATE_STR"       "$LHS" "$RHS" "$RS"
    kv "UPTIME"         "$UPTIME"         "$LHS" "$RHS" "$RS"
    kv "UPTIME_SEC"     "$UPTIME_SEC"     "$LHS" "$RHS" "$RS"
    kv "IP"             "$IP"             "$LHS" "$RHS" "$RS"
    kv "MASK"           "$MASK"           "$LHS" "$RHS" "$RS"
    kv "GATEWAY"        "$GATEWAY"        "$LHS" "$RHS" "$RS"
    kv "RAM_TOTAL"      "$RAM_TOTAL"      "$LHS" "$RHS" "$RS"
    kv "RAM_USED"       "$RAM_USED"       "$LHS" "$RHS" "$RS"
    kv "RAM_FREE"       "$RAM_FREE"       "$LHS" "$RHS" "$RS"
    kv "SPACE_ROOT"     "$SPACE_ROOT"     "$LHS" "$RHS" "$RS"
    kv "SPACE_ROOT_USED" "$SPACE_ROOT_USED" "$LHS" "$RHS" "$RS"
    kv "SPACE_ROOT_FREE" "$SPACE_ROOT_FREE" "$LHS" "$RHS" "$RS"
}
