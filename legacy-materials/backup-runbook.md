# Runbook бекапу

## Мета
Цей документ містить точні команди для перевірки стеку Restic і виконання відновлення.

## Передумови
- Перейдіть у робочу папку `backup-project`:
  ```bash
  cd /home/dr1ftee/obsidian/backup-project
  ```
- У файлі `.env` має бути `RESTIC_PASSWORD`
- Має бути доступний `docker compose`
- У файлі `.env` мають бути вказані параметри S3/MinIO:
  `RESTIC_REPOSITORY`, `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_REGION`, `AWS_ENDPOINT_URL`, `AWS_S3_FORCE_PATH_STYLE`
- Файл `.env` не повинний потрапляти до репозиторію Git

## Налаштування S3-сумісного сховища
Для S3-сумісних репозиторіїв встановіть ці змінні у `.env`:
```bash
RESTIC_REPOSITORY=s3:s3.example.com/bucket-name
AWS_ACCESS_KEY_ID=your-access-key
AWS_SECRET_ACCESS_KEY=your-secret-key
AWS_REGION=your-region
AWS_ENDPOINT_URL=https://s3.example.com
AWS_S3_FORCE_PATH_STYLE=true
```

Потім запустіть стек звичайно з папки `backup-project`:
```bash
cd /home/dr1ftee/obsidian/backup-project
docker compose up -d
```

Щоб ініціалізувати репозиторій на S3:
```bash
docker compose exec -T backup restic init
```

## Чекліст перевірки

1. Перевірте синтаксис Docker Compose
```bash
cd /home/dr1ftee/obsidian
docker compose config
```

2. Запустіть сервіси
```bash
docker compose up -d
```

3. Переконайтесь, що сервіси запущені
```bash
docker compose ps
```

4. Перегляньте логи за останні події
```bash
docker compose logs --tail=50 backup prune check
```

5. Перевірте наявні снапшоти
```bash
docker compose exec -T backup restic snapshots
```

6. Перевірте цілісність репозиторію
```bash
docker compose exec -T backup restic check
```

7. Перевірте відновлення у тимчасову папку
```bash
mkdir -p /tmp/restic-restore-test
docker compose exec -T backup restic restore latest --target /tmp/restic-restore-test
ls -la /tmp/restic-restore-test
```

## Усунення конфліктів імен контейнерів
Якщо `docker compose up -d` не вдається через конфлікт імен, спочатку видаліть старі контейнери:
```bash
docker rm -f restic-backup restic-check restic-prune
```
Потім виконайте заново:
```bash
docker compose up -d
```

## Відновлення в нічний час
Використайте ту саму команду для аварійного відновлення:
```bash
docker compose exec -T backup restic -r /restic restore latest --target /tmp/restic-restore
```
Після відновлення перевірте відновлені файли у `/tmp/restic-restore`.

## Процедура аварійного відновлення
1. Переконайтесь, що сервіс бекапу запущений:
```bash
docker compose ps
```
2. Створіть тимчасову папку для відновлення:
```bash
mkdir -p /tmp/restic-restore
```
3. Відновіть останній снапшот:
```bash
docker compose exec -T backup restic restore latest --target /tmp/restic-restore
```
4. Перевірте відновлений вміст:
```bash
ls -la /tmp/restic-restore
```
5. Якщо потрібно, скопіюйте відновлені файли в потрібне місце з збереженням прав доступу:
```bash
sudo cp -a /tmp/restic-restore/<path> /target/path
```

## Усунення проблем
- Якщо `docker compose exec -T backup restic snapshots` повертає `wrong password` або `no key found`, перевірте пароль і значення `RESTIC_REPOSITORY` у `.env`.
- Якщо `restic check` повідомляє про пошкоджені дані, не виконуйте відновлення з цього репозиторію, поки не збережете копію метаданих репозиторію. Запустіть:
```bash
docker compose exec -T backup restic check --read-data-subset=10%
```
- Якщо виникає конфлікт імен контейнерів, видаліть старі контейнери і повторіть спробу:
```bash
docker rm -f restic-backup restic-check restic-prune
docker compose up -d
```
- Якщо `docker compose up -d` не може знайти `/restic`, перевірте налаштування томів у `docker-compose.yml` і правильність шляху до репозиторію.

## Примітки
- Restic забезпечує шифрування на стороні клієнта, тому сховище не бачить відкриті дані.
- Шлях до репозиторію всередині контейнерів: `/restic`.
- Якщо пізніше репозиторій буде перенесено на S3/сумісне сховище, ті ж самі команди працюватимуть після оновлення `RESTIC_REPOSITORY`.
