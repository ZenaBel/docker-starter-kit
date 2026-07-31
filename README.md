# docker-starter-kit

Набір готових Docker-оточень для різних стеків. Кожен стек живе у власній гілці — обираєте потрібну і завантажуєте архів, `git clone` не потрібен.

## Гілки

| Гілка | Стек |
|---|---|
| `laravel-postgresql` | Laravel + Nginx + PHP-FPM + PostgreSQL |
| `laravel-mariadb` | Laravel + Nginx + PHP-FPM + MariaDB |
| `laravel-sqlite` | Laravel + Nginx + PHP-FPM + SQLite |
| `opencart` | OpenCart + Nginx + PHP-FPM + MySQL/MariaDB |
| `wordpress` | WordPress + Nginx + PHP-FPM + MySQL/MariaDB |

## Використання

1. Перемкніться на потрібну гілку на GitHub і завантажте архів: `Code → Download ZIP` (або посилання виду `.../archive/refs/heads/<назва-гілки>.zip`)
2. Розпакуйте вміст архіву в корінь свого проєкту (поруч із файлами застосунку — вміст папки `upload/` з релізу OpenCart/ocStore має лежати прямо в корені, поруч з `index.php`, `admin/`, `system/` тощо)
3. Скопіюйте `.env.example` у `.env` і заповніть значення (`UID`/`GID`, дані БД)
4. Запустіть оточення:

```bash
docker compose up -d
# або одною командою: cp .env.example .env + build + up
make install
```

Повний список готових команд — `make help`.

## Сервіси

| Сервіс | Призначення |
|---|---|
| `nginx` | веб-сервер, віддає корінь проєкту, проксує `.php` в `app` |
| `app` | PHP-FPM, обробляє запити |
| `db` | MariaDB |
| `mailpit` | перехоплення пошти для дев-середовища (сповіщення, реєстрація тощо), UI на `:8025` |

## OpenCart / ocStore

- Після першого `docker compose up -d` відкрийте `http://localhost/` — якщо `config.php`/`admin/config.php` ще не створені, з'явиться веб-інсталятор (`install/`).
- У кроці "Database" інсталятора вкажіть `db` як хост і ті самі `DB_DATABASE`/`DB_USERNAME`/`DB_PASSWORD`, що й у `.env`.
- Після завершення інсталяції **видаліть директорію `install/`** — так рекомендує сам OpenCart/ocStore, інакше будь-хто зможе перевстановити магазин заново.
- nginx-конфіг переносить rewrite-правила з штатного `.htaccess.txt` (`_route_` для SEO URL, `sitemap.xml`/`googlebase.xml`, заборона доступу до `system/`, `storage/` і `*.tpl`/`*.twig`/`*.ini`/`*.log`) — працює однаково і з увімкненим, і з вимкненим "Use SEO URL" в адмінці.
- PHP-образ зібраний на `php:7.4-fpm-alpine` — версія під ocStore 3.0.3.7 (класична гілка OpenCart 3.x). Для новіших версій OpenCart 4.x версію PHP і Dockerfile треба буде переглянути (там інші вимоги й структура папок).

## Корисні команди

Через `make` (див. повний список — `make help`):

```bash
make up              # підняти оточення
make down             # зупинити і прибрати контейнери
make logs-app         # логи сервіса app
make sh               # зайти в контейнер app
```

Або напряму через `docker compose`:

```bash
docker compose up -d
docker compose down
docker compose logs -f app
docker compose exec app sh
```

## Вимоги

- Docker Engine + Docker Compose v2
- На Linux/macOS: `UID`/`GID` у `.env` мають відповідати вашому користувачу (`id -u`, `id -g`), інакше файли, створені контейнером, будуть належати не вам
