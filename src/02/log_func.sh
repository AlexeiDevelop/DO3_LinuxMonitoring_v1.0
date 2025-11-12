#!/usr/bin/env bash

log_func () {
    echo
    read -r -p "Сохранить вывод в файл? (Y/N): " ans
    case "$ans" in
    Y|y)
        fname="$(date +'%d_%m_%y_%H_%M_%S').status"
        printf_func > "$fname"
        echo "Сохранено: $fname"
        ;;
    *)
        echo "Данные не сохранены."
        ;;
    esac

    return 0
}
