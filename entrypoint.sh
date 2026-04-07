#!/bin/sh
set -e

APP_HOST="${APP_HOST}"
APP_PORT="${APP_PORT}"
VENV_PATH="${VENV_PATH}"

if [ ! -x "$VENV_PATH/bin/uvicorn" ]; then
    uv venv "$VENV_PATH"
    uv pip install --python "$VENV_PATH/bin/python" .
    uv cache clean
fi

until "$VENV_PATH/bin/python" -c "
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
print('Database is started')
"; do
    sleep 0.25
done


"$VENV_PATH/bin/alembic" upgrade head
exec "$VENV_PATH/bin/uvicorn" app.main:app --host "$APP_HOST" --port "$APP_PORT"
