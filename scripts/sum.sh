#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Введите два числа. Например: ./sum.sh 5 3"
    exit 1
fi

sum=$(( $1 + $2 ))
echo "Сумма: $sum"
