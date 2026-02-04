CLI_ARGS := $(wordlist 2,$(words $(MAKECMDGOALS)),$(MAKECMDGOALS))
$(eval $(sort $(subst :,\:,$(CLI_ARGS))):;@:)

up:
	docker-compose up -d

down:
	docker-compose down

restart:
	docker-compose restart

build:
	docker-compose build

php:
	docker-compose exec php-cli sh

composer:
	docker-compose exec php-cli composer $(CLI_ARGS)

unit-test:
	$(MAKE) composer test

start: up
stop: down
rebuild: build