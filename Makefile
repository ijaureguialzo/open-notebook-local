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

modelos:
	@docker compose exec speaches uv tool run speaches-cli model download speaches-ai/Kokoro-82M-v1.0-ONNX
	@docker compose exec speaches uv tool run speaches-cli model download speaches-ai/piper-es_ES-sharvard-medium
	@docker compose exec speaches uv tool run speaches-cli model download speaches-ai/piper-es_ES-davefx-medium
	@docker compose exec speaches uv tool run speaches-cli model download speaches-ai/piper-es_ES-mls_10246-low
	@docker compose exec speaches uv tool run speaches-cli model download speaches-ai/piper-es_ES-carlfm-x_low
	@docker compose exec speaches uv tool run speaches-cli model download Systran/faster-whisper-small
