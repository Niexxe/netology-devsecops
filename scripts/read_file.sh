#!/bin/bash

file=$1

if [ ! -f "$file" ]; then
    echo "Файл не найден. Пример: ./read_file.sh text.txt"
    exit 1
fi

while IFS= read -r line || [ -n "$line" ]; do
    echo "$line"
done < "$file"
