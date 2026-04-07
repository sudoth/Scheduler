FROM python:3.12-alpine

WORKDIR /app

COPY pyproject.toml uv.lock* ./

RUN pip install --no-cache-dir uv

COPY . .

RUN addgroup -S appgroup && adduser -S appuser -G appgroup && \
    mkdir -p /app/venv && \
    chmod +x /app/entrypoint.sh && \
    chown -R appuser:appgroup /app

USER appuser

CMD ["/app/entrypoint.sh"]
