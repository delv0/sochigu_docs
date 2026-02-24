# Документы СочиГУ — Генератор официальных документов

Веб-приложение для формирования писем, приказов и других документов университета.  
Поддерживает импорт реестров адресатов (ODS/XLSX/CSV) и массовую генерацию.

## Быстрый старт с Docker

```bash
# Клонировать/скопировать папку на сервер, затем:
docker compose up -d --build
```

Приложение будет доступно на `http://<IP-сервера>:8080`

Изменить порт → в `docker-compose.yml` поменяй `8080:80` на нужный.

---

## Варианты развёртывания

### 1. Docker (рекомендуется)

Уже настроен. Просто:

```bash
docker compose up -d --build
```

Обновление:
```bash
docker compose down
docker compose up -d --build
```

### 2. Без Docker — чистый Nginx

Скопируй содержимое папки `dist/` на сервер:

```bash
scp -r dist/* user@server:/var/www/sochigu-docs/
```

Конфиг Nginx (`/etc/nginx/sites-enabled/sochigu-docs`):

```nginx
server {
    listen 80;
    server_name docs.sutr.ru;  # или IP

    root /var/www/sochigu-docs;
    index index.html;

    location / {
        try_files $uri $uri/ /index.html;
    }

    location ~* \.(js|css|png|ico|svg|woff2?)$ {
        expires 30d;
        add_header Cache-Control "public, immutable";
    }

    gzip on;
    gzip_types text/plain text/css application/json application/javascript;
}
```

```bash
sudo nginx -t && sudo systemctl reload nginx
```

### 3. Подключение к существующему серверу (подпапка)

Если уже есть сервер и нужно повесить на `/docs/`:

```nginx
location /docs/ {
    alias /var/www/sochigu-docs/;
    try_files $uri $uri/ /docs/index.html;
}
```

В этом случае нужно пересобрать с `base`:

```bash
# В vite.config.js добавить:
# base: '/docs/'
npm run build
```

---

## Пересборка (если нужно внести изменения)

```bash
# Установить зависимости (один раз)
npm install

# Режим разработки с hot-reload
npm run dev

# Продакшен-сборка
npm run build
# Результат → папка dist/
```

---

## Что умеет

- Типы документов: письмо, приказ, положение, распоряжение, служебная записка
- Шапка университета с логотипом, реквизитами, кодами — по утверждённому шаблону
- Импорт реестра адресатов из ODS/XLSX/CSV
- Поиск и фильтрация по реестру
- Чекбоксы для выбора адресатов
- **Массовая генерация**: DOC-файлы в ZIP-архиве (каждый адресат — отдельный файл)
- **Массовая печать в PDF**: все письма в одном окне
- Экспорт одиночного документа в DOC / PDF
- Сохранение шаблонов в текущей сессии
- Превью документа в реальном времени

## Структура проекта

```
sochigu-docs/
├── dist/              ← собранное приложение (это кладём на сервер)
│   ├── index.html
│   └── assets/
├── src/
│   ├── main.jsx       ← точка входа
│   └── App.jsx        ← основной компонент
├── Dockerfile
├── docker-compose.yml
├── nginx.conf
├── vite.config.js
└── package.json
```
