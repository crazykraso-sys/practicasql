USE master;
GO

CREATE DATABASE PRACTICA;
GO

USE PRACTICA;
GO

CREATE TABLE CLIENTES (
    id_cliente INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100),
    telefono VARCHAR(20),
    correo VARCHAR(100),
    direccion VARCHAR(200)
);
GO
USE PRACTICA;
GO

-- 1. Tabla PRODUCTOS
CREATE TABLE PRODUCTOS (
    id_producto INT PRIMARY KEY IDENTITY(1,1),
    nombre NVARCHAR(100) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL
);
GO

-- 2. Tabla PEDIDOS (Relación 1 a N con CLIENTES)
CREATE TABLE PEDIDOS (
    id_pedido INT PRIMARY KEY IDENTITY(1,1),
    fecha DATETIME DEFAULT GETDATE(),
    id_cliente INT,
    FOREIGN KEY (id_cliente) REFERENCES CLIENTES(id_cliente)
);
GO

-- 3. Tabla DETALLE_PEDIDO (Relación N a M con PEDIDOS y PRODUCTOS)
CREATE TABLE DETALLE_PEDIDO (
    id_pedido INT,
    id_producto INT,
    cantidad INT NOT NULL,
    PRIMARY KEY (id_pedido, id_producto),
    FOREIGN KEY (id_pedido) REFERENCES PEDIDOS(id_pedido),
    FOREIGN KEY (id_producto) REFERENCES PRODUCTOS(id_producto)
);
GO
USE PRACTICA;
GO

INSERT INTO CLIENTES (id_cliente, nombre, apellido, telefono, correo, direccion)
VALUES (1, 'Empresa', 'Tech', '5550001122', 'contacto@tech.com', 'Calle Principal 123');
GO

INSERT INTO PRODUCTOS (nombre, precio)
VALUES ('Laptop Pro', 1200.00), ('Mouse Inalámbrico', 25.50);
GO

INSERT INTO PEDIDOS (id_cliente)
VALUES (1);
GO

INSERT INTO DETALLE_PEDIDO (id_pedido, id_producto, cantidad)
VALUES
    (1, 1, 1),
    (1, 2, 2);
GO

SELECT
    p.id_pedido AS 'Ticket',
    c.nombre AS 'Cliente',
    pr.nombre AS 'Producto',
    d.cantidad AS 'Cant.',
    pr.precio AS 'Precio Unit.',
    (d.cantidad * pr.precio) AS 'Subtotal'
FROM DETALLE_PEDIDO d
JOIN PEDIDOS p ON d.id_pedido = p.id_pedido
JOIN CLIENTES c ON p.id_cliente = c.id_cliente
JOIN PRODUCTOS pr ON d.id_producto = pr.id_producto;
GO