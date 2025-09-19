FROM ghcr.io/astral-sh/uv:alpine3.22

LABEL authors="pythoncoruna"

# Variables de usuario y directorio
ENV USERNAME=appuser \
    USER_UID=1000 \
    USER_GID=1000 \
    HOME_DIR=/home/appuser

# Crea grupo y usuario con UID/GID 1000
RUN addgroup -g ${USER_GID} ${USERNAME} && \
    adduser -D -u ${USER_UID} -G ${USERNAME} -h ${HOME_DIR} ${USERNAME}

# Crea el directorio de trabajo y asegúrate de que pertenece al usuario
WORKDIR ${HOME_DIR}/app
RUN chown -R ${USERNAME}:${USERNAME} ${HOME_DIR}

# Cambia a ese usuario
USER ${USERNAME}

# Copia archivos con permisos correctos
COPY --chown=${USERNAME}:${USERNAME} pyproject.toml uv.lock .env ./

# Crea el entorno virtual local y sincroniza dependencias
RUN uv venv .venv && \
    uv pip install --upgrade pip && \
    uv sync --frozen

# Añade el venv al PATH
ENV PATH="${HOME_DIR}/app/.venv/bin:$PATH"

# Define el directorio del código (aunque uses bind mount)
WORKDIR ${HOME_DIR}/app/src

# Puerto para desarrollo Django
EXPOSE 8000

# Comando infinito que mantiene el contenedor levantado
#ENTRYPOINT ["tail", "-f", "/dev/null"]

# Opcional: comando de desarrollo
ENTRYPOINT ["python", "manage.py", "runserver", "0.0.0.0:8000"]

