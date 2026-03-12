# Entrenamiento de Vanna

## Cómo funciona

Vanna.ai usa RAG (Retrieval-Augmented Generation) para generar SQL. El entrenamiento consiste en alimentar a ChromaDB con tres tipos de datos que luego se usan como contexto para el LLM:

1. **DDL** — Estructura de las tablas (CREATE TABLE)
2. **Documentación** — Contexto de negocio en lenguaje natural
3. **Pares pregunta-SQL** — Ejemplos de preguntas con su SQL esperado

## Archivo de entrenamiento

El entrenamiento se define en `app/train.py` y se ejecuta automáticamente al iniciar la aplicación.

### DDL entrenado

Se entrena con el DDL de las 3 tablas: `customers`, `products` y `orders`, incluyendo tipos de datos, restricciones y foreign keys.

### Documentación de contexto

```
- Base de datos de e-commerce en español con clientes de México
- Ciudades mexicanas
- Precios en pesos mexicanos (MXN)
- Categorías: Electrónica, Accesorios, Almacenamiento, Mobiliario
- Ventas totales = SUM(orders.total)
- Producto más vendido = GROUP BY product_id, SUM(quantity)
```

Esta documentación es clave para que el LLM entienda el dominio y genere SQL correcto en contexto hispanohablante.

### Pares pregunta-SQL

| Pregunta                                  | SQL                                                            |
|-------------------------------------------|----------------------------------------------------------------|
| ¿Cuántos clientes hay?                   | `SELECT COUNT(*) AS total_clientes FROM customers`             |
| ¿Cuál es el producto más vendido?        | JOIN orders + products, GROUP BY, ORDER BY SUM(quantity) DESC  |
| ¿Cuáles son los 5 clientes con más pedidos? | JOIN orders + customers, GROUP BY, ORDER BY COUNT DESC LIMIT 5 |

## Persistencia

Los embeddings se almacenan en el volumen Docker `chroma_data` (mapeado a `/app/chroma_data` dentro del contenedor). Esto evita re-entrenar en cada reinicio.

## Agregar nuevo entrenamiento

Para agregar más contexto, editar `app/train.py` y agregar llamadas a `vn.train()`:

```python
# Nuevo DDL
vn.train(ddl="CREATE TABLE nueva_tabla (...);")

# Nueva documentación
vn.train(documentation="Los descuentos se aplican sobre el precio base...")

# Nuevo ejemplo pregunta-SQL
vn.train(
    question="¿Cuál es el ingreso promedio por cliente?",
    sql="SELECT AVG(total) FROM orders GROUP BY customer_id;"
)
```

Después de modificar, reiniciar el servicio o eliminar el volumen de ChromaDB para forzar re-entrenamiento:

```bash
docker compose down
docker volume rm dbcontextai_chroma_data
docker compose up --build
```
