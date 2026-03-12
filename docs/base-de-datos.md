# Base de datos

## Motor

PostgreSQL 16, ejecutado como contenedor Docker.

## Schema

La base de datos `ecommerce` contiene 3 tablas con datos en español y contexto mexicano.

### Diagrama entidad-relación

```
┌──────────────┐       ┌──────────────┐       ┌──────────────┐
│  customers   │       │   orders     │       │  products    │
├──────────────┤       ├──────────────┤       ├──────────────┤
│ id (PK)      │◄──────│ customer_id  │       │ id (PK)      │
│ name         │       │ product_id   │──────►│ name         │
│ email (UQ)   │       │ quantity     │       │ category     │
│ city         │       │ total        │       │ price        │
│ created_at   │       │ order_date   │       │ stock        │
└──────────────┘       │ id (PK)      │       └──────────────┘
                       └──────────────┘
```

### customers

| Columna      | Tipo                | Restricciones          |
|--------------|---------------------|------------------------|
| `id`         | SERIAL              | PRIMARY KEY            |
| `name`       | VARCHAR(100)        | NOT NULL               |
| `email`      | VARCHAR(150)        | UNIQUE, NOT NULL       |
| `city`       | VARCHAR(100)        | NOT NULL               |
| `created_at` | TIMESTAMP           | DEFAULT CURRENT_TIMESTAMP |

**Datos seed:** 50 clientes con nombres en español de ciudades mexicanas (CDMX, Guadalajara, Monterrey, Puebla, Cancún, Querétaro, Mérida, León, Tijuana, etc.).

### products

| Columna    | Tipo          | Restricciones          |
|------------|---------------|------------------------|
| `id`       | SERIAL        | PRIMARY KEY            |
| `name`     | VARCHAR(150)  | NOT NULL               |
| `category` | VARCHAR(50)   | NOT NULL               |
| `price`    | DECIMAL(10,2) | NOT NULL               |
| `stock`    | INT           | NOT NULL, DEFAULT 0    |

**Datos seed:** 20 productos en 4 categorías:

| Categoría       | Ejemplos                                   | Rango de precios (MXN) |
|-----------------|--------------------------------------------|------------------------|
| Electrónica     | iPhone 15, Laptop HP, iPad Air, Galaxy S24 | $5,499 – $22,999      |
| Accesorios      | Teclado Logitech, Mouse Razer, Webcam      | $199 – $2,499         |
| Almacenamiento  | SSD Samsung 1TB, USB 128GB                 | $349 – $2,199         |
| Mobiliario      | Silla Ergonómica, Escritorio Ajustable     | $599 – $7,999         |

### orders

| Columna       | Tipo          | Restricciones                     |
|---------------|---------------|-----------------------------------|
| `id`          | SERIAL        | PRIMARY KEY                       |
| `customer_id` | INT           | NOT NULL, FK → customers(id)      |
| `product_id`  | INT           | NOT NULL, FK → products(id)       |
| `quantity`    | INT           | NOT NULL                          |
| `total`       | DECIMAL(10,2) | NOT NULL                          |
| `order_date`  | DATE          | NOT NULL, DEFAULT CURRENT_DATE    |

**Datos seed:** ~200 órdenes generadas aleatoriamente. El campo `total` se calcula como `quantity × price` mediante un UPDATE posterior al INSERT.

## Inicialización

El archivo `db/init.sql` se monta en `/docker-entrypoint-initdb.d/` del contenedor PostgreSQL, lo que hace que se ejecute automáticamente en el primer arranque (cuando el volumen `pgdata` está vacío).

## Acceso

- **Desde la app:** host `postgres`, puerto `5432`, usuario `postgres`, contraseña `postgres`, BD `ecommerce`.
- **Desde el host:** `localhost:5432` con las mismas credenciales.
- **Desde pgweb:** `http://localhost:8081` — interfaz web para explorar tablas y ejecutar queries.
