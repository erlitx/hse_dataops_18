include .env
export

DB_URL=postgresql://$(POSTGRES_USER):$(POSTGRES_PASSWORD)@$(POSTGRES_HOST):$(POSTGRES_PORT)/$(POSTGRES_DB)

dev.install:
	python3 -m venv .venv
	. .venv/bin/activate && pip install --upgrade pip
	. .venv/bin/activate && pip install -r requirements.txt

db.migration.new:
	. .venv/bin/activate && yoyo new migrations -m "$(name)"

db.migrate:
	. .venv/bin/activate && yoyo apply --database $(DB_URL) migrations

db.rollback:
	. .venv/bin/activate && yoyo rollback --database $(DB_URL) migrations
