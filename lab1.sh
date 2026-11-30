#!/bin/sh
# Лабораторна робота №1
# Скрипт запитує ім'я та вік користувача і виводить,
# скільки років йому буде через рік.

# Введення імені
echo "Введіть ваше ім'я:"
read name

# Перевірка, що ім'я не порожнє
while [ -z "$name" ]
do
    echo "Ім'я не може бути порожнім. Введіть ваше ім'я:"
    read name
done

# Введення віку
echo "Введіть ваш вік:"
read age

# Перевірка, що вік є цілим невід'ємним числом
while ! echo "$age" | grep -Eq '^[0-9]+$'
do
    echo "Вік має бути цілим числом. Введіть ваш вік:"
    read age
done

# Обчислення віку через рік
next_age=$((age + 1))

# Вибір правильної форми слова "рік" (1 рік, 2-4 роки, 5+ років)
last_two=$((next_age % 100))
last_one=$((next_age % 10))

if [ $last_two -ge 11 ] && [ $last_two -le 14 ];
then
    word="років"
elif [ $last_one -eq 1 ];
then
    word="рік"
elif [ $last_one -ge 2 ] && [ $last_one -le 4 ];
then
    word="роки"
else
    word="років"
fi

# Виведення результату
echo "Привіт $name, через рік тобі буде $next_age $word!"
