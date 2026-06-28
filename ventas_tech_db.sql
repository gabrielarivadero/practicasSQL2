/* 1- Creacion base de datos de Ventas_Tech_DB  */

CREATE DATABASE Ventas_Tech_DB;

/* 2- Creacion Desarrollá el script con las siguientes secciones DROP TABLES  */

DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS categorias;

/* 2- Creacion Desarrollá el script con las siguientes secciones CREATE TABLES */
/* 2 a - Creacion Desarrollá el script con las siguientes secciones CREATE categorias */

CREATE TABLE categorias (
    id_categoria INT NOT NULL IDENTITY PRIMARY KEY,
    nombre_categoria VARCHAR(50) NOT NULL,
    descripcion VARCHAR(200)
);

/* 2- Creacion Desarrollá el script con las siguientes secciones CREATE TABLES */
/* 2 b - Creacion Desarrollá el script con las siguientes secciones CREATE clientes */

CREATE TABLE clientes (
    id_cliente INT NOT NULL IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    ciudad VARCHAR(50),
    fecha_registro DATE NOT NULL
);

/* 2- Creacion Desarrollá el script con las siguientes secciones CREATE TABLES */
/* 2 c - Creacion Desarrollá el script con las siguientes secciones CREATE productos */

CREATE TABLE productos (
    id_producto INT NOT NULL IDENTITY PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    id_categoria INT NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    activo BIT DEFAULT 1,

    CONSTRAINT FK_Productos_Categorias
        FOREIGN KEY (id_categoria)
        REFERENCES categorias(id_categoria)
);

/* 2- Creacion Desarrollá el script con las siguientes secciones CREATE TABLES */
/* 2 d - Creacion Desarrollá el script con las siguientes secciones CREATE ventas */

CREATE TABLE ventas (
    id_venta INT NOT NULL IDENTITY PRIMARY KEY,
    id_cliente INT,
    id_producto INT,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    fecha_venta DATE NOT NULL,

    CONSTRAINT fk_venta_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente),

    CONSTRAINT fk_venta_producto
        FOREIGN KEY (id_producto)
        REFERENCES productos(id_producto)
);

/* 3 - INSERTS TABLA */

/* 3 a - INSERTS TABLA categorias */

INSERT INTO categorias VALUES ('Computación', 'Laptops, PCs y monitores');
INSERT INTO categorias VALUES ('Accesorios', 'Periféricos y complementos');
INSERT INTO categorias VALUES ('Audio', 'Auriculares y parlantes');
INSERT INTO categorias VALUES ('Almacenamiento', 'Discos y memorias');

/* 3 a - Consulta TABLA categorias */
SELECT * FROM categorias;

/* 3 b - INSERTS TABLA clientes */

INSERT INTO clientes VALUES ('María López',   'maria@mail.com',   'Buenos Aires', '2024-01-05');
INSERT INTO clientes VALUES ('Carlos Ruiz',   'carlos@mail.com',  'Córdoba',      '2024-01-10');
INSERT INTO clientes VALUES ('Ana Gómez',     'ana@mail.com',     'Rosario',      '2024-02-01');
INSERT INTO clientes VALUES ('Pedro Sanz',    'pedro@mail.com',   'Mendoza',      '2024-02-15');
INSERT INTO clientes VALUES ('Laura Torres',  'laura@mail.com',   'Tucumán',      '2024-03-01');

/* 3 b - Consulta TABLA clientes */
SELECT * FROM clientes;

/* 3 c - INSERTS TABLA productos */

INSERT INTO productos VALUES ('Laptop Pro 15',       1, 1200.00, 15, 1);
INSERT INTO productos VALUES ('Mouse Inalámbrico',   2,   28.00, 80, 1);
INSERT INTO productos VALUES ('Monitor 4K 27"',      1,  450.00, 12, 1);
INSERT INTO productos VALUES ('Auriculares BT Pro',  3,  120.00, 35, 1);
INSERT INTO productos VALUES ('SSD Externo 1TB',     4,  130.00, 18, 1);
INSERT INTO productos VALUES ('Teclado Mecánico',    2,   95.00, 40, 1);

/* 3 c - Consulta TABLA productos */
SELECT * FROM productos;

/* 3 d - INSERTS TABLA ventas */

INSERT INTO ventas VALUES (1, 1, 2, 1200.00, '2024-03-05');
INSERT INTO ventas VALUES (2, 2, 5,   28.00, '2024-03-06');
INSERT INTO ventas VALUES (3, 3, 1,  450.00, '2024-03-07');
INSERT INTO ventas VALUES (1, 4, 2,  120.00, '2024-03-08');
INSERT INTO ventas VALUES (4, 5, 3,  130.00, '2024-03-10');
INSERT INTO ventas VALUES (2, 6, 4,   95.00, '2024-03-11');
INSERT INTO ventas VALUES (5, 1, 1, 1200.00, '2024-03-12');
INSERT INTO ventas VALUES (3, 2, 8,   28.00, '2024-03-13');
INSERT INTO ventas VALUES (4, 4, 1,  120.00, '2024-03-14');
INSERT INTO ventas VALUES (5, 3, 2,  450.00, '2024-03-15');

/* 3 c - Consulta TABLA ventas */
SELECT * FROM ventas;

/* -- Confirmá que cada tabla se cargó correctamente */

SELECT * FROM categorias;
SELECT * FROM clientes;
SELECT * FROM productos;
SELECT * FROM ventas;

