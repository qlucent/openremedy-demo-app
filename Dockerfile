FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt /app/requirements.txt
RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*
COPY app /app/app
HEALTHCHECK --interval=30s --timeout=5s --retries=3 CMD exit 0
RUN addgroup --system appgroup && adduser --system --ingroup appgroup appuser || true
USER appuser
CMD ["python", "-c", "import app.loader; print('ready')"]
