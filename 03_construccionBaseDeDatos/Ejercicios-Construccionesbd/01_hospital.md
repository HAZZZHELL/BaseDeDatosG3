```sql
CREATE DATABASE Hospital;
USE Hospital;

CREATE TABLE paciente (
    num_paciente INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_paciente
    PRIMARY KEY,

    nombre VARCHAR(50) NOT NULL,

    apellido1 VARCHAR(50) NOT NULL,

    apellido2 VARCHAR(50) NULL,

    fecha_nacimiento DATE NOT NULL
);
GO

CREATE TABLE expediente (
    num_expediente INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_expediente
    PRIMARY KEY,

    fecha_apertura DATE NOT NULL,

    tipo_sangre VARCHAR(5) NOT NULL,

    id_paciente INT NOT NULL
    CONSTRAINT uq_expediente_id_paciente

    UNIQUE
    CONSTRAINT fk_expediente_paciente
    REFERENCES paciente (num_paciente)
);
GO

INSERT INTO paciente (nombre, apellido1, apellido2, fecha_nacimiento)
VALUES
('Gabriela', 'Castillo', 'Ruiz', '2001-04-15'),
('Emilio', 'Fernández', 'Santos', '1998-12-20'),
('Verónica', 'López', 'Martínez', '2002-07-09'),
('Tomás', 'García', NULL, '1999-02-28'),
('Alejandra', 'Morales', 'Pineda', '2000-10-11');
GO



INSERT INTO expediente (fecha_apertura, tipo_sangre, id_paciente)
VALUES
('2026-09-01', 'O+', 1),
('2026-09-01', 'A-', 2),
('2026-09-02', 'B-', 3),
('2026-09-02', 'AB-', 4),
('2026-09-03', 'O-', 5);
GO
```

## Diagrama 1 Hospital
![Diagrama 1-Hospital](/image/ConstruccionBD/01_hospital_imagen.jpeg)