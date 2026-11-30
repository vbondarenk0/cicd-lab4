#!/bin/bash
# Лабораторна робота №2, завдання 1
# Скрипт перевіряє властивості файлів, імена яких задані в масиві.

# Масив імен файлів для перевірки
files=("readme.txt" "empty.txt" "deploy.sh" "secret.txt" "missing.txt")

# Функція виводить результат однієї перевірки
print_check() {
    # $1 - опис перевірки, $2 - результат (0 - так, інакше - ні)
    if [[ $2 -eq 0 ]]; then
        echo "  [+] $1"
    else
        echo "  [-] $1"
    fi
}

# Функція перевіряє всі властивості одного файлу
check_file() {
    local file="$1"
    echo "Файл: $file"

    # Якщо файлу немає, інші перевірки не мають сенсу
    if [[ ! -e "$file" ]]; then
        echo "  [-] файл не існує"
        return
    fi

    print_check "файл існує" 0

    [[ -r "$file" ]]
    print_check "доступний для читання" $?

    [[ -w "$file" ]]
    print_check "доступний для запису" $?

    [[ -s "$file" ]]
    print_check "має ненульовий розмір" $?

    [[ -x "$file" ]]
    print_check "є виконуваним" $?
}

# Обхід масиву циклом for
for file in "${files[@]}"; do
    check_file "$file"
    echo
done
