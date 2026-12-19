# Підключаємо Flask для створення сервера та request для читання адресного рядка
from flask import Flask, request

# Створюємо саму програму (наш веб-сервер)
app = Flask(__name__)


# Головна сторінка "/": сервер віддає текст "Hello World!"
@app.route('/', methods=['GET'])
def hello_world():
    return "Hello World!"


# Сторінка "/currency": повертає курс валют
# Приклад запиту: /currency?today&key=USD
@app.route('/currency', methods=['GET'])
def get_currency():
    # Беремо параметр key з посилання, якщо його немає - за замовчуванням USD
    param_key = request.args.get('key', 'USD').upper()

    # Фіксовані курси (для навчального прикладу)
    rates = {"USD": 41.5, "EUR": 48.2}

    if param_key not in rates:
        return f"Unknown currency: {param_key}", 404

    return f"{param_key} - {rates[param_key]}"


# Службова сторінка для перевірки, що контейнер живий
@app.route('/health', methods=['GET'])
def health():
    return {"status": "ok"}


# Ця умова перевіряє, що ми запускаємо саме цей файл, а не імпортуємо його кудись
if __name__ == '__main__':
    # host='0.0.0.0' - сервер доступний ззовні контейнера (інакше docker run -p не спрацює)
    # port=5000 - порт, який ми відкриваємо в Dockerfile (EXPOSE 5000)
    app.run(host='0.0.0.0', port=5000)
