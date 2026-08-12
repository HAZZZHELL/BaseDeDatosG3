```sql
CREATE DATABASE Escuela;
GO

USE Escuela;
GO

CREATE TABLE alumno (
    id_alumno INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_alumno
    PRIMARY KEY,

    matricula VARCHAR(10) NOT NULL
    CONSTRAINT uq_alumno_matricula
    UNIQUE,

    nombre VARCHAR(100) NOT NULL,

    apellido1 VARCHAR(50) NOT NULL,

    apellido2 VARCHAR(50) NULL,

    semestre INT NOT NULL
    CONSTRAINT ck_alumno_semestre
    CHECK (semestre BETWEEN 1 AND 12)
);
GO

CREATE TABLE materia (
    id_materia INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_materia
    PRIMARY KEY,

    nombre_materia VARCHAR(100) NOT NULL,

    creditos INT NOT NULL
    CONSTRAINT ck_materia_creditos
    CHECK (creditos > 0)
);
GO


CREATE TABLE inscribe (
    id_materia INT NOT NULL
    CONSTRAINT fk_inscribe_materia
    REFERENCES materia(id_materia),

    id_alumno INT NOT NULL
    CONSTRAINT fk_inscribe_alumno
    REFERENCES alumno(id_alumno),

    fecha_inscripcion DATE NOT NULL,

    calificacion DECIMAL(5,2) NULL
    CONSTRAINT ck_inscribe_calificacion
    CHECK (calificacion BETWEEN 0 AND 10 OR calificacion IS NULL),

    CONSTRAINT pk_inscribe
    PRIMARY KEY (id_materia, id_alumno)
);
GO

INSERT INTO alumno (matricula, nombre, apellido1, apellido2, semestre)
VALUES
('20242001', 'Paola', 'Ramírez', 'Gómez', 1),
('20242002', 'Karla', 'Martínez', 'Pineda', 2),
('20242003', 'Ana', 'Hernández', 'Torres', 3),
('20242004', 'Roberto', 'López', NULL, 4),
('20242005', 'Isabella', 'Morales', 'Santos', 5);
GO

INSERT INTO materia (nombre_materia, creditos)
VALUES
('Bases de Datos', 9),
('Programación Orientada a Objetos', 8),
('Redes de Computadoras', 7),
('Matemáticas Discretas', 6),
('Administración de Sistemas', 10);
GO

INSERT INTO inscribe (id_materia, id_alumno, fecha_inscripcion, calificacion)
VALUES
(1, 1, '2026-09-05', 8.90),
(2, 1, '2026-09-05', 9.20),
(3, 2, '2026-09-06', 7.50),
(4, 3, '2026-09-06', 8.30),
(5, 4, '2026-09-07', NULL),
(1, 5, '2026-09-07', 9.70);
GO
```
## Diagrama 3 Escuela
![Diagrama 3-Escuela](/image/ConstruccionBD/03_alumnos_imagen.jpeg)