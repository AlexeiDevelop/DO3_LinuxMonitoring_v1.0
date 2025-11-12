#!/bin/bash

START=$(date +%s%N)
DIR="$1"

total_folders=$(find "$DIR" -type d 2> /dev/null | wc -l)
top5=$(du -sh "$DIR"/* 2>/dev/null | sort -rh | head -n 5)
total_files=$(find "$DIR" -type f 2> /dev/null | wc -l)

conf_files=$(find "$DIR" -type f -name '*.conf' 2> /dev/null | wc -l)
text_files=$(find "$DIR" -type f -name '*.txt' 2> /dev/null | wc -l)

exec_files=$(find "$DIR" -executable 2> /dev/null | wc -l)
log_files=$(find "$DIR" -name '*.log' 2> /dev/null | wc -l)

archive_files=$(find "$DIR" -type f \( -iname '*.zip' -o -iname '*.7z' -o -iname '*.tar' -o -iname '*.rar' -o -iname '*.gz' -o -iname '*.tgz' -o -iname '*.xz' \) 2> /dev/null | wc -l)
symlink_files=$(find -L "$DIR" -xtype l 2> /dev/null | wc -l)

top10_files=$(find "$DIR" -type f -print0 2>/dev/null | xargs -0 du -Sh 2>/dev/null | sort -rh | head -n 10 | awk '{size=$1; $1=""; path=substr($0,2); type=""; if (match(path, /\.[^.]+$/)) type=substr(path, RSTART+1); print NR " - " path ", " size ", " type }')
top10exec_files=$(find "$DIR" -type f -exec du -h {} + 2> /dev/null | sort -rh | head | awk '{printf("%d %s %s ", NR, $2, $1); system("md5sum " $2)}' | awk '{print $1" - "$2", "$3", "$4}')

echo "Total number of folders (including all nested ones) = $total_folders"
echo "TOP 5 folders of maximum size arranged in descending order (path and size):"
echo "$top5"
echo "Total number of files = $total_files"
echo "Number of:"
echo "Configuration files (with the .conf extension) = $conf_files"
echo "Text files = $text_files"
echo "Executable files = $exec_files"
echo "Log files (with the extension .log) = $log_files"
echo "Archive files = $archive_files"
echo "Symbolic links = $symlink_files"
echo -e "\033[107m TOP 10 files of maximum size arranged in descending order (path, size and type):\033[0m"
echo "$top10_files"
echo -e "\033[107m TOP 10 executable files of the maximum size arranged in descending order (path, size and MD5 hash of file):\033[0m"
echo "$top10exec_files"
END=$(date +%s%N)
RUN_TIME=$((END-START))
echo "$RUN_TIME" | awk '{printf "Script execution time (in seconds) = %.2f\n", $1/1000000000}'