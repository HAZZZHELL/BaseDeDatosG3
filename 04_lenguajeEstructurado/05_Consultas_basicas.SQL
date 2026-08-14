/*=============================================================================
  Archivo:     04-Consultas-basicas.SQL
  Descripción: Introducción a la ejecución de las primeras consultas de 
               recuperación de datos (SELECT, Proyección, Alias, Columnas 
               Calculadas, DISTINCT y TOP).
=============================================================================*/

USE comercial_db;
GO

-- PROYECCIÓN BÁSICA Y USO DEL ASTERISCO (*)

-- Seleccionar todas las columnas utilizando el operador asterisco (*) (No recomendado en producción)
SELECT * 
FROM productos;
GO

-- Seleccionar columnas específicas (Proyección recomendada)
SELECT 
    nombre
FROM estados;
GO

SELECT 
    codigo,
    nombre,
    precio
FROM productos; 
GO

SELECT 
    nombre, 
    apellido_paterno,
    telefono,
    correo
FROM clientes;
GO

-- ALIAS DE COLUMNA
-- Nombre temporal asignado a una columna dentro del resultado de una consulta

SELECT  
    codigo,
    nombre,
    precio
FROM productos;
GO

SELECT  
    codigo AS codigo_producto,
    nombre AS nombre_producto,
    precio AS precio_unitario
FROM productos;
GO

SELECT  
    codigo AS [codigo producto],
    nombre AS [nombre producto],
    precio AS [precio unitario]
FROM productos;
GO

SELECT  
    codigo AS 'codigo producto',
    nombre AS 'nombre producto',
    precio AS 'precio unitario'
FROM productos;
GO

-- Forma implícita de asignar alias sin palabra clave AS (No recomendada)
SELECT  
    codigo  codigo_producto,
    nombre  nombre_producto,
    precio  precio_unitario
FROM productos;
GO

-- ALIAS DE TABLA Y COMBINACIÓN DE TABLAS (JOINs)

SELECT 
    p.codigo,
    p.nombre,
    p.precio
FROM productos AS p;
GO

SELECT 
    productos.codigo,
    productos.nombre,
    productos.precio
FROM productos;
GO

SELECT 
    categorias.id_categoria AS [numero_categoria],
    categorias.nombre       AS [nombre_categoria],
    productos.id_producto   AS [numero_producto],
    productos.nombre        AS [nombre_producto],
    productos.precio,
    productos.existencia
FROM categorias 
INNER JOIN productos
    ON categorias.id_categoria = productos.id_categoria;
GO

SELECT 
    c.id_categoria AS [numero_categoria],
    c.nombre       AS [nombre_categoria],
    p.id_producto  AS [numero_producto],
    p.nombre       AS [nombre_producto],
    p.precio,
    p.existencia
FROM categorias AS c
INNER JOIN productos AS p
    ON c.id_categoria = p.id_categoria;
GO

-- COLUMNAS CALCULADAS (EXPRESIONES ARITMÉTICAS)

-- Seleccionar datos de productos y calcular el valor total del inventario
SELECT 
    p.codigo,
    p.nombre,
    p.precio,
    p.existencia,
    (p.precio * p.existencia) AS [valor_inventario]
FROM productos AS p;
GO

-- Datos de ventas: Importe Bruto, Importe con Descuento e Importe Neto
SELECT 
    dv.id_venta                                              AS [#venta], 
    dv.cantidad                                              AS [cantidad_vendida],
    dv.precio                                                AS [precio_venta],
    dv.descuento                                             AS [descuento],
    (dv.cantidad * dv.precio)                                AS [importe_bruto],
    (dv.cantidad * dv.precio * dv.descuento / 100.0)         AS [importe_descuento],
    (dv.cantidad * dv.precio * (1.0 - dv.descuento / 100.0)) AS [importe_neto]
FROM detalle_ventas AS dv;
GO

-- USO DE LA CLÁUSULA DISTINCT
-- Elimina del resultado las filas que tengan valores repetidos en las columnas seleccionadas

-- Ejemplo sin DISTINCT
SELECT sexo
FROM clientes;
GO

-- Ejemplo con DISTINCT
SELECT DISTINCT 
    sexo
FROM clientes;
GO

-- Seleccionar los distintos descuentos aplicados a las ventas
SELECT DISTINCT 
    dv.descuento
FROM detalle_ventas AS dv;
GO

-- Seleccionar los distintos departamentos a los que pertenecen los empleados
SELECT DISTINCT 
    e.id_departamento AS [departamento]
FROM empleados AS e;
GO

-- DISTINCT para varias columnas (evalúa la combinación completa de filas)
SELECT DISTINCT 
    p.id_categoria,
    p.id_proveedor
FROM productos AS p
ORDER BY p.id_categoria;
GO

-- LÍMITE DE RESULTADOS CON LA CLÁUSULA TOP Y TOP PERCENT

-- Seleccionar los primeros 5 productos ordenados de forma descendente por ID
SELECT TOP (5)
    id_producto,
    codigo
FROM productos AS p
ORDER BY id_producto DESC;
GO

-- Seleccionar los primeros 5 productos mostrando código, nombre, precio, existencia y valor del inventario
SELECT TOP (5)
    p.codigo,
    p.nombre,
    p.precio,
    p.existencia,
    (p.precio * p.existencia) AS [valor_inventario]
FROM productos AS p;
GO

-- Limitar el resultado mediante un porcentaje (10% de los registros)
SELECT TOP (10) PERCENT 
    p.id_producto,
    p.codigo,
    p.nombre
FROM productos AS p;
GO

-- Seleccionar los 3 primeros descuentos distintos aplicados
SELECT DISTINCT TOP (3) 
    descuento
FROM detalle_ventas AS dv;
GO