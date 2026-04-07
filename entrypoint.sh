#!/bin/sh
set -e

echo "Waiting for database"

until uv run python -c "
import os
import pymysql

conn = pymysql.connect(
    host=os.environ['DB_HOST'],
    port=int(os.environ['DB_PORT']),
    user=os.environ['DB_USER'],
    password=os.environ['DB_PASSWORD'],
    database=os.environ['DB_NAME'],
)
conn.close()
print('Database is ready')
"; do
    echo "Database is unavailable, retrying"
    sleep 1
done

echo "Starting migrations"
uv run alembic upgrade head

echo "Starting app"
exec uv run uvicorn app.main:app --host 0.0.0.0 --port 8000