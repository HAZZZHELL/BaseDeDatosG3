```sql
CREATE DATABASE VentasDB;
GO

USE VentasDB;
GO


CREATE TABLE cliente (
    id_cliente INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_cliente
    PRIMARY KEY,

    nombre VARCHAR(100) NOT NULL,

    apellido1 VARCHAR(50) NOT NULL,

    apellido2 VARCHAR(50) NULL
);
GO


CREATE TABLE producto (
    id_producto INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_producto
    PRIMARY KEY,

    nombre_producto VARCHAR(100) NOT NULL,

    precio DECIMAL(10,2) NOT NULL
    CONSTRAINT ck_producto_precio
    CHECK (precio > 0)
);
GO


CREATE TABLE pedido (
    id_pedido INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_pedido
    PRIMARY KEY,

    fecha DATE NOT NULL,

    id_cliente INT NOT NULL
    CONSTRAINT fk_pedido_cliente
    REFERENCES cliente (id_cliente)
);
GO


CREATE TABLE contiene (
    id_pedido INT NOT NULL
    CONSTRAINT fk_contiene_pedido
    REFERENCES pedido (id_pedido),

    id_producto INT NOT NULL
    CONSTRAINT fk_contiene_producto
    REFERENCES producto (id_producto),

    contenido_venta INT NOT NULL
    CONSTRAINT ck_contiene_cantidad
    CHECK (contenido_venta > 0),

    precio_venta DECIMAL(10,2) NOT NULL
    CONSTRAINT ck_contiene_precio_venta
    CHECK (precio_venta > 0),

    CONSTRAINT pk_contiene
    PRIMARY KEY (id_pedido, id_producto)
);
GO

INSERT INTO cliente (nombre, apellido1, apellido2)
VALUES
('Carlos', 'González', 'Ramírez'),
('Javier', 'Hernández', 'Luna'),
('Dniela', 'Torres', 'Morales'),
('Ruben', 'Pérez', 'Santos'),
('Lucía', 'Martínez', 'Flores');
GO

INSERT INTO producto (nombre_producto, precio)
VALUES
('Laptop portátil', 12500.00),
('Mouse inalámbrico', 320.00),
('Silla ergonómica', 2200.00),
('Monitor LED 24"', 3500.00),
('Teclado mecánico', 950.00);
GO

INSERT INTO pedido (fecha, id_cliente)
VALUES
('2026-09-01', 1),
('2026-09-01', 2),
('2026-09-02', 3),
('2026-09-02', 4),
('2026-09-03', 5);
GO

INSERT INTO contiene (id_pedido, id_producto, contenido_venta, precio_venta)
VALUES
(1, 1, 1, 12500.00),
(1, 2, 2, 320.00),
(2, 3, 1, 2200.00),
(3, 4, 2, 3500.00),
(4, 5, 1, 950.00),
(5, 2, 3, 320.00);
GO
```

## Diagrama 4 Ventasbd
![Diagrama 4-Ventasbd](/image/ConstruccionBD/04_ventas_imagen.jpeg)