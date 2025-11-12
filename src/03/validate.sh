#!/usr/bin/env bash

set -euo pipefail

validate_args() {
    if [ "$#" -ne 4 ]; then
        echo "ошибка: необходимо ровно 4 параметра" >&2
        return 1
    fi

    for i in 1 2 3 4; do
        arg="${!i}"
        if ! [[ "$arg" =~ ^[1-6]$ ]]; then
            echo "ошибка: параметр $i должен быть целым числом 1..6, а не '$arg'." >&2
            return 1
    fi
    done

    if [ "$1" -eq "$2" ]; then
        echo "ошибка: цвет фона и шрифта ЛЕВОГО столбца совпадают ($1==$2)." >&2
        return 1
    fi

    if [ "$3" -eq "$4" ]; then
        echo "ошибка: цвет фона и шрифта ПРАВОГО столбца совпадают ($3==$4)." >&2
        return 1
    fi
}