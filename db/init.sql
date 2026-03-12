-- Schema: e-commerce simple en español
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    city VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(id),
    product_id INT NOT NULL REFERENCES products(id),
    quantity INT NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE
);

-- Seed: Customers (~50)
INSERT INTO customers (name, email, city) VALUES
('María García', 'maria.garcia@email.com', 'Guadalajara'),
('Carlos López', 'carlos.lopez@email.com', 'Ciudad de México'),
('Ana Martínez', 'ana.martinez@email.com', 'Monterrey'),
('José Hernández', 'jose.hernandez@email.com', 'Puebla'),
('Laura Rodríguez', 'laura.rodriguez@email.com', 'Guadalajara'),
('Pedro Sánchez', 'pedro.sanchez@email.com', 'Tijuana'),
('Sofía Ramírez', 'sofia.ramirez@email.com', 'Ciudad de México'),
('Miguel Torres', 'miguel.torres@email.com', 'Monterrey'),
('Isabel Flores', 'isabel.flores@email.com', 'Cancún'),
('Fernando Díaz', 'fernando.diaz@email.com', 'Querétaro'),
('Gabriela Morales', 'gabriela.morales@email.com', 'Mérida'),
('Ricardo Jiménez', 'ricardo.jimenez@email.com', 'León'),
('Patricia Ruiz', 'patricia.ruiz@email.com', 'Ciudad de México'),
('Alejandro Castro', 'alejandro.castro@email.com', 'Guadalajara'),
('Diana Ortiz', 'diana.ortiz@email.com', 'Monterrey'),
('Roberto Vargas', 'roberto.vargas@email.com', 'Puebla'),
('Carmen Medina', 'carmen.medina@email.com', 'Toluca'),
('Andrés Guerrero', 'andres.guerrero@email.com', 'Aguascalientes'),
('Verónica Cruz', 'veronica.cruz@email.com', 'San Luis Potosí'),
('Luis Mendoza', 'luis.mendoza@email.com', 'Hermosillo'),
('Teresa Aguilar', 'teresa.aguilar@email.com', 'Chihuahua'),
('Javier Reyes', 'javier.reyes@email.com', 'Ciudad de México'),
('Claudia Herrera', 'claudia.herrera@email.com', 'Guadalajara'),
('Raúl Peña', 'raul.pena@email.com', 'Monterrey'),
('Adriana Silva', 'adriana.silva@email.com', 'Oaxaca'),
('Francisco Ramos', 'francisco.ramos@email.com', 'Veracruz'),
('Mónica Guzmán', 'monica.guzman@email.com', 'Morelia'),
('Enrique Navarro', 'enrique.navarro@email.com', 'Ciudad de México'),
('Rosa Domínguez', 'rosa.dominguez@email.com', 'Guadalajara'),
('Daniel Vega', 'daniel.vega@email.com', 'Tijuana'),
('Lucía Contreras', 'lucia.contreras@email.com', 'Cancún'),
('Arturo Fuentes', 'arturo.fuentes@email.com', 'Puebla'),
('Mariana Espinoza', 'mariana.espinoza@email.com', 'Querétaro'),
('Óscar Figueroa', 'oscar.figueroa@email.com', 'León'),
('Paulina Sandoval', 'paulina.sandoval@email.com', 'Mérida'),
('Héctor Ibarra', 'hector.ibarra@email.com', 'Monterrey'),
('Elena Salazar', 'elena.salazar@email.com', 'Ciudad de México'),
('Sergio Delgado', 'sergio.delgado@email.com', 'Guadalajara'),
('Natalia Ríos', 'natalia.rios@email.com', 'Toluca'),
('Víctor Campos', 'victor.campos@email.com', 'Aguascalientes'),
('Alicia Rojas', 'alicia.rojas@email.com', 'San Luis Potosí'),
('Guillermo Soto', 'guillermo.soto@email.com', 'Hermosillo'),
('Paola Acosta', 'paola.acosta@email.com', 'Chihuahua'),
('Eduardo Molina', 'eduardo.molina@email.com', 'Oaxaca'),
('Daniela León', 'daniela.leon@email.com', 'Veracruz'),
('Iván Cervantes', 'ivan.cervantes@email.com', 'Morelia'),
('Karla Pacheco', 'karla.pacheco@email.com', 'Ciudad de México'),
('Tomás Miranda', 'tomas.miranda@email.com', 'Guadalajara'),
('Valeria Estrada', 'valeria.estrada@email.com', 'Monterrey'),
('Emilio Cortés', 'emilio.cortes@email.com', 'Cancún');

-- Seed: Products (~20)
INSERT INTO products (name, category, price, stock) VALUES
('Laptop HP Pavilion', 'Electrónica', 15999.00, 25),
('iPhone 15', 'Electrónica', 22999.00, 15),
('Audífonos Sony WH-1000XM5', 'Electrónica', 6499.00, 40),
('Samsung Galaxy S24', 'Electrónica', 18999.00, 20),
('iPad Air', 'Electrónica', 12999.00, 18),
('Monitor LG 27"', 'Electrónica', 5999.00, 30),
('Teclado Mecánico Logitech', 'Accesorios', 2499.00, 50),
('Mouse Razer DeathAdder', 'Accesorios', 1299.00, 45),
('Webcam Logitech C920', 'Accesorios', 1899.00, 35),
('Disco SSD Samsung 1TB', 'Almacenamiento', 2199.00, 60),
('Memoria USB 128GB', 'Almacenamiento', 349.00, 100),
('Mochila para Laptop', 'Accesorios', 899.00, 55),
('Cargador Portátil 20000mAh', 'Accesorios', 699.00, 70),
('Cable HDMI 2m', 'Accesorios', 199.00, 120),
('Silla Ergonómica', 'Mobiliario', 4599.00, 15),
('Escritorio Ajustable', 'Mobiliario', 7999.00, 10),
('Lámpara LED de Escritorio', 'Mobiliario', 599.00, 40),
('Hub USB-C 7 en 1', 'Accesorios', 899.00, 35),
('Tablet Samsung Galaxy Tab', 'Electrónica', 8999.00, 22),
('Smartwatch Apple Watch SE', 'Electrónica', 5499.00, 28);

-- Seed: Orders (~200) - distribuidos entre clientes y productos
INSERT INTO orders (customer_id, product_id, quantity, total, order_date)
SELECT
    (floor(random() * 50) + 1)::int,
    p.id,
    (floor(random() * 3) + 1)::int AS qty,
    0, -- se actualizará
    CURRENT_DATE - (floor(random() * 180))::int
FROM products p, generate_series(1, 10) s;

-- Más órdenes para tener ~200
INSERT INTO orders (customer_id, product_id, quantity, total, order_date)
SELECT
    (floor(random() * 50) + 1)::int,
    (floor(random() * 20) + 1)::int,
    (floor(random() * 4) + 1)::int,
    0,
    CURRENT_DATE - (floor(random() * 365))::int
FROM generate_series(1, 100);

-- Actualizar totales basados en precio × cantidad
UPDATE orders o SET total = o.quantity * p.price
FROM products p WHERE o.product_id = p.id;
