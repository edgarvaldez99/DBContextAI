.PHONY: lint format typecheck check fix

## Ejecutar todos los checks (ruff + mypy)
check: lint typecheck

## Ruff: lint
lint:
	uv run ruff check app/

## Ruff: formateo
format:
	uv run ruff format app/

## Mypy: chequeo de tipos
typecheck:
	uv run mypy app/

## Ruff: auto-fix lint + formateo
fix:
	uv run ruff check --fix app/
	uv run ruff format app/
