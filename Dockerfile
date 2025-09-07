FROM ghcr.io/astral-sh/uv:alpine3.22
LABEL authors="pythoncoruna"

WORKDIR /app

# Copia e instala dependencias
COPY pyproject.toml uv.lock .env ./
RUN target=/root/.cache/uv uv sync --frozen

ENV PATH="/app/.venv/bin:$PATH"

# Normalmente, en un contenedor para despliegue copiariamos
# el codigo fuente completo pero nosotros tenemos un bind mount
# en docker-compose.yml con el src/ montado y con el código fuente
# COPY src/ ./

# Declara la intención de usar el puerto 8000 dentro del contenedor
EXPOSE 8000

WORKDIR /app/src

# Comando infinito que mantiene el contenedor levantado
ENTRYPOINT ["tail", "-f", "/dev/null"]

# Comando para levantar el servidor Django
#ENTRYPOINT ["python", "manage.py", "runserver", "0.0.0.0:8000"]
