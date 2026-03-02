# DataOps Homework — yoyo-migrations

## Setup

make dev.install

## Start DB

docker compose up -d db

## Create migration

make db.migration.new name="users: create table"

## Apply migrations

make db.migrate

## Rollback

make db.rollback

## Connect to DB

psql -h localhost -U ml_user -d ml_database
