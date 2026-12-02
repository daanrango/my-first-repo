# Etapa 1: instalación aislada de dependencias
FROM python:3.13-slim AS builder

WORKDIR /app

COPY requirements.txt ./
RUN python -m venv /opt/venv \
    && /opt/venv/bin/pip install --no-cache-dir -r requirements.txt

# Etapa 2: ejecución
FROM python:3.13-slim AS production

WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

COPY --from=builder /opt/venv /opt/venv
COPY requirements.txt ./
RUN useradd --create-home appuser

COPY --chown=appuser:appuser src ./src

ENV PATH="/opt/venv/bin:$PATH"

USER appuser

EXPOSE 3000

CMD ["python", "src/index.py"]
