# api_yatube

API для учебного проекта Yatube на `Django REST Framework`.

## Запуск в контейнерах

Проект можно поднять в трех контейнерах:
- `web` - Django + gunicorn
- `db` - PostgreSQL
- `nginx` - внешний HTTP-сервис

### 1. Подготовка

Скопируйте шаблон окружения:

```bash
cp .env.example .env
```

При необходимости измените значения в `.env`.

### 2. Сборка и запуск

```bash
docker compose up --build -d
```

### 3. Доступ к сервису

- API: `http://localhost:8000/api/`
- Админка: `http://localhost:8000/admin/`

### 4. Создание суперпользователя

```bash
docker compose exec web sh
cd /app/yatube_api
python manage.py createsuperuser
```

### 5. Остановка

```bash
docker compose down
```
