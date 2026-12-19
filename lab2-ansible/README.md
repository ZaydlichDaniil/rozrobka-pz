# Лабораторна робота 2 - налаштування локальної ОС Linux за допомогою Ansible

Виконав: Зайдліч Данііл, група ІСТ-23-1

Після перевстановлення системи одна команда `ansible-playbook local.yml -K` повертає
робочу станцію до потрібного стану. Ansible керує тією ж машиною, на якій запущений
(`ansible_connection=local`), без SSH.

## Структура

```
lab2-ansible/
├── ansible.cfg              - налаштування Ansible (інвентар, sudo)
├── inventory.ini            - localhost, ansible_connection=local
├── requirements.yml         - колекції community.general, community.crypto, ansible.posix
├── local.yml                - playbook (задачі 5.1-5.6 + handler Reload nginx)
├── group_vars/
│   └── local.yml            - змінні проєкту
├── templates/
│   ├── bash_aliases.j2      - ~/.bash_aliases
│   ├── backup-home.sh.j2    - скрипт резервного копіювання
│   ├── index.html.j2        - сторінка локального сайту
│   ├── nginx_dev.conf.j2    - конфігурація сайту nginx (127.0.0.1:8080)
│   └── ssh_config.j2        - ~/.ssh/config для github.com
├── run_lab.sh               - повний прогін + збір матеріалів для звіту
└── report/                  - матеріали звіту (вивід команд, PLAY RECAP, скріншот)
```

## Що налаштовує playbook

| № | Задача | Модулі | become |
|---|---|---|---|
| 5.1 | Ім'я хоста `ws-zaidlich` (+ `/etc/hosts`), часовий пояс `Europe/Kyiv`, локаль `uk_UA.UTF-8` | `hostname`, `lineinfile`, `community.general.timezone`, `community.general.locale_gen` | так |
| 5.2 | `apt upgrade: safe`, встановлення `base_packages`, видалення `removed_packages` (кожне однією задачею, без циклу), служба `unattended-upgrades` | `apt`, `service` | так |
| 5.3 | `~/.ssh` (0700), ключ `id_ed25519` без перезапису, `~/.ssh/config` (0600), вивід публічного ключа через `register` | `file`, `community.crypto.openssh_keypair`, `template`, `debug` | ні |
| 5.4 | nginx: вимкнено default, сайт `dev` на `127.0.0.1:8080`, корінь `/var/www/dev` належить користувачу, handler `Reload nginx`, перевірка `uri` (200 + ПІБ на сторінці) | `apt`, `file`, `template`, `service`, `uri` | так |
| 5.5 | Каталоги `projects`, `bin`, `backups`; `~/.bash_aliases`; git `user.name` / `user.email` | `file`, `template`, `community.general.git_config` | ні |
| 5.6 | Скрипт `~/bin/backup-home.sh` і щоденне завдання cron (20:30), архіви старші 7 днів видаляються | `apt`, `service`, `template`, `cron` | частково |

Play виконується від імені звичайного користувача, `become: true` стоїть лише на задачах,
що змінюють систему, тому файли в `~` належать користувачу, а не root.

## Запуск

```bash
# встановлення Ansible (Ubuntu)
sudo apt update && sudo apt install -y software-properties-common git
sudo add-apt-repository --yes --update ppa:ansible/ansible
sudo apt install -y ansible

git clone https://github.com/ZaydlichDaniil/rozrobka-pz.git
cd rozrobka-pz/lab2-ansible
ansible-galaxy collection install -r requirements.yml

ansible local -m ansible.builtin.ping          # pong
ansible-playbook local.yml --syntax-check      # синтаксис
ansible-playbook local.yml --check --diff -K   # «сухий» прогін
ansible-playbook local.yml -K                  # реальний запуск
ansible-playbook local.yml -K                  # повторно: changed=0
```

Або все разом зі збором матеріалів для звіту: `./run_lab.sh` (результати — у каталозі `report/`).

Перевірка: `hostnamectl`, `timedatectl`, `locale -a`, `ls -l ~/.ssh`, `curl http://127.0.0.1:8080`,
`crontab -l`.

## Звіт

Матеріали в каталозі [`report/`](report/):

- `01_ansible_version_inventory.txt` - вивід `ansible --version`, `ansible-inventory --graph`, ping;
- `02_before.txt` / `05_after.txt` - стан системи «до» і «після» (hostnamectl, timedatectl, ufw);
- `03_first_run.txt` / `04_second_run.txt` - вивід першого і повторного запуску (PLAY RECAP, `changed=0`);
- `06_page_screenshot.png` - сторінка http://127.0.0.1:8080 з ПІБ.
