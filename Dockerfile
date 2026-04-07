FROM python:3.12-alpine

WORKDIR /app

COPY pyproject.toml uv.lock* ./

RUN pip install --no-cache-dir uv && \
    uv pip install --system .

COPY . .

RUN addgroup -S appgroup && adduser -S appuser -G appgroup && \
    mkdir -p /app/static && \
    chmod +x /app/entrypoint.sh && \
    chown -R appuser:appgroup /app

USER appuser

CMD ["/app/entrypoint.sh"]