uv run alembic upgrade head

curl -X POST -H "Content-Type: application/json" -d '{"title":"first db task"}' http://127.0.0.1:8000/tasks

curl http://127.0.0.1:8000/tasks
