# Django DRF Starter

Универсальный шаблон для быстрого создания Backend-проектов на Django REST Framework.

## Технологии

- Python 3.12
- Django 5.2
- Django REST Framework
- PostgreSQL 17
- Docker Compose
- Python Decouple
- Django Filter
- Django CORS Headers

## Возможности

- Подключение PostgreSQL через Docker
- Автоматическое создание пользователя БД
- Настройки через .env
- CORS
- Пагинация, фильтрация и поиск
- Static и Media
- Логирование
- Локализация

## Структура проекта

```text
project/
├── backend/
│   ├── config/
│   ├── static/
│   ├── manage.py
│   └── requirements.txt
├── docker/
│   └── postgres/
│       └── init.sql
├── .env.example
├── .gitignore
├── local_db_compose.yaml
└── README.md
```

## Требования

- Python 3.12
- Git
- Docker и Docker Compose

## Создание проекта

1. Нажмите **Use this template → Create a new repository**.
2. Укажите название нового проекта.
3. Клонируйте созданный репозиторий.

```bash
git clone https://github.com/USERNAME/PROJECT_NAME.git
cd PROJECT_NAME
code .
```

## Установка зависимостей

```bash
cd backend
```

### Windows (CMD)

```cmd
python -m venv venv
venv\Scripts\activate
```

### Linux / macOS

```bash
python3 -m venv venv
source venv/bin/activate
```

### Установка библиотек

```bash
python -m pip install -r requirements.txt
```

## Настройка переменных окружения

Вернитесь в корневую директорию проекта:

```bash
cd ..
```

Создайте `.env` на основе `.env.example`.

### Windows (CMD)

```cmd
copy .env.example .env
```

### Linux / macOS

```bash
cp .env.example .env
```

Сгенерируйте SECRET_KEY:

```bash
python -c "from django.core.management.utils import get_random_secret_key; print(get_random_secret_key())"
```

Заполните переменные в `.env`:

```env
SECRET_KEY=your_generated_secret_key
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1

POSTGRES_DB=project_db
POSTGRES_USER=project_admin
POSTGRES_PASSWORD=your_admin_password
POSTGRES_HOST=127.0.0.1
POSTGRES_PORT=5432

DB_USER=project_app
DB_PASSWORD=your_app_password
```

> Используйте разные пароли для администратора и приложения.
> Если порт 5432 занят, укажите свободный порт, например 15432.
> Не публикуйте файл .env в GitHub.

## Запуск PostgreSQL

Выполните из корневой директории проекта.

### Запуск контейнера

```bash
docker compose -f local_db_compose.yaml up -d
```

### Проверка состояния

```bash
docker compose -f local_db_compose.yaml ps
```

Дождитесь статуса `healthy`.

### Просмотр логов

```bash
docker compose -f local_db_compose.yaml logs db
```

При первой инициализации автоматически создаются:

- База данных PostgreSQL.
- Администратор базы данных.
- Отдельный пользователь для Django.
- Необходимые права доступа.

### Остановка контейнера

```bash
docker compose -f local_db_compose.yaml stop
```

> Для дальнейшей настройки оставьте контейнер запущенным.

## Проверка подключения к PostgreSQL

Перейдите в директорию Backend:

```bash
cd backend
```

Проверьте настройки Django:

```bash
python manage.py check
```

Проверьте подключение к базе данных:

```bash
python manage.py shell -c "from django.db import connection; cursor = connection.cursor(); cursor.execute('SELECT current_database(), current_user'); print(cursor.fetchone())"
```

Ожидаемый результат при стандартных настройках:

```text
('project_db', 'project_app')
```

## Миграции и создание администратора

> Если планируется собственная модель пользователя (Custom User),
> настройте её до выполнения первых миграций.

### Создание миграций

```bash
python manage.py makemigrations
```

### Применение миграций

```bash
python manage.py migrate
```

### Создание суперпользователя

```bash
python manage.py createsuperuser
```

Укажите имя пользователя, Email и пароль.

### Проверка миграций

```bash
python manage.py showmigrations
```

## Запуск Django

### Запуск сервера разработки

```bash
python manage.py runserver
```

Для запуска на другом порту:

```bash
python manage.py runserver 8080
```

### Доступные адреса

| Сервис | URL |
|---|---|
| Backend | http://127.0.0.1:8000/ |
| Admin Panel | http://127.0.0.1:8000/admin/ |

Для входа в административную панель используйте данные суперпользователя.

### Остановка сервера

Нажмите `Ctrl + C`.