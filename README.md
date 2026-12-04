# Bash Practice

Учебный проект по изучению Bash. Содержит 10 небольших скриптов, написанных в рамках практической работы.

## Цель проекта

Научиться работать с переменными, условиями, циклами, файлами, аргументами командной строки и функциями в Bash.

## Структура проекта

```text
bash-practice/
├── .github/workflows/bash.yml
├── scripts/                 # Решения заданий
│   ├── hello.sh
│   ├── greet.sh
│   ├── check_number.sh
│   ├── countdown.sh
│   ├── file_manager.sh
│   ├── sum.sh
│   ├── read_file.sh
│   ├── replace_text.sh
│   ├── backup.sh
│   └── math_operations.sh
├── examples/                # Примеры входных файлов
│   ├── text.txt
│   └── source/test.txt
├── .gitattributes
├── .gitignore
└── README.md
```

## Задания

| № | Скрипт | Описание | Запуск из корня проекта |
|---|---|---|---|
| 1 | [hello.sh](scripts/hello.sh) | Вывод приветствия | `bash scripts/hello.sh` |
| 2 | [greet.sh](scripts/greet.sh) | Ввод имени | `bash scripts/greet.sh` |
| 3 | [check_number.sh](scripts/check_number.sh) | Проверка знака числа | `bash scripts/check_number.sh` |
| 4 | [countdown.sh](scripts/countdown.sh) | Обратный отсчет | `bash scripts/countdown.sh 5` |
| 5 | [file_manager.sh](scripts/file_manager.sh) | Создание и удаление файлов | `bash scripts/file_manager.sh` |
| 6 | [sum.sh](scripts/sum.sh) | Сумма двух чисел | `bash scripts/sum.sh 5 3` |
| 7 | [read_file.sh](scripts/read_file.sh) | Чтение файла | `bash scripts/read_file.sh examples/text.txt` |
| 8 | [replace_text.sh](scripts/replace_text.sh) | Замена текста | `bash scripts/replace_text.sh work/text.txt кот пес` |
| 9 | [backup.sh](scripts/backup.sh) | Копирование файлов с датой | `bash scripts/backup.sh examples/source backup` |
| 10 | [math_operations.sh](scripts/math_operations.sh) | Арифметические операции | `bash scripts/math_operations.sh` |

## Запуск

Для работы нужен Linux (например, Kali или Ubuntu) с Bash и стандартными утилитами GNU. Откройте терминал в корне проекта.

```bash
chmod +x scripts/*.sh
./scripts/hello.sh
./scripts/sum.sh 5 3
```

Пример результата:

```text
Hello, World!
Сумма: 8
```

Перед заданием 8 создайте рабочую копию файла:

```bash
mkdir -p work
cp examples/text.txt work/text.txt
bash scripts/replace_text.sh work/text.txt кот пес
cat work/text.txt
```

Задание 5 рекомендуется запускать в чистой рабочей папке, чтобы не удалить существующие одноименные файлы:

```bash
mkdir -p work
(cd work && bash ../scripts/file_manager.sh)
```

## Проверка синтаксиса

```bash
for file in scripts/*.sh; do
    bash -n "$file" || exit 1
done
```

GitHub Actions автоматически выполняет такую же проверку при push и pull request. Это проверка синтаксиса, а не полноценное функциональное тестирование.

## Что изучено

- Переменные, ввод и вывод (`read`, `echo`)
- Условия `if`, `elif`, `else` и `case`
- Циклы `for` и `while`
- Аргументы `$1`, `$2`, `$#`
- Работа с файлами (`mkdir`, `touch`, `rm`, `cp`, `sed`)
- Функции и арифметические операции

## Ограничения

Скрипты учебные: ожидается корректный ввод целых чисел, деление целочисленное. Замена текста использует обычные слова без специальных символов регулярных выражений. Резервное копирование не рекурсивное, скрытые файлы не копируются; повторный запуск в тот же день может перезаписать копию. Скрипты не предназначены для использования в production без доработки.
