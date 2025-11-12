#!/usr/bin/env bash

set -euo pipefail

printf_func () {
    echo "HOSTNAME: $(hostname)"

    echo "TIMEZONE: $(timedatectl | grep "Time zone:" | sed 's/.*Time zone: //')"
    
    echo "USER: $(whoami)"

    echo "OS: $(hostnamectl | grep "Operating System:" | sed 's/.*Operating System: //')"
    
    echo "DATE: $(date +"%d %b %Y %H:%M:%S")"

    echo "UPTIME: $(uptime | awk '{print $1, $2, $3, $4, $5}')"

    echo "UPTIME_SEC: $(awk '{print int($1)}' /proc/uptime)"

    IP=$(ip -4 a | awk '/^[2-9]+: / {getline; print $2; exit}')
    echo "IP: $IP"

    echo "MASK: $(ipcalc "$IP"| grep -w "Netmask" | awk '{print $2}')"

    echo "GATEWAY: $(ip route | awk '/^default/ {print $3; exit}')"

    RAM_TOTAL=$(free -b | awk /'Mem:/ {printf "%.3f GB", $2/1024/1024/1024}')
    echo "RAM_TOTAL: $RAM_TOTAL"

    RAM_USED=$(free -b | awk /'Mem:/ {printf "%.3f GB", $3/1024/1024/1024}')
    echo "RAM_USED: $RAM_USED"

    RAM_FREE=$(free -b | awk /'Mem:/ {printf "%.3f GB", $4/1024/1024/1024}')
    echo "RAM_FREE: $RAM_FREE"

    SPACE_ROOT=$(df -B1 / | awk 'NR==2 {printf "%.2f MB", $2/1024/1024}')
    echo "SPACE_ROOT: $SPACE_ROOT"

    SPACE_ROOT_USED=$(df -B1 / | awk 'NR==2 {printf "%.2f MB", $3/1024/1024}')
    echo "SPACE_ROOT_USED: $SPACE_ROOT_USED"

    SPACE_ROOT_FREE=$(df -B1 / | awk 'NR==2 {printf "%.2f MB", $4/1024/1024}')
    echo "SPACE_ROOT_FREE: $SPACE_ROOT_FREE"

    return 0
}

