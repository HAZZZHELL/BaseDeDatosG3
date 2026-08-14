/*=============================================================================
  Archivo:     04-practice.sql
  Descripción: Consultas básicas con la instrucción SELECT, alias de columnas,
               funciones de agregación (COUNT) y orden de ejecución.
=============================================================================*/

USE comercial_db;
GO

-- ============================================================================
-- 1. INSPECCIÓN GENERAL DE TABLAS
-- ============================================================================

-- 1.1. Visualización completa de los registros por tabla
SELECT * FROM [dbo].[categorias];
SELECT * FROM [dbo].[ciudades];
SELECT * FROM [dbo].[clientes];
SELECT * FROM [dbo].[departamentos];
SELECT * FROM [dbo].[detalle_ventas];
SELECT * FROM [dbo].[empleados];
SELECT * FROM [dbo].[estados];
SELECT * FROM [dbo].[productos];
SELECT * FROM [dbo].[proveedores];
SELECT * FROM [dbo].[ventas];
GO

-- 1.2. Conteo total de registros por tabla
SELECT COUNT(*) FROM [dbo].[categorias];
SELECT COUNT(*) FROM [dbo].[ciudades];
SELECT COUNT(*) FROM [dbo].[clientes];
SELECT COUNT(*) FROM [dbo].[departamentos];
SELECT COUNT(*) FROM [dbo].[detalle_ventas];
SELECT COUNT(*) FROM [dbo].[empleados];
SELECT COUNT(*) FROM [dbo].[estados];
SELECT COUNT(*) FROM [dbo].[productos];
SELECT COUNT(*) FROM [dbo].[proveedores];
SELECT COUNT(*) FROM [dbo].[ventas];
GO

-- ============================================================================
-- 2. INSTRUCCIÓN SELECT
-- ============================================================================
/*
  La instrucción SELECT recupera información de una o varias tablas.
  
  Sintaxis básica:
  
      SELECT 
          columna_1,
          columna_2,
          columna_n
      FROM nombre_tabla;
*/

-- 2.1. Selección de todas las columnas (no recomendado en tablas masivas)
SELECT * 
FROM estados;
GO

-- 2.2. Selección de columnas específicas
SELECT nombre 
FROM estados;
GO

-- Mostrar los nombres de los departamentos
SELECT nombre 
FROM departamentos;
GO

-- Mostrar el nombre del proveedor, teléfono y contacto
SELECT 
    empresa,
    telefono,
    contacto
FROM proveedores;
GO

-- ============================================================================
-- 3. ALIAS DE COLUMNAS (RESTRUCTURACIÓN DE NOMBRES EN EL RESULTADO)
-- ============================================================================

-- Consulta base sin alias
SELECT nombre 
FROM estados;
GO

-- Opción 1: Uso del estándar 'AS' con comillas simples
SELECT nombre AS 'nombre del estado' 
FROM estados;
GO

-- Opción 2: Sin palabras clave ni espacios (palabra única)
SELECT nombre nombredelestado 
FROM estados;
GO

-- Opción 3: Sintaxis con corchetes (estándar SQL Server para nombres con espacios)
SELECT nombre [nombre del estado] 
FROM estados;
GO

-- Opción 4: Combinación de 'AS' y corchetes (práctica recomendada en SQL Server)
SELECT nombre AS [nombre del estado] 
FROM estados;
GO

-- Ejemplo: Alias aplicado al resultado de una función agregada (COUNT)
SELECT COUNT(*) AS [total de ventas detalle] 
FROM detalle_ventas;
GO

-- Ejemplo: Renombrar campos para presentarlos de forma clara al usuario final
SELECT 
    codigo  AS codigo_producto,
    nombre  AS producto,
    precio  AS precio_unitario
FROM productos;
GO

-- Ejemplo: Combinación de funciones de texto (UPPER) con alias de columna
SELECT 
    UPPER(codigo) AS codigo_producto,
    UPPER(nombre) AS producto,
    UPPER(precio) AS precio_unitario
FROM productos;
GO

-- ============================================================================
-- 4. ORDEN DE ESCRITURA VS. ORDEN DE EJECUCIÓN
-- ============================================================================
/*
  ORDEN EN QUE SE ESCRIBE LA CONSULTA (Sintaxis):
  
      1. SELECT   --> Qué columnas/expresiones mostrar
      2. FROM     --> De qué tabla(s) provienen los datos
      3. WHERE    --> Filtros a nivel de fila
      4. GROUP BY --> Agrupación de filas
      5. HAVING   --> Filtros a nivel de grupo
      6. ORDER BY --> Ordenamiento final del resultado

  ORDEN EN QUE SQL SERVER EJECUTA LA CONSULTA (Lógica interna):
  
      1. FROM     --> Carga el conjunto de datos de la tabla origen
      2. WHERE    --> Filtra las filas individuales que no cumplen la condición
      3. GROUP BY --> Agrupa el resultado según las columnas especificadas
      4. HAVING   --> Filtra los grupos generados que no cumplen la condición
      5. SELECT   --> Proyecta las columnas, calcula expresiones y aplica los Alias
      6. ORDER BY --> Ordena el conjunto de datos final antes de presentarlo
*/