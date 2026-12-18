FROM python:3.12-slim
WORKDIR /app
ADD requirements.txt /app/requirements.txt
RUN apt-get update && apt-get install --no-install-recommends -y curl && rm -rf /var/lib/apt/lists/*
COPY app /app/app
RUN addgroup --system appgroup && adduser --system --ingroup appgroup appuser || true
USER appuser
CMD ["python", "-c", "import app.loader; print('ready')"]
