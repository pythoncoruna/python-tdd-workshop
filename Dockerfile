FROM ghcr.io/astral-sh/uv:alpine3.22
LABEL authors="pythoncoruna"

WORKDIR /app

COPY pyproject.toml uv.lock ./

ENV PATH="/app/.venv/bin:$PATH"
RUN target=/root/.cache/uv uv sync --frozen

COPY . ./

EXPOSE 8000

WORKDIR /app/src

#ENTRYPOINT ["python", "manage.py", "runserver", "0.0.0.0:8000"]
ENTRYPOINT ["tail", "-f", "/dev/null"]