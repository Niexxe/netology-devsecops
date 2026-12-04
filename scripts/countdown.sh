#!/bin/bash

number=$1

if [ -z "$number" ]; then
    echo "Укажите число. Например: ./countdown.sh 5"
    exit 1
fi

for ((i=number; i>=0; i--)); do
    echo "$i"
done
