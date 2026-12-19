# Лабораторна робота 3 - Continuous Integration (GitHub Actions)

Виконав: Зайдліч Данііл, група ІСТ-23-1  
Дисципліна: «Розробка програмного забезпечення»

Flask-застосунок (курс валют), який при кожному `push` у `main`:
1. проходить тести (`pytest`);
2. збирається в Docker-образ;
3. завантажується на Docker Hub як `<login>/currency-app:latest`.

## Структура

```
app.py                         - Flask-застосунок (порт 5000)
test_app.py                    - тести
requirements.txt               - залежності
Dockerfile                     - опис образу
.github/workflows/lab3-ci.yml   - сценарій CI (у корені репозиторію, бо GitHub читає workflow лише звідти)
```

## Налаштування

1. Docker Hub -> My Profile -> Edit -> Personal Access Tokens -> Generate (Read & Write).
2. Репозитарій `rozrobka-pz` -> Settings -> Secrets and variables -> Actions -> New repository secret:
   - `DOCKERHUB_USERNAME` - логін Docker Hub
   - `DOCKERHUB_TOKEN` - токен з п.1
3. Будь-яка зміна в папці `lab3-ci/` і `git push` у `main` запускає CI (або вручну: Actions -> Run workflow)
4. Вкладка **Actions** - обидві задачі (test, build-and-push) мають бути зеленими.

## Локальний запуск

```bash
docker pull <login>/currency-app:latest
docker run -p 5000:5000 <login>/currency-app:latest
```

Перевірка: http://localhost:5000/ , http://localhost:5000/currency?today&key=USD , http://localhost:5000/health
