# Конспект для повторення: Restic

## Що таке Restic
- Restic — це інструмент для резервного копіювання файлів на Linux.
- Він підтримує:
  - шифрування,
  - дедуплікацію,
  - snapshots,
  - відновлення даних.

## Основні поняття
- Репозиторій — місце, де зберігаються резервні копії.
- Snapshot — знімок стану даних на певний момент часу.
- Backup — резервна копія файлів.
- Restore — відновлення даних з резервної копії.
- Password — пароль для доступу до репозиторію; без нього дані не відновити.

## Основні команди

### 1. Встановлення
```bash
sudo apt-get update
sudo apt-get install restic
```

### 2. Ініціалізація репозиторію
```bash
mkdir -p ~/restic-repo
restic -r ~/restic-repo init
```

### 3. Створення backup
```bash
restic -r ~/restic-repo backup /home
```

Або кілька директорій:
```bash
restic -r ~/restic-repo backup /etc /var/www /home
```

### 4. Перегляд snapshot
```bash
restic -r ~/restic-repo snapshots
```

### 5. Перегляд вмісту останнього snapshot
```bash
restic -r ~/restic-repo ls latest
```

### 6. Відновлення
```bash
restic -r ~/restic-repo restore latest --target /tmp/restore
```

### 7. Видалення старих snapshot
```bash
restic -r ~/restic-repo forget --keep-daily 7 --keep-weekly 4 --keep-monthly 12 --prune
```

### 8. Перевірка репозиторію
```bash
restic -r ~/restic-repo check
```

## Поради
- Для реального використання краще зберігати репозиторій не локально, а на окремому сервері або в S3.
- Для backup системи часто потрібно запускати Restic з правами root через sudo.
- Не втрачайте пароль від репозиторію.

## Що ми сьогодні зробили покроково
1. Встановили Restic.
2. Створили репозиторій резервних копій за шляхом `/backup/restic-repo`.
3. Ініціалізували репозиторій командою:
```bash
sudo restic -r /backup/restic-repo init
```
4. Зробили перший backup системних даних:
```bash
sudo restic -r /backup/restic-repo backup /etc /var /home
```
5. Перевірили список snapshot-ів:
```bash
sudo restic -r /backup/restic-repo snapshots
```
6. Налаштували політику збереження snapshot-ів:
```bash
sudo restic -r /backup/restic-repo forget --keep-daily 7 --keep-weekly 4 --keep-monthly 12 --prune
```
7. Додали автоматичний запуск через cron на кожен день о 02:00.
8. Перевірили, що cron-запис збережено:
```bash
crontab -l
```

## Де знаходиться репозиторій
- Репозиторій Restic лежить за шляхом:
```bash
/backup/restic-repo
```
- Саме там зберігаються snapshot-и, індекси та дані для відновлення.

## Коротка схема роботи
1. `init` — створюємо репозиторій.
2. `backup` — робимо резервну копію.
3. `snapshots` — дивимося доступні знімки.
4. `restore` — відновлюємо дані.

## Найважливіші команди в одному місці
```bash
restic -r ~/restic-repo init
restic -r ~/restic-repo backup /home
restic -r ~/restic-repo snapshots
restic -r ~/restic-repo ls latest
restic -r ~/restic-repo restore latest --target /tmp/restore
restic -r ~/restic-repo forget --keep-daily 7 --keep-weekly 4 --keep-monthly 12 --prune
restic -r ~/restic-repo check
```
