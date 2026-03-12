# DBContextAI - ChatGPT sobre tu Base de Datos

Hazle preguntas en español a tu base de datos y obtén respuestas con tablas y gráficos. Usa IA para traducir lenguaje natural a SQL automáticamente.

## Stack

- **PostgreSQL 16** — Base de datos con datos de e-commerce
- **pgweb** — Explorador web de la BD (puerto 8081)
- **Vanna.ai** — Pipeline text-to-SQL con chat UI incluido
- **Cloudflare Workers AI** — LLM gratuito (Llama 3.1)
- **ChromaDB** — Vector store para memoria de queries

## Quick Start

### 1. Configurar Cloudflare (gratis)

1. Crea cuenta en [Cloudflare](https://dash.cloudflare.com)
2. Ve a **AI > Workers AI**
3. Copia tu **Account ID** (está en la sidebar derecha)
4. Crea un **API Token** con permisos de Workers AI

### 2. Configurar variables de entorno

```bash
cp .env.example .env
# Edita .env con tu Account ID y API Token
```

### 3. Levantar todo

```bash
docker compose up --build
```

### 4. Usar

| Servicio | URL | Descripción |
|----------|-----|-------------|
| Chat AI | [localhost:8000](http://localhost:8000) | Pregúntale a la IA sobre tus datos |
| pgweb | [localhost:8081](http://localhost:8081) | Explora la BD directamente |

### Preguntas de ejemplo

- "¿Cuántos clientes hay?"
- "¿Cuál es el producto más vendido?"
- "¿Cuáles son los 5 clientes con más pedidos?"
- "¿Cuánto se vendió por categoría?"
- "¿Qué ciudades tienen más clientes?"
- "Muéstrame las ventas de los últimos 3 meses"

## Arquitectura

```
docker-compose.yml
  ├── postgres:16        (:5432) — BD con datos de e-commerce
  ├── pgweb              (:8081) — Explorador web de la BD
  └── app                (:8000) — Vanna.ai + Chat UI
                                   (conecta a Cloudflare Workers AI)
```

**Flujo:** Usuario pregunta → Vanna genera SQL → ejecuta contra PostgreSQL → muestra resultado con tabla/gráfico.

## Base de Datos

3 tablas de e-commerce con datos en español:

- **customers** (50 registros) — Clientes de ciudades mexicanas
- **products** (20 registros) — Electrónica, accesorios, mobiliario
- **orders** (~200 registros) — Pedidos del último año
