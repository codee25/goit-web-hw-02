# syntax=docker/dockerfile:1
FROM python:3.14-slim

# Встановити poetry
RUN pip install poetry

# Встановити робочу директорію
WORKDIR /app

# Скопіювати pyproject.toml та lock-файл (якщо є)
COPY pyproject.toml ./

# Встановити залежності через poetry
RUN poetry config virtualenvs.create false \
    && poetry install --no-root --no-interaction --no-ansi

# Скопіювати код застосунку
COPY web2.py ./

# Вказати команду запуску (CLI)
ENTRYPOINT ["python", "web2.py"]
