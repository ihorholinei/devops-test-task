FROM python:3.12-alpine

RUN pip install --no-cache-dir flask && \
    apk add --no-cache curl

ENV ENV_NAME=local
ENV PYTHONUNBUFFERED=1

WORKDIR /app
COPY run.py /app/run.py

HEALTHCHECK --interval=10s --timeout=2s --retries=5 CMD curl -fsS http://localhost:8080/healthz || exit 1

EXPOSE 8080
CMD ["python", "/app/run.py"]