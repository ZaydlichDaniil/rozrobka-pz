#!/usr/bin/env bash
# Повний прогін лабораторної роботи з автоматичним збором матеріалів для звіту.
# Запуск із каталогу проєкту:  ./run_lab.sh
# Пароль sudo буде запитано (ключ -K) на кожному запуску ansible-playbook.
set -uo pipefail
cd "$(dirname "$0")"
R=report
mkdir -p "$R"

if ! command -v ansible-playbook >/dev/null 2>&1; then
  echo "Ansible не встановлено. Виконайте: sudo apt update && sudo apt install -y ansible" >&2
  exit 1
fi
if [ "$(id -u)" -eq 0 ]; then
  echo "Не запускайте від root: увійдіть звичайним користувачем (напр. kali), become спрацює через sudo (-K)." >&2
  exit 1
fi

state() {  # стан системи: hostname, час/локаль, firewall
  echo "### hostnamectl";  hostnamectl 2>&1
  echo; echo "### timedatectl"; timedatectl 2>&1
  echo; echo "### sudo ufw status"; sudo ufw status 2>&1
  echo; echo "### locale -a | grep uk"; locale -a 2>&1 | grep -i uk || echo "(немає)"
}

echo ">>> 0. Колекції Ansible"
ansible-galaxy collection install -r requirements.yml

echo ">>> 1. Версія Ansible та інвентар"
{ ansible --version; echo; ansible-inventory --graph; } | tee "$R/01_ansible_version_inventory.txt"
ansible local -m ansible.builtin.ping | tee -a "$R/01_ansible_version_inventory.txt"

echo ">>> 2. Стан ДО налаштування"
if [ -f ~/before.txt ]; then cp ~/before.txt "$R/02_before.txt"; else state | tee ~/before.txt > "$R/02_before.txt"; fi

echo ">>> 3. Перевірка синтаксису і перший запуск"
ansible-playbook local.yml --syntax-check
ansible-playbook local.yml -K 2>&1 | tee "$R/03_first_run.txt"

echo ">>> 4. Повторний запуск (очікуємо changed=0)"
ansible-playbook local.yml -K 2>&1 | tee "$R/04_second_run.txt"

echo ">>> 5. Стан ПІСЛЯ налаштування"
state | tee "$R/05_after.txt"
{ echo; echo "### curl http://127.0.0.1:8080"; curl -s http://127.0.0.1:8080; } | tee -a "$R/05_after.txt"

echo
echo "PLAY RECAP першого запуску:";  grep -A1 "PLAY RECAP" "$R/03_first_run.txt" | tail -1
echo "PLAY RECAP повторного запуску:"; grep -A1 "PLAY RECAP" "$R/04_second_run.txt" | tail -1
echo
echo "Готово. Відкрийте http://127.0.0.1:8080, зробіть скріншот і збережіть як $R/06_page_screenshot.png"
