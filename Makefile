.DEFAULT_GOAL := help

up: ## Підняти оточення
	docker compose up -d

up-full: ## Підняти оточення разом з queue/scheduler
	docker compose --profile queue --profile cron up -d

down: ## Зупинити і прибрати контейнери
	docker compose down

down-v: ## Зупинити і прибрати контейнери разом з volumes (видалить дані Redis/Mailpit!)
	docker compose down -v

restart: down up ## Перезапустити оточення

build: ## Пересібрати образи
	docker compose build --no-cache

ps: ## Статус контейнерів
	docker compose ps

logs: ## Логи всіх сервісів
	docker compose logs -f

logs-app: ## Логи сервіса app
	docker compose logs -f app

sh: ## Зайти в контейнер app
	docker compose exec app sh

artisan: ## Виконати artisan-команду: make artisan cmd="migrate"
	docker compose exec app php artisan $(cmd)

composer: ## Виконати composer-команду: make composer cmd="install"
	docker compose exec app composer $(cmd)

migrate: ## Прогнати міграції
	docker compose exec app php artisan migrate

fresh: ## Перестворити БД з нуля і засіяти (видалить усі дані!)
	docker compose exec app php artisan migrate:fresh --seed

install: ## Перший запуск: .env, sqlite-файл, build, up, composer install, key, migrate
	cp -n .env.example .env
	@missing=$$(grep -E '^(UID|GID)=$$' .env | cut -d= -f1); \
	if [ -n "$$missing" ]; then \
		echo "Заповніть у .env перед запуском (див. README): $$missing"; \
		exit 1; \
	fi
	mkdir -p database
	touch database/database.sqlite
	docker compose build
	docker compose up -d
	docker compose exec app composer install
	docker compose exec app php artisan key:generate
	docker compose exec app php artisan migrate

help: ## Показати список команд
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'

.PHONY: up up-full down down-v restart build ps logs logs-app sh artisan composer migrate fresh install help
