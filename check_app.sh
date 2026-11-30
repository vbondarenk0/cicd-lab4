#!/bin/bash
# Лабораторна робота №2, завдання 2
# Скрипт читає конфігурацію з файлу .env і перевіряє
# за допомогою curl, чи відповідає застосунок на порту APP_PORT.

ENV_FILE=".env"

# Перевірка наявності файлу конфігурації
if [[ ! -f "$ENV_FILE" ]]; then
    echo "Помилка: файл $ENV_FILE не знайдено" >&2
    exit 1
fi

# Читання .env з автоматичним експортом змінних
set -a
source "$ENV_FILE"
set +a

# Перевірка, що потрібні змінні задані
if [[ -z "$URL" || -z "$APP_PORT" ]]; then
    echo "Помилка: у $ENV_FILE мають бути задані URL та APP_PORT" >&2
    exit 1
fi

ADDRESS="$URL:$APP_PORT"
echo "Перевірка доступності $ADDRESS ..."

# -s - без індикатора прогресу, -o /dev/null - не виводити тіло відповіді,
# -w "%{http_code}" - вивести лише HTTP-код, --max-time 5 - тайм-аут 5 с
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "$ADDRESS")

if [[ "$HTTP_CODE" == "000" ]]; then
    echo "FAIL: застосунок на порту $APP_PORT не відповідає"
    exit 1
elif [[ "$HTTP_CODE" -ge 200 && "$HTTP_CODE" -lt 400 ]]; then
    echo "OK: застосунок працює (HTTP $HTTP_CODE)"
    exit 0
else
    echo "WARNING: застосунок відповів з кодом HTTP $HTTP_CODE"
    exit 1
fi
