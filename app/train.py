"""Entrena a Vanna con el schema DDL y documentación de contexto."""


def train_vanna(vn):
    """
    DDL de las tablas
    """
    vn.train(
        ddl="""
        CREATE TABLE customers (
            id SERIAL PRIMARY KEY,
            name VARCHAR(100) NOT NULL,
            email VARCHAR(150) UNIQUE NOT NULL,
            city VARCHAR(100) NOT NULL,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );
        """
    )
    vn.train(
        ddl="""
        CREATE TABLE products (
            id SERIAL PRIMARY KEY,
            name VARCHAR(150) NOT NULL,
            category VARCHAR(50) NOT NULL,
            price DECIMAL(10,2) NOT NULL,
            stock INT NOT NULL DEFAULT 0
        );
        """
    )
    vn.train(
        ddl="""
        CREATE TABLE orders (
            id SERIAL PRIMARY KEY,
            customer_id INT NOT NULL REFERENCES customers(id),
            product_id INT NOT NULL REFERENCES products(id),
            quantity INT NOT NULL,
            total DECIMAL(10,2) NOT NULL,
            order_date DATE NOT NULL DEFAULT CURRENT_DATE
        );
        """
    )

    # Documentación de contexto
    documentation = """
    Esta es una base de datos de e-commerce en español con clientes de México.
    Las ciudades son ciudades mexicanas. Los precios están en pesos mexicanos
    (MXN).
    Las categorías de productos son: Electrónica, Accesorios,
    Almacenamiento, Mobiliario.
    Para obtener ventas totales, suma la columna 'total' de orders.
    Para el producto más vendido, agrupa orders por product_id y suma quantity.
    """
    vn.train(documentation=documentation)

    # Queries de ejemplo
    vn.train(
        question="¿Cuántos clientes hay?",
        sql="SELECT COUNT(*) AS total_clientes FROM customers;",
    )
    vn.train(
        question="¿Cuál es el producto más vendido?",
        sql="""SELECT p.name, SUM(o.quantity) AS unidades_vendidas
               FROM orders o JOIN products p ON o.product_id = p.id
               GROUP BY p.name ORDER BY unidades_vendidas DESC LIMIT 1;""",
    )
    vn.train(
        question="¿Cuáles son los 5 clientes con más pedidos?",
        sql="""SELECT c.name, COUNT(o.id) AS total_pedidos
               FROM orders o JOIN customers c ON o.customer_id = c.id
               GROUP BY c.name ORDER BY total_pedidos DESC LIMIT 5;""",
    )

    print("Entrenamiento completado.")
