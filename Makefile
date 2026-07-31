.DEFAULT_GOAL := help

up: ## Підняти оточення
	docker compose up -d

down: ## Зупинити і прибрати контейнери
	docker compose down

down-v: ## Зупинити і прибрати контейнери разом з volumes (видалить дані БД!)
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

wp: ## Виконати wp-cli команду: make wp cmd="plugin list"
	docker compose exec app wp $(cmd)

install: ## Перший запуск: .env, build, up (далі — налаштування wp-config.php)
	cp -n .env.example .env
	@missing=$$(grep -E '^(UID|GID|DB_DATABASE|DB_USERNAME|DB_PASSWORD)=$$' .env | cut -d= -f1); \
	if [ -n "$$missing" ]; then \
		echo "Заповніть у .env перед запуском (див. README): $$missing"; \
		exit 1; \
	fi
	docker compose build
	docker compose up -d

help: ## Показати список команд
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'

.PHONY: up down down-v restart build ps logs logs-app sh wp install help
