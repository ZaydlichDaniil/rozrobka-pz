# Базовий образ - офіційний легкий образ Python
FROM python:3.12-slim

# Робоча директорія всередині контейнера
WORKDIR /app/

# Оновлюємо pip
RUN python -m pip install --upgrade pip

# Спочатку копіюємо лише requirements.txt - так Docker кешує шар із залежностями
COPY requirements.txt .

# Встановлюємо залежності (--no-cache-dir зменшує розмір образу)
RUN python -m pip install --no-cache-dir -r requirements.txt

# Копіюємо код застосунку
COPY app.py .

# Порт, на якому працює Flask
EXPOSE 5000

# Команда, яка виконується при запуску контейнера
CMD ["python", "app.py"]
