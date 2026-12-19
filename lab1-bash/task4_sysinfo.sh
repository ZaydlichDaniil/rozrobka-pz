#!/bin/bash
# Завдання 4: діагностика системи - вивід основної інформації про систему
# Використання: ./task4_sysinfo.sh

echo "========== Діагностика системи =========="

# Ім'я хоста (комп'ютера)
echo "Hostname:        $(hostname)"

# Версія ядра Linux
echo "Kernel version:  $(uname -r)"

# Час роботи системи: uptime -p виводить у зручному вигляді (up 2 hours, 5 minutes)
echo "Uptime:          $(uptime -p)"

# Повний вивід uptime: поточний час, час роботи, кількість користувачів, навантаження
echo "Uptime (full):  $(uptime)"

# Поточний користувач
echo "Current user:    $(whoami)"

echo "=========================================="
