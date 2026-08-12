```sql
CREATE DATABASE Escuela;
GO

USE Escuela;
GO

CREATE TABLE profesor (
    num_profesor INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_profesor
    PRIMARY KEY,

    nombre VARCHAR(50) NOT NULL,

    apellido1 VARCHAR(50) NOT NULL,

    apellido2 VARCHAR(50) NULL,

    created_at DATETIME2 NOT NULL CONSTRAINT df_profesor_created_at DEFAULT SYSDATETIME(),
    
    updated_at DATETIME2 NOT NULL CONSTRAINT df_profesor_updated_at DEFAULT SYSDATETIME()
);
GO


CREATE TABLE curso (
    num_curso INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_curso
    PRIMARY KEY,

    nombre_curso VARCHAR(100) NOT NULL,

    creditos INT NOT NULL
    CONSTRAINT ck_curso_creditos
    CHECK (creditos > 0),

    num_prof INT NOT NULL
    CONSTRAINT fk_curso_profesor
    REFERENCES profesor (num_profesor),

    created_at DATETIME2 NOT NULL CONSTRAINT df_curso_created_at DEFAULT SYSDATETIME(),

    updated_at DATETIME2 NOT NULL CONSTRAINT df_curso_updated_at DEFAULT SYSDATETIME()
);
GO


CREATE TABLE especialidad (
    num_especialidad INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_especialidad
    PRIMARY KEY,

    nombre VARCHAR(100) NOT NULL,

    num_prof INT NOT NULL
    CONSTRAINT fk_especialidad_profesor
    REFERENCES profesor (num_profesor),

    created_at DATETIME2 NOT NULL CONSTRAINT df_especialidad_created_at DEFAULT SYSDATETIME(),

    updated_at DATETIME2 NOT NULL CONSTRAINT df_especialidad_updated_at DEFAULT SYSDATETIME()
);
GO

INSERT INTO profesor (nombre, apellido1, apellido2)
VALUES
('Laura', 'Jiménez', 'Sánchez'),
('Andrés', 'Pérez', 'Morales'),
('Carolina', 'Flores', 'Ramírez'),
('Iván', 'Gómez', NULL),
('Natalia', 'Torres', 'Luna');
GO


INSERT INTO curso (nombre_curso, creditos, num_prof)
VALUES
('Inteligencia Artificial', 9, 1),
('Programación Funcional', 7, 2),
('Arquitectura de Computadoras', 8, 3),
('Seguridad en Redes', 6, 4),
('Gestión de Bases de Datos', 10, 5);
GO

INSERT INTO especialidad (nombre, num_prof)
VALUES
('Ciencia de Datos', 1),
('Desarrollo Web', 2),
('Hardware y Arquitectura', 3),
('Ciberseguridad', 4),
('Administración de Información', 5);
GO

```

## Diagrama 2 Escuela
![Diagrama 2-Escuela](/image/ConstruccionBD/02_escuela_imagen.jpeg)