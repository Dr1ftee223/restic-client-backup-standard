# Pilot по Restic + MinIO

## Мета
Перевірити стандарт на одному сервері перед поширенням на всі клієнтські хости.

## Передумови
- MinIO вже запущено і є бакет `restic-backups`
- `docker compose` встановлено на сервері
- у робочій папці `backup-project` є `docker-compose.yml` та `.env`

## Кроки

### 1. Переконайтесь, що в `.env` задані MinIO-параметри
```bash
cat .env
```
Повинно містити:
```bash
RESTIC_PASSWORD=...
RESTIC_REPOSITORY=s3:http://127.0.0.1:9000/restic-backups
AWS_ACCESS_KEY_ID=minioadmin
AWS_SECRET_ACCESS_KEY=minioadmin123
AWS_REGION=us-east-1
AWS_ENDPOINT_URL=http://127.0.0.1:9000
AWS_S3_FORCE_PATH_STYLE=true
```

### 2. Запустіть стек
```bash
cd /home/dr1ftee/obsidian/backup-project
docker compose up -d
```

### 3. Перевірте, що сервіси працюють
```bash
docker compose ps
```

### 4. Виконайте тестовий backup
Перший раз виконайте backup одного реального шляху, наприклад:
```bash
docker compose exec -T backup restic backup /etc
```
Якщо у вас на сервері інший шлях, підставте його замість `/etc`.

### 5. Перевірте снапшоти
```bash
docker compose exec -T backup restic snapshots
```

### 6. Перевірте репозиторій
```bash
docker compose exec -T backup restic check
```

### 7. Зробіть тестове відновлення
```bash
mkdir -p /tmp/restic-restore-test
docker compose exec -T backup restic restore latest --target /tmp/restic-restore-test
ls -la /tmp/restic-restore-test
```

### 8. Перевірте відновлені файли
Переконайтесь, що файл(и) з вибраного шляху були відновлені.

### 9. Якщо все працює, зафіксуйте результат
- Запишіть, які шляхи бекапили
- Чи є помилки
- Які команди працювали

## Після пилоту
- Якщо пілот пройшов, далі поширюємо той же стандарт на інші сервери.
- Якщо знайшлись специфічні шляхи або виключення, додайте їх у `backup-rollout-plan.md`.
