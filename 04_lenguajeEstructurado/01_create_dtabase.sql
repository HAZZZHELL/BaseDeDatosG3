/* ============================================================
   ARCHIVO:01-CREATE-DATABASE.SQL
   DESCRIPCION :CREA LA BASE DE DATOS PARA EL LENGUAJE SQL
   ============================================================ */

-- ------------------------------------------------------------
-- 1. Selección del contexto inicial (base de datos master)
-- ------------------------------------------------------------
USE master;
GO

-- ------------------------------------------------------------
-- 2. Si la base de datos ya existe, se elimina para
--    garantizar una creación limpia
-- ------------------------------------------------------------
IF DB_ID('comercial_db') IS NOT NULL
BEGIN
    ALTER DATABASE comercial_db
        SET SINGLE_USER
        WITH ROLLBACK IMMEDIATE;

    DROP DATABASE comercial_db;
END;
GO

-- ------------------------------------------------------------
-- 3. Creación de la base de datos
-- ------------------------------------------------------------
CREATE DATABASE comercial_db;
GO

-- ------------------------------------------------------------
-- 4. Cambio de contexto hacia la nueva base de datos
-- ------------------------------------------------------------
USE comercial_db;
GO

-- ------------------------------------------------------------
-- 5. Confirmación de creación exitosa
-- ------------------------------------------------------------
PRINT 'La base de datos comercial_db se creó correctamente.';

-- SELECT DB_ID('comercial_db');



