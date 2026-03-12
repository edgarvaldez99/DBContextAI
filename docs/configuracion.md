# Configuracion

## Requisitos previos

- Docker y Docker Compose (para modo Docker)
- Python 3.12+ y [uv](https://docs.astral.sh/uv/) (para modo local)
- Cuenta en un proveedor AI compatible con OpenAI (Groq, Cloudflare, OpenAI, etc.)

## Variables de entorno

Copiar `.env.example` a `.env` y llenar los valores:

```bash
cp .env.example .env
```

| Variable         | Requerida | Descripción                                  | Ejemplo                              |
|------------------|-----------|----------------------------------------------|--------------------------------------|
| `OPENAI_API_KEY` | Sí        | API Key del proveedor AI                     | `gsk_xxx...` / `sk-xxx...`          |
| `OPENAI_API_BASE`| Sí        | URL base de la API compatible con OpenAI     | `https://api.groq.com/openai/v1`    |
| `OPENAI_MODEL`   | No        | Modelo LLM a usar                            | `llama-3.3-70b-versatile`           |
| `CHROMA_PATH`    | No        | Ruta para datos de ChromaDB                  | `./chroma_data` (local) o `/app/chroma_data` (Docker) |

### Proveedores soportados

Cualquier API compatible con OpenAI funciona. Ejemplos:

| Proveedor   | `OPENAI_API_BASE`                                                    | Modelo ejemplo                         |
|-------------|----------------------------------------------------------------------|----------------------------------------|
| **Groq**    | `https://api.groq.com/openai/v1`                                    | `llama-3.3-70b-versatile`              |
| **Cloudflare** | `https://api.cloudflare.com/client/v4/accounts/{ID}/ai/v1`       | `@cf/meta/llama-3.1-70b-instruct`     |
| **OpenAI**  | `https://api.openai.com/v1`                                         | `gpt-4o`                               |
| **Ollama**  | `http://localhost:11434/v1`                                          | `llama3`                               |

### Variables de conexión a BD (automáticas en Docker)

Estas variables se configuran en `docker-compose.yml` y no necesitan modificación en modo Docker:

| Variable      | Valor por defecto (Docker / Local) | Descripción         |
|---------------|-------------------------------------|---------------------|
| `DB_HOST`     | `postgres` / `localhost`            | Host de la BD       |
| `DB_NAME`     | `ecommerce`                         | Nombre de la BD     |
| `DB_USER`     | `postgres`                          | Usuario             |
| `DB_PASSWORD` | `postgres`                          | Contraseña          |
| `DB_PORT`     | `5432`                              | Puerto              |

## Puertos

| Puerto | Servicio   | Descripción              |
|--------|------------|--------------------------|
| 5432   | PostgreSQL | Base de datos            |
| 8000   | app        | Chat AI (interfaz web)   |
| 8081   | pgweb      | Explorador web de la BD  |

## Levantar el proyecto

### Modo Docker (todo incluido)

```bash
docker compose up --build
```

### Modo local (desarrollo)

Levantar solo PostgreSQL con Docker:

```bash
docker compose up postgres
```

Instalar dependencias y correr la app:

```bash
uv sync
uv run python app/main.py
```

> En modo local, `DB_HOST` usa `localhost` por defecto y `CHROMA_PATH` usa `./chroma_data`.

### Comandos útiles

Para ejecutar en segundo plano:

```bash
docker compose up --build -d
```

Para detener:

```bash
docker compose down
```

Para detener y eliminar los volúmenes (resetear BD y embeddings):

```bash
docker compose down -v
```
