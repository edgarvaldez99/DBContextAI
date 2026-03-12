# Desarrollo

## Estructura del proyecto

```
DBContextAI/
├── .vscode/
│   └── settings.json        # Config IDE: Ruff, Pylance, Pylint
├── app/
│   ├── Dockerfile            # Imagen Python 3.11 + uv
│   ├── main.py               # Punto de entrada: config + servidor Flask
│   ├── train.py              # Entrenamiento de Vanna con DDL/docs/ejemplos
│   └── static/               # Archivos estáticos (vacío por ahora)
├── db/
│   └── init.sql              # Schema + datos seed de e-commerce
├── docs/                     # Documentación del proyecto
├── .env.example              # Template de variables de entorno
├── .gitignore
├── .pylintrc                 # Config de Pylint (desactiva import-error)
├── docker-compose.yml
├── Makefile                  # Comandos de lint (make check, make fix, etc.)
├── pyproject.toml            # Dependencias, config de Ruff y Mypy
├── uv.lock                   # Lockfile para builds reproducibles
└── README.md
```

## Gestor de dependencias: uv

El proyecto usa [uv](https://docs.astral.sh/uv/) en lugar de pip. Las dependencias se declaran en `pyproject.toml` en la raíz del proyecto (formato PEP 621).

### Agregar una dependencia

```bash
uv add nombre-paquete
```

Esto actualiza `pyproject.toml` y `uv.lock` automáticamente.

### Agregar una dependencia de desarrollo

```bash
uv add --group dev nombre-paquete
```

### Regenerar el lockfile

```bash
uv lock
```

### Instalar dependencias localmente

```bash
uv sync
```

Esto crea un `.venv/` en la raíz del proyecto con todas las dependencias. VS Code lo detecta automáticamente.

## Calidad de código

El proyecto usa tres herramientas de lint/tipado, todas configuradas en `pyproject.toml`:

| Herramienta | Propósito                     | Dev dependency |
|-------------|-------------------------------|----------------|
| Ruff        | Linter + formatter            | Sí             |
| Mypy        | Chequeo de tipos estático     | Sí             |
| Pylint      | Linter (extensión del IDE)    | No (solo IDE)  |

### Makefile

Todos los checks se ejecutan con `make`:

| Comando        | Qué hace                              |
|----------------|---------------------------------------|
| `make check`   | Ejecuta todos los checks (ruff + mypy)|
| `make lint`    | Solo Ruff lint                        |
| `make typecheck` | Solo Mypy                           |
| `make format`  | Formatea código con Ruff              |
| `make fix`     | Auto-fix de lint + formateo           |

### Ruff (linter + formatter)

Configurado en `pyproject.toml` bajo `[tool.ruff]`:

- **line-length:** 88
- **target-version:** Python 3.11
- **Reglas activas:**
  - `E` — pycodestyle errors
  - `W` — pycodestyle warnings
  - `F` — pyflakes
  - `I` — isort (ordenamiento de imports)
- **isort:** `train` marcado como `known-first-party` para separar imports locales de terceros

Comandos directos:

```bash
uv run ruff check app/          # lint
uv run ruff check --fix app/    # auto-fix
uv run ruff format app/         # formateo
```

### Mypy (chequeo de tipos)

Configurado en `pyproject.toml` bajo `[tool.mypy]`:

- **python_version:** 3.11
- **ignore_missing_imports:** true — necesario porque vanna no publica `py.typed` ni stubs
- **disallow_untyped_defs:** false — permisivo, ya que vanna no tiene tipos
- **warn_return_any:** true
- **mypy_path:** `app` — para que mypy resuelva imports locales como `train`

Comando directo:

```bash
uv run mypy app/
```

### Pylint

Configurado en `.pylintrc` en la raíz:

- **Desactivados:** `import-error`, `no-name-in-module` — son falsos positivos porque Pylint no resuelve bien los imports dentro del `.venv` de uv

Pylint se usa solo a nivel IDE (no como dev dependency). Requiere la extensión **Pylint** (`ms-python.pylint`) en VS Code.

### Supresiones inline en el código

Algunas líneas tienen comentarios `# type: ignore` o `# pylint: disable` para silenciar falsos positivos de librerías sin tipos (vanna, openai):

| Supresión | Motivo |
|-----------|--------|
| `# type: ignore[import-untyped]` | vanna no publica `py.typed` |
| `# type: ignore[import-not-found]` | openai no encontrado por mypy del IDE |
| `# type: ignore[misc]` | herencia múltiple con clases sin tipos |
| `# type: ignore[no-untyped-def]` | `__init__` hereda parámetros sin tipos |
| `# pylint: disable-next=too-few-public-methods` | clase wrapper, pocos métodos propios |
| `# pylint: disable-next=line-too-long` | URL de Cloudflare API excede el límite |
| `# noqa: E501` | misma línea larga, ignorada por Ruff |

## VS Code

### Extensiones requeridas

- **Ruff** (`charliermarsh.ruff`) — formatter y linter principal
- **Pylint** (`ms-python.pylint`) — linter adicional
- **Python** (`ms-python.python`) — incluye Pylance para análisis estático

### Configuración del workspace (`.vscode/settings.json`)

- **Ruff** como formatter por defecto para Python
- **Format on save** activado
- **Organizar imports** al guardar (explícito)
- **`python.analysis.extraPaths`** incluye `app/` para que Pylance resuelva imports locales
- **`reportMissingImports`** bajado a warning (vanna no tiene tipos)

## Docker

### Construir la imagen

```bash
docker compose build app
```

### Rebuild completo

```bash
docker compose up --build
```

### Ver logs

```bash
docker compose logs -f app
```

### Resetear todo (BD + embeddings)

```bash
docker compose down -v
docker compose up --build
```

## Notas sobre el Dockerfile

- Base: `python:3.11-slim`
- Instala `build-essential` y `libpq-dev` para compilar `psycopg2`
- Copia `uv` desde la imagen oficial `ghcr.io/astral-sh/uv:latest`
- Build context es la raíz (`.`), el Dockerfile está en `app/Dockerfile`
- Copia `pyproject.toml` y `uv.lock` desde la raíz, luego `app/` como código
- Instala dependencias con `uv sync --frozen --no-dev` (sin dev deps, lockfile exacto)
- Ejecuta con `uv run main.py`
