# MinIO як S3-сумісне сховище для Restic

## Мета
Підняти власний S3-сумісний сервер, на якому зберігатиметься Restic-репозиторій.

## Вибір
Рекомендовано використовувати MinIO як self-hosted S3-сумісний бекенд, якщо потрібно своє сховище без сторонніх сервісів.

## Кроки

### 1. Встановити MinIO
На сервері, де має бути сховище, встановіть MinIO. Наприклад для Linux:
```bash
wget https://dl.min.io/server/minio/release/linux-amd64/minio
chmod +x minio
sudo mv minio /usr/local/bin/
```

### 2. Створити користувача і каталог для даних
```bash
sudo mkdir -p /opt/minio/data
sudo chown -R $(id -u):$(id -g) /opt/minio/data
```

### 3. Запустити MinIO
```bash
MINIO_ROOT_USER=minioadmin MINIO_ROOT_PASSWORD=minioadmin123 minio server /opt/minio/data --console-address ":9001"
```

> Змінити `MINIO_ROOT_USER` та `MINIO_ROOT_PASSWORD` на сильні значення.

### 4. Підключитися до консолі
Відкрийте у браузері `http://<minio-host>:9001` і увійдіть.

### 5. Створити бакет
У MinIO Console створіть бакет, наприклад `restic-backups`.

### 6. Додати в `.env`
На клієнтських серверах або в `docker-compose.yml` задайте:
```bash
RESTIC_REPOSITORY=s3:http://<minio-host>:9000/restic-backups
AWS_ACCESS_KEY_ID=minioadmin
AWS_SECRET_ACCESS_KEY=minioadmin123
AWS_REGION=us-east-1
AWS_ENDPOINT_URL=http://<minio-host>:9000
AWS_S3_FORCE_PATH_STYLE=true
```

### 7. Ініціалізувати репозиторій
```bash
docker compose exec -T backup restic -r /restic init
```

### 8. Перевірити backup
```bash
docker compose exec -T backup restic -r /restic backup /mnt/volumes
```

### 9. Перевірити snapshots та restore
```bash
docker compose exec -T backup restic -r /restic snapshots
docker compose exec -T backup restic -r /restic check
mkdir -p /tmp/restic-restore-test
docker compose exec -T backup restic -r /restic restore latest --target /tmp/restic-restore-test
```

## Поради
- Використовуйте окремий бакет для кожного клієнта або префікси, щоб забезпечити ізоляцію.
- Збільшіть `MINIO_ROOT_PASSWORD` та ключі до складних значень.
- Не зберігайте доступи у публічних репозиторіях.
