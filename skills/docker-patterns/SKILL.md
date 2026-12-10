---
name: docker-patterns
description: Clean, reproducible Docker and Docker Compose patterns for local development environments across PCs (Home and Work), including Python/Node web stacks, PostgreSQL databases, and Odoo 19 local development setups.
---

# Docker Patterns (Entornos de Desarrollo Reproducibles)

Construye entornos de desarrollo locales limpios, seguros e idénticos en cualquier computadora (Casa y Trabajo) usando Docker y Docker Compose, eliminando el problema de *"en mi máquina sí funcionaba"*.

## Cuándo Activarla
- Al iniciar un proyecto que requiere base de datos (PostgreSQL, MySQL, Redis) o múltiples servicios.
- Al montar un entorno local reproducible de **Odoo 19 + PostgreSQL**.
- Al crear o revisar un `Dockerfile`, `docker-compose.yml` o `.dockerignore`.

## Reglas Fundamentales de Entornos con Docker

1. **Un servicio por contenedor:** La aplicación en un contenedor y la base de datos en otro, conectados por red interna de Compose.
2. **Versiones fijas (nunca `:latest` a ciegas):** Usar etiquetas explícitas (`postgres:16-alpine`, `odoo:19.0`, `python:3.12-slim`, `node:22-alpine`) para que Casa y Trabajo corran exactamente la misma versión.
3. **Volúmenes con nombre para datos persistentes:** Los contenedores son efímeros; toda base de datos debe guardar sus archivos en un volumen (`pgdata:/var/lib/postgresql/data`) para no perder información al reiniciar.
4. **Bind mounts para código en desarrollo:** Montar tu carpeta de código local (`./addons:/mnt/extra-addons` o `.:/app`) para editar en Antigravity IDE y ver cambios al instante sin reconstruir la imagen entera.
5. **Cero secretos fijos en `docker-compose.yml`:** Leer credenciales desde `.env` (ignorado en Git) y dejar siempre un `.env.example` documentado.
6. **Puertos locales seguros:** Exponer puertos de bases de datos solo a `127.0.0.1` (`"127.0.0.1:5432:5432"`) para que no queden abiertos a toda la red Wi-Fi local.

---

## Plantilla A: Entorno Local Odoo 19 + PostgreSQL 16

```yaml
# docker-compose.yml
services:
  db:
    image: postgres:16-alpine
    environment:
      POSTGRES_DB: postgres
      POSTGRES_USER: ${POSTGRES_USER:-odoo}
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD:-odoo_dev_local}
    ports:
      - "127.0.0.1:5432:5432"
    volumes:
      - odoo_pgdata:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U ${POSTGRES_USER:-odoo}"]
      interval: 5s
      timeout: 3s
      retries: 5

  odoo:
    image: odoo:19.0
    depends_on:
      db:
        condition: service_healthy
    ports:
      - "8069:8069"
    environment:
      HOST: db
      USER: ${POSTGRES_USER:-odoo}
      PASSWORD: ${POSTGRES_PASSWORD:-odoo_dev_local}
    volumes:
      - odoo_webdata:/var/lib/odoo
      - ./addons:/mnt/extra-addons
      - ./config:/etc/odoo
    command: odoo --dev=xml,reload,qweb

volumes:
  odoo_pgdata:
  odoo_webdata:
```

---

## Plantilla B: Stack Web / API General (Python o Node + PostgreSQL)

```yaml
# docker-compose.yml
services:
  app:
    build:
      context: .
    ports:
      - "8000:8000"
    env_file:
      - .env
    volumes:
      - .:/app
    depends_on:
      db:
        condition: service_healthy

  db:
    image: postgres:16-alpine
    environment:
      POSTGRES_DB: ${POSTGRES_DB:-app_dev}
      POSTGRES_USER: ${POSTGRES_USER:-postgres}
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD:-postgres_dev}
    ports:
      - "127.0.0.1:5432:5432"
    volumes:
      - app_pgdata:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U ${POSTGRES_USER:-postgres}"]
      interval: 5s
      timeout: 3s
      retries: 5

volumes:
  app_pgdata:
```

---

## `.dockerignore` Estándar
```text
.git
.env
.env.*
!.env.example
__pycache__/
*.pyc
.venv/
node_modules/
dist/
.practice/
```

## Comandos Esenciales del Día a Día
- `docker compose up -d` — Levantar entorno en segundo plano.
- `docker compose logs -f` — Ver logs en vivo para depurar.
- `docker compose restart odoo` (o `app`) — Reiniciar servicio tras cambios en Python.
- `docker compose down` — Apagar contenedores conservando los datos de la base de datos.
- ⚠️ `docker compose down -v` — Borra también los volúmenes (destruye la base de datos local; usar solo para reiniciar desde cero).
