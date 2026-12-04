#!/bin/bash

add() {
    echo $(( $1 + $2 ))
}

subtract() {
    echo $(( $1 - $2 ))
}

multiply() {
    echo $(( $1 * $2 ))
}

divide() {
    if [ "$2" -eq 0 ]; then
        echo "На ноль делить нельзя"
    else
        echo $(( $1 / $2 ))
    fi
}

read -p "Введите первое целое число: " a
read -p "Введите второе целое число: " b
read -p "Выберите операцию (+, -, *, /): " operation

case "$operation" in
    +) add "$a" "$b" ;;
    -) subtract "$a" "$b" ;;
    '*') multiply "$a" "$b" ;;
    /) divide "$a" "$b" ;;
    *) echo "Неизвестная операция" ;;
esac
