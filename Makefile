#!make

help: _header
	${info }
	@echo Opciones:
	@echo ----------------------
	@echo start / stop / restart
	@echo clean
	@echo ----------------------

_urls: _header
	${info }
	@echo ------------------------------------
	@echo [OpenNotebook] http://localhost:8502
	@echo ------------------------------------

_header:
	@echo ------------
	@echo OpenNotebook
	@echo ------------

_start-command:
	@docker-compose up -d --remove-orphans

start: _start-command _urls

stop:
	@docker-compose down

restart: stop start

clean:
	@docker-compose down -v --remove-orphans
