# Матеріали звіту

Файли в цьому каталозі створює скрипт `../run_lab.sh` під час прогону на робочій станції:

| Файл | Вміст |
|---|---|
| `01_ansible_version_inventory.txt` | `ansible --version`, `ansible-inventory --graph`, `ansible local -m ping` |
| `02_before.txt` | стан системи до налаштування (`~/before.txt`) |
| `03_first_run.txt` | перший запуск `ansible-playbook local.yml -K` |
| `04_second_run.txt` | повторний запуск, у PLAY RECAP `changed=0` |
| `05_after.txt` | стан системи після налаштування + `curl http://127.0.0.1:8080` |
| `06_page_screenshot.png` | скріншот сторінки http://127.0.0.1:8080 |
