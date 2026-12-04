#!/bin/bash

file=$1
old=$2
new=$3

if [ ! -f "$file" ] || [ -z "$old" ]; then
    echo "Пример: ./replace_text.sh text.txt кот пес"
    exit 1
fi

sed -i "s/$old/$new/g" "$file"
echo "Замена выполнена"
