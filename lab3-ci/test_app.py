# Прості тести для app.py, які запускаються в GitHub Actions перед збіркою образу
from app import app


def test_hello_world():
    client = app.test_client()
    response = client.get('/')
    assert response.status_code == 200
    assert response.text == "Hello World!"


def test_currency_default():
    client = app.test_client()
    response = client.get('/currency?today')
    assert response.status_code == 200
    assert response.text == "USD - 41.5"


def test_currency_eur():
    client = app.test_client()
    response = client.get('/currency?key=eur')
    assert response.text == "EUR - 48.2"


def test_currency_unknown():
    client = app.test_client()
    response = client.get('/currency?key=XYZ')
    assert response.status_code == 404


def test_health():
    client = app.test_client()
    response = client.get('/health')
    assert response.json == {"status": "ok"}
