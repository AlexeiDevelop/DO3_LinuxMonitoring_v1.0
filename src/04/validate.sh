#!/usr/bin/env bash

set -euo pipefail

declare -g LBG LFG VBG VFG
declare -g value1 value2 value3 value4
declare -g flag_1=0

validate_args() {

    local config_way
    config_way="$(dirname "$0")/config_main.txt"

    value1=$(sed -n '1p' "$config_way" | cut -d'=' -f2 2>/dev/null)
    value2=$(sed -n '2p' "$config_way" | cut -d'=' -f2 2>/dev/null)
    value3=$(sed -n '3p' "$config_way" | cut -d'=' -f2 2>/dev/null)
    value4=$(sed -n '4p' "$config_way" | cut -d'=' -f2 2>/dev/null)

    if [[ -z "$value1" || -z "$value2" || -z "$value3" || -z "$value4" ]]; then
        return 1
    fi

    for val in "$value1" "$value2" "$value3" "$value4"; do
        if ! [[ "$val" =~ ^[1-6]$ ]]; then
            return 1
        fi
    done

    if [[ "$value1" == "$value2" || "$value3" == "$value4" ]]; then
        return 1
    fi

    return 0
}

give_args() {
    LBG=1
    LFG=2
    VBG=3
    VFG=4
    
    if validate_args; then
        LBG="$value1"
        LFG="$value2"
        VBG="$value3"
        VFG="$value4"

        flag_1=1
    fi 
}

print_info() {
    if [[ "$flag_1" -eq 0 ]]; then
        echo ""
        echo "default configuration:"
        echo "Column 1 background = 1 (white)"
        echo "Column 1 font color = 2 (red)"
        echo "Column 2 background = 3 (green)"
        echo "Column 2 font color = 4 (blue)"
    
    else
        declare -A my_array
        my_array[1]="white"
        my_array[2]="red"
        my_array[3]="green"
        my_array[4]="blue"
        my_array[5]="purple"
        my_array[6]="black"

        echo ""
        echo "user configuration:"
        echo "Column 1 background = ${value1} (${my_array[$value1]})"
        echo "Column 1 font color = ${value2} (${my_array[$value2]})"
        echo "Column 2 background = ${value3} (${my_array[$value3]})"
        echo "Column 2 font color = ${value4} (${my_array[$value4]})"

    fi
}