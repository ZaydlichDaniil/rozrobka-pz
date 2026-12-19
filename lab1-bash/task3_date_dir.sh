#!/bin/bash
# Завдання 3: створення директорії з іменем у форматі поточної дати YYYY-MM-DD
# Використання: ./task3_date_dir.sh
# Директорія створюється у поточному робочому каталозі

# date +%Y-%m-%d формує рядок з датою, наприклад 2025-10-23
DIRNAME=$(date +%Y-%m-%d)

# -d перевіряє, чи існує директорія з таким іменем
if [ -d "$DIRNAME" ]; then
    echo "Directory exists: $DIRNAME"
else
    mkdir "$DIRNAME"
    echo "Directory created: $(pwd)/$DIRNAME"
fi
