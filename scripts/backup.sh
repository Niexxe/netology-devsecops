#!/bin/bash

source_dir=$1
backup_dir=$2

if [ ! -d "$source_dir" ] || [ -z "$backup_dir" ]; then
    echo "Пример: ./backup.sh source backup"
    exit 1
fi

mkdir -p "$backup_dir"
today=$(date +%Y-%m-%d)

for file in "$source_dir"/*; do
    if [ -f "$file" ]; then
        name=$(basename "$file")
        cp "$file" "$backup_dir/${name}_$today"
        echo "Скопирован: $name"
    fi
done
