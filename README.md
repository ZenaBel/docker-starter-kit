# docker-starter-kit

Набір готових Docker-оточень для різних стеків. Кожен стек живе у власній гілці — обираєте потрібну і завантажуєте архів, `git clone` не потрібен.

`main` містить лише цей опис — робочого коду тут немає.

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
2. Розпакуйте вміст архіву в корінь свого проєкту (поруч із файлами застосунку — вміст офіційного архіву WordPress має лежати прямо в корені, поруч з `index.php`, `wp-admin/`, `wp-content/`, `wp-includes/`)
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
| `app` | PHP-FPM, обробляє запити; в образі є `wp` (WP-CLI) |
| `db` | MariaDB |
| `mailpit` | перехоплення пошти для дев-середовища (сповіщення про коментарі, реєстрацію тощо), UI на `:8025` |

Черги/scheduler тут немає: планові задачі WordPress (wp-cron) за замовчуванням тригеряться псевдо-cron'ом при заходах на сайт, окремий сервіс для цього не потрібен.

## WordPress

- Після першого `docker compose up -d` відкрийте `http://localhost/` — якщо `wp-config.php` ще немає, WordPress сам покаже майстер налаштування і запитає дані БД.
- Вкажіть `db` як хост бази даних і ті самі `DB_DATABASE`/`DB_USERNAME`/`DB_PASSWORD`, що й у `.env`.
- В образі `app` встановлено **WP-CLI** — зручно для налаштування без браузера:
  ```bash
  make wp cmd="config create --dbname=app --dbuser=app --dbpass=app --dbhost=db"
  make wp cmd="core install --url=http://localhost --title=Site --admin_user=admin --admin_password=admin --admin_email=admin@example.com"
  make wp cmd="plugin list"
  ```
- Заборонено виконання `.php` у `wp-content/uploads/` (типовий вектор для веб-шелів через завантаження файлів) і прямий доступ до `wp-config.php`.
- Якщо сайт високонавантажений і псевдо-cron заважає (зайве навантаження на кожен запит), у `wp-config.php` можна виставити `define('DISABLE_WP_CRON', true);` і додати `wp cron event run --due-now` в системний cron — але це вже за потреби, за замовчуванням у стеку такого сервіса немає.

## Корисні команди

Через `make` (див. повний список — `make help`):

```bash
make up              # підняти оточення
make down             # зупинити і прибрати контейнери
make logs-app         # логи сервіса app
make sh               # зайти в контейнер app
make wp cmd="plugin list"
```

Або напряму через `docker compose`:

```bash
docker compose up -d
docker compose down
docker compose logs -f app
docker compose exec app sh
docker compose exec app wp plugin list
```

## Вимоги

- Docker Engine + Docker Compose v2
- На Linux/macOS: `UID`/`GID` у `.env` мають відповідати вашому користувачу (`id -u`, `id -g`), інакше файли, створені контейнером, будуть належати не вам
