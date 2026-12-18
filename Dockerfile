FROM python:3.12-slim
WORKDIR /app
ADD requirements.txt /app/requirements.txt
RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*
COPY app /app/app
USER non-root
CMD ["python", "-c", "import app.loader; print('ready')"]
