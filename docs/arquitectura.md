# Arquitectura

## Visión general

DBContextAI es una aplicación que permite hacer preguntas en lenguaje natural (español) sobre una base de datos PostgreSQL. Traduce las preguntas a SQL automáticamente usando IA y presenta los resultados con tablas y gráficos.

## Diagrama de flujo

```
Usuario (navegador)
    │
    ▼
┌──────────────────────────┐
│  app (:8000)             │
│  Flask + Vanna.ai        │
│                          │
│  1. Recibe pregunta      │
│  2. Busca contexto en    │
│     ChromaDB (embeddings)│
│  3. Envía prompt al LLM  │
│     (Cloudflare Workers) │
│  4. Recibe SQL generado  │
│  5. Ejecuta SQL en PG    │
│  6. Formatea resultado   │
│     (tabla + gráfico)    │
└──────────┬───────────────┘
           │
     ┌─────┴─────┐
     ▼           ▼
┌─────────┐  ┌──────────────────────┐
│ postgres│  │ Cloudflare Workers AI│
│ (:5432) │  │ (API externa)        │
└─────────┘  └──────────────────────┘
     │
     ▼
┌─────────┐
│  pgweb  │
│ (:8081) │
└─────────┘
```

## Servicios (Docker Compose)

| Servicio   | Imagen / Build       | Puerto | Descripción                          |
|------------|----------------------|--------|--------------------------------------|
| `postgres` | `postgres:16`        | 5432   | Base de datos con schema e-commerce  |
| `pgweb`    | `sosedoff/pgweb`     | 8081   | Explorador web de la BD              |
| `app`      | Build desde `./app`  | 8000   | Vanna.ai + Flask (chat UI)           |

## Volúmenes persistentes

- **pgdata** — Datos de PostgreSQL, persisten entre reinicios.
- **chroma_data** — Embeddings de ChromaDB (entrenamiento de Vanna), persisten entre reinicios para no re-entrenar cada vez.

## Dependencias entre servicios

```
app ──depends_on──▶ postgres (service_healthy)
pgweb ──depends_on──▶ postgres (service_healthy)
```

El healthcheck de PostgreSQL usa `pg_isready` cada 5 segundos con un máximo de 5 reintentos.

## Stack tecnológico

| Componente         | Tecnología                    | Propósito                                |
|--------------------|-------------------------------|------------------------------------------|
| Base de datos      | PostgreSQL 16                 | Almacena datos de e-commerce             |
| LLM                | Cloudflare Workers AI (Llama 3.1 70B) | Genera SQL a partir de lenguaje natural |
| Vector store       | ChromaDB                      | Almacena embeddings para búsqueda semántica |
| Framework text2sql | Vanna.ai 2.0.2               | Orquesta el pipeline pregunta → SQL → resultado |
| Servidor web       | Flask (integrado en Vanna)    | Sirve la interfaz de chat                |
| Cliente API        | OpenAI SDK (compatible)       | Comunicación con Cloudflare Workers AI   |
| Gestor de paquetes | uv                            | Gestión de dependencias (reemplaza pip)  |
| Linter/Formatter   | Ruff                          | Calidad de código, alineado con VS Code  |
