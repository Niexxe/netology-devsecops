#!/bin/bash

mkdir -p my_folder
cd my_folder || exit 1

touch file1.txt file2.txt file3.txt
echo "Файлы созданы:"
ls

rm file1.txt file2.txt file3.txt
echo "Файлы удалены"

cd ..
echo "Вернулись в исходную директорию"
