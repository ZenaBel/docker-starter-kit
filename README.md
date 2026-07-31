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
3. Скопіюйте `.env.example` у `.env` і виставте свої значення
4. Запустіть оточення:

```bash
docker compose up -d
```
