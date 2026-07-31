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
2. Розпакуйте вміст архіву в корінь свого проєкту (поруч із файлами застосунку)
3. Скопіюйте `.env.example` у `.env` і заповніть значення (`UID`/`GID`, пароль Redis тощо)
4. Запустіть оточення:

```bash
docker compose up -d
# або одною командою: cp .env.example .env + database.sqlite + build + up + composer install + key:generate + migrate
make install
```

Повний список готових команд — `make help`.

## Сервіси

| Сервіс | Призначення | Профіль |
|---|---|---|
| `nginx` | веб-сервер, віддає `public/`, проксує `.php` в `app` | — |
| `app` | PHP-FPM, обробляє запити | — |
| `redis` | кеш, черги, сесії | — |
| `mailpit` | перехоплення пошти для дев-середовища, UI на `:8025` | — |
| `queue` | `php artisan queue:work` | `queue` |
| `scheduler` | supervisor + cron, щохвилини викликає `artisan schedule:run` | `cron` |

Окремого сервіса БД немає: SQLite — це файл (`database/database.sqlite`), який лежить прямо в томі застосунку й не потребує окремого контейнера.

`queue` і `scheduler` вимкнені за замовчуванням, щоб не тримати зайві контейнери, якщо в проєкті немає черг/scheduled-тасок. Вмикаються профілем:

```bash
docker compose --profile queue --profile cron up -d
```

## SQLite

- У `.env` за замовчуванням: `DB_CONNECTION=sqlite`, `DB_DATABASE=/var/www/database/database.sqlite` (абсолютний шлях, бо його читає і `app`, і `queue`, і `scheduler`).
- Перед першим запуском файл бази має існувати, інакше `migrate` впаде з помилкою `unable to open database file`:
  ```bash
  mkdir -p database && touch database/database.sqlite
  ```
  (`make install` робить це автоматично.)
- Права на файл визначаються `UID`/`GID` у `.env` — вони мають збігатися з вашим користувачем на хості (`id -u`, `id -g`), інакше контейнер не зможе писати в базу.

## Корисні команди

Через `make` (див. повний список — `make help`):

```bash
make up              # підняти оточення
make down             # зупинити і прибрати контейнери
make logs-app         # логи сервіса app
make sh               # зайти в контейнер app
make artisan cmd="migrate"
make composer cmd="install"
```

Або напряму через `docker compose`:

```bash
docker compose up -d
docker compose down
docker compose logs -f app
docker compose exec app sh
docker compose exec app php artisan migrate
docker compose exec app composer install
```

## Вимоги

- Docker Engine + Docker Compose v2
- На Linux/macOS: `UID`/`GID` у `.env` мають відповідати вашому користувачу (`id -u`, `id -g`), інакше файли, створені контейнером, будуть належати не вам
