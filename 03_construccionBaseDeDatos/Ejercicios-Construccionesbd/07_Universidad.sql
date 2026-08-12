CREATE DATABASE UniversidadDB;
GO

USE UniversidadDB;
GO

CREATE TABLE Alumno (
    Matricula VARCHAR(10) NOT NULL
    CONSTRAINT pk_alumno
    PRIMARY KEY,

    Nombre VARCHAR(50) NOT NULL,

    Apellido1 VARCHAR(50) NOT NULL,

    Apellido2 VARCHAR(50) NOT NULL,

    Correo VARCHAR(100) NOT NULL
    CONSTRAINT uq_alumno_correo
    UNIQUE,

    FechaNaci DATE NOT NULL
    CONSTRAINT ck_alumno_fecha_nacimiento
    CHECK (FechaNaci <= CAST(GETDATE() AS DATE))
);
GO

CREATE TABLE Credencial (
    NumeroCredencial VARCHAR(20) NOT NULL
    CONSTRAINT pk_credencial
    PRIMARY KEY,

    FechaExp DATE NOT NULL,

    Vigencia DATE NOT NULL,

    Matricula VARCHAR(10) NOT NULL
    CONSTRAINT uq_credencial_matricula
    UNIQUE
    CONSTRAINT fk_credencial_alumno
    REFERENCES Alumno (Matricula),

    CONSTRAINT ck_credencial_vigencia
    CHECK (Vigencia > FechaExp)
);
GO

CREATE TABLE Telefono (
    ClaveTel INT NOT NULL,

    Matricula VARCHAR(10) NOT NULL
    CONSTRAINT fk_telefono_alumno
    REFERENCES Alumno (Matricula),

    Telefono VARCHAR(15) NOT NULL
    CONSTRAINT uq_telefono_numero
    UNIQUE,

    CONSTRAINT pk_telefono
    PRIMARY KEY (ClaveTel, Matricula)
);
GO

CREATE TABLE Departamento (
    NumDep INT NOT NULL
    CONSTRAINT pk_departamento
    PRIMARY KEY,

    NombreDep VARCHAR(80) NOT NULL
    CONSTRAINT uq_departamento_nombre
    UNIQUE,

    Edificio VARCHAR(50) NOT NULL
);
GO

CREATE TABLE Profesor (
    NumProf INT NOT NULL
    CONSTRAINT pk_profesor
    PRIMARY KEY,

    Nombre VARCHAR(50) NOT NULL,

    Apellido1 VARCHAR(50) NOT NULL,

    Apellido2 VARCHAR(50) NOT NULL,

    NumDep INT NOT NULL
    CONSTRAINT fk_profesor_departamento
    REFERENCES Departamento (NumDep)
);
GO

CREATE TABLE Materia (
    ClaveMateria VARCHAR(10) NOT NULL
    CONSTRAINT pk_materia
    PRIMARY KEY,

    NombreMat VARCHAR(80) NOT NULL,

    Creditos INT NOT NULL
    CONSTRAINT ck_materia_creditos
    CHECK (Creditos > 0),

    NumProf INT NOT NULL
    CONSTRAINT fk_materia_profesor
    REFERENCES Profesor (NumProf)
);
GO

CREATE TABLE Cursa (
    Matricula VARCHAR(10) NOT NULL
    CONSTRAINT fk_cursa_alumno
    REFERENCES Alumno (Matricula),

    ClaveMat VARCHAR(10) NOT NULL
    CONSTRAINT fk_cursa_materia
    REFERENCES Materia (ClaveMateria),

    FechaInscrip DATE NOT NULL,

    Calif DECIMAL(4,2) NULL
    CONSTRAINT ck_cursa_calificacion
    CHECK (Calif BETWEEN 0 AND 10 OR Calif IS NULL),

    CONSTRAINT pk_cursa
    PRIMARY KEY (Matricula, ClaveMat)
);
GO

CREATE TABLE Proyecto (
    NumProy INT NOT NULL
    CONSTRAINT pk_proyecto
    PRIMARY KEY,

    Nombre VARCHAR(100) NOT NULL,

    Presupuesto DECIMAL(12,2) NOT NULL
    CONSTRAINT ck_proyecto_presupuesto
    CHECK (Presupuesto > 0),

    NumDep INT NOT NULL
    CONSTRAINT fk_proyecto_departamento
    REFERENCES Departamento (NumDep)
);
GO

CREATE TABLE Participa (
    NumProf INT NOT NULL
    CONSTRAINT fk_participa_profesor
    REFERENCES Profesor (NumProf),

    NumProy INT NOT NULL
    CONSTRAINT fk_participa_proyecto
    REFERENCES Proyecto (NumProy),

    FechaInicio DATE NOT NULL,

    Rol VARCHAR(50) NOT NULL,

    CONSTRAINT pk_participa
    PRIMARY KEY (NumProf, NumProy)
);
GO

CREATE TABLE Dependiente (
    NombreDep VARCHAR(80) NOT NULL,

    NumProf INT NOT NULL
    CONSTRAINT fk_dependiente_profesor
    REFERENCES Profesor (NumProf),

    FechaNaci DATE NOT NULL
    CONSTRAINT ck_dependiente_fecha_nacimiento
    CHECK (FechaNaci <= CAST(GETDATE() AS DATE)),

    Parentesco VARCHAR(30) NOT NULL,

    CONSTRAINT pk_dependiente
    PRIMARY KEY (NombreDep, NumProf)
);
GO

CREATE DATABASE UniversidadDB;
GO

USE UniversidadDB;
GO

CREATE TABLE Alumno (
    Matricula VARCHAR(10) NOT NULL
    CONSTRAINT pk_alumno
    PRIMARY KEY,

    Nombre VARCHAR(50) NOT NULL,

    Apellido1 VARCHAR(50) NOT NULL,

    Apellido2 VARCHAR(50) NOT NULL,

    Correo VARCHAR(100) NOT NULL
    CONSTRAINT uq_alumno_correo
    UNIQUE,

    FechaNaci DATE NOT NULL
    CONSTRAINT ck_alumno_fecha_nacimiento
    CHECK (FechaNaci <= CAST(GETDATE() AS DATE))
);
GO

CREATE TABLE Credencial (
    NumeroCredencial VARCHAR(20) NOT NULL
    CONSTRAINT pk_credencial
    PRIMARY KEY,

    FechaExp DATE NOT NULL,

    Vigencia DATE NOT NULL,

    Matricula VARCHAR(10) NOT NULL
    CONSTRAINT uq_credencial_matricula
    UNIQUE
    CONSTRAINT fk_credencial_alumno
    REFERENCES Alumno (Matricula),

    CONSTRAINT ck_credencial_vigencia
    CHECK (Vigencia > FechaExp)
);
GO

CREATE TABLE Telefono (
    ClaveTel INT NOT NULL,

    Matricula VARCHAR(10) NOT NULL
    CONSTRAINT fk_telefono_alumno
    REFERENCES Alumno (Matricula),

    Telefono VARCHAR(15) NOT NULL
    CONSTRAINT uq_telefono_numero
    UNIQUE,

    CONSTRAINT pk_telefono
    PRIMARY KEY (ClaveTel, Matricula)
);
GO

CREATE TABLE Departamento (
    NumDep INT NOT NULL
    CONSTRAINT pk_departamento
    PRIMARY KEY,

    NombreDep VARCHAR(80) NOT NULL
    CONSTRAINT uq_departamento_nombre
    UNIQUE,

    Edificio VARCHAR(50) NOT NULL
);
GO

CREATE TABLE Profesor (
    NumProf INT NOT NULL
    CONSTRAINT pk_profesor
    PRIMARY KEY,

    Nombre VARCHAR(50) NOT NULL,

    Apellido1 VARCHAR(50) NOT NULL,

    Apellido2 VARCHAR(50) NOT NULL,

    NumDep INT NOT NULL
    CONSTRAINT fk_profesor_departamento
    REFERENCES Departamento (NumDep)
);
GO

CREATE TABLE Materia (
    ClaveMateria VARCHAR(10) NOT NULL
    CONSTRAINT pk_materia
    PRIMARY KEY,

    NombreMat VARCHAR(80) NOT NULL,

    Creditos INT NOT NULL
    CONSTRAINT ck_materia_creditos
    CHECK (Creditos > 0),

    NumProf INT NOT NULL
    CONSTRAINT fk_materia_profesor
    REFERENCES Profesor (NumProf)
);
GO

CREATE TABLE Cursa (
    Matricula VARCHAR(10) NOT NULL
    CONSTRAINT fk_cursa_alumno
    REFERENCES Alumno (Matricula),

    ClaveMat VARCHAR(10) NOT NULL
    CONSTRAINT fk_cursa_materia
    REFERENCES Materia (ClaveMateria),

    FechaInscrip DATE NOT NULL,

    Calif DECIMAL(4,2) NULL
    CONSTRAINT ck_cursa_calificacion
    CHECK (Calif BETWEEN 0 AND 10 OR Calif IS NULL),

    CONSTRAINT pk_cursa
    PRIMARY KEY (Matricula, ClaveMat)
);
GO

CREATE TABLE Proyecto (
    NumProy INT NOT NULL
    CONSTRAINT pk_proyecto
    PRIMARY KEY,

    Nombre VARCHAR(100) NOT NULL,

    Presupuesto DECIMAL(12,2) NOT NULL
    CONSTRAINT ck_proyecto_presupuesto
    CHECK (Presupuesto > 0),

    NumDep INT NOT NULL
    CONSTRAINT fk_proyecto_departamento
    REFERENCES Departamento (NumDep)
);
GO

CREATE TABLE Participa (
    NumProf INT NOT NULL
    CONSTRAINT fk_participa_profesor
    REFERENCES Profesor (NumProf),

    NumProy INT NOT NULL
    CONSTRAINT fk_participa_proyecto
    REFERENCES Proyecto (NumProy),

    FechaInicio DATE NOT NULL,

    Rol VARCHAR(50) NOT NULL,

    CONSTRAINT pk_participa
    PRIMARY KEY (NumProf, NumProy)
);
GO

CREATE TABLE Dependiente (
    NombreDep VARCHAR(80) NOT NULL,

    NumProf INT NOT NULL
    CONSTRAINT fk_dependiente_profesor
    REFERENCES Profesor (NumProf),

    FechaNaci DATE NOT NULL
    CONSTRAINT ck_dependiente_fecha_nacimiento
    CHECK (FechaNaci <= CAST(GETDATE() AS DATE)),

    Parentesco VARCHAR(30) NOT NULL,

    CONSTRAINT pk_dependiente
    PRIMARY KEY (NombreDep, NumProf)
);
GO

INSERT INTO Alumno (Matricula, Nombre, Apellido1, Apellido2, Correo, FechaNaci)
VALUES

('20251001', 'Diego', 'Ortega', 'Rojas', 'diego.ortega@uttt.edu.mx', '2004-06-02'),
('20251002', 'Valeria', 'Navarro', 'Fuentes', 'valeria.navarro@uttt.edu.mx', '2003-12-11'),
('20251003', 'Eduardo', 'Cervantes', 'Mejía', 'eduardo.cervantes@uttt.edu.mx', '2004-03-07'),
('20251004', 'Renata', 'Salazar', 'Campos', 'renata.salazar@uttt.edu.mx', '2005-01-29'),
('20251005', 'Mateo', 'Mendoza', 'Castillo', 'mateo.mendoza@uttt.edu.mx', '2003-10-21');
GO

INSERT INTO Credencial (NumeroCredencial, FechaExp, Vigencia, Matricula)
VALUES

('CU-1001', '2025-02-05', '2028-02-05', '20251001'),
('CU-1002', '2025-02-05', '2028-02-05', '20251002'),
('CU-1003', '2025-02-06', '2028-02-06', '20251003'),
('CU-1004', '2025-02-06', '2028-02-06', '20251004'),
('CU-1005', '2025-02-07', '2028-02-07', '20251005');
GO

INSERT INTO Telefono (ClaveTel, Matricula, Telefono)
VALUES

(1, '20251001', '7731234567'),
(2, '20251001', '7731112233'),
(1, '20251002', '7732345678'),
(1, '20251003', '7733456789'),
(1, '20251004', '7734567890'),
(1, '20251005', '7735678901');
GO

INSERT INTO Departamento (NumDep, NombreDep, Edificio)
VALUES

(1, 'Desarrollo Digital', 'Edificio A'),
(2, 'Sistemas y Conectividad', 'Edificio B'),
(3, 'Gestión Empresarial', 'Edificio C');
GO

INSERT INTO Profesor (NumProf, Nombre, Apellido1, Apellido2, NumDep)
VALUES

(101, 'Héctor', 'Vega', 'Pineda', 1),
(102, 'Daniela', 'Fuentes', 'Acosta', 1),
(103, 'Emiliano', 'Mendoza', 'Valdés', 2),
(104, 'Gabriela', 'Castillo', 'Cruz', 2),
(105, 'Arturo', 'Rojas', 'Ibarra', 3);
GO

INSERT INTO Materia (ClaveMateria, NombreMat, Creditos, NumProf)
VALUES

('BD001', 'Diseño de Bases de Datos', 8, 101),
('POO001', 'Desarrollo Orientado a Objetos', 8, 102),
('RED001', 'Administración de Redes', 7, 103),
('SEG001', 'Protección de Sistemas', 7, 104),
('ADM001', 'Gestión Empresarial de Proyectos', 6, 105);
GO

INSERT INTO Cursa (Matricula, ClaveMat, FechaInscrip, Calif)
VALUES

('20251001', 'BD001', '2026-02-02', 9.50),
('20251001', 'POO001', '2026-02-02', 8.70),
('20251002', 'BD001', '2026-02-02', 9.20),
('20251002', 'RED001', '2026-02-03', 8.50),
('20251003', 'RED001', '2026-02-03', 7.80),
('20251003', 'SEG001', '2026-02-03', 9.00),
('20251004', 'POO001', '2026-02-04', NULL),
('20251004', 'ADM001', '2026-02-04', 8.60),
('20251005', 'SEG001', '2026-02-04', 9.80),
('20251005', 'ADM001', '2026-02-04', 9.10);
GO

INSERT INTO Proyecto (NumProy, Nombre, Presupuesto, NumDep)
VALUES

(201, 'Portal de Servicios Escolares', 150000.00, 1),
(202, 'Sistema de Rutas Estudiantiles', 95000.00, 1),
(203, 'Renovación de Infraestructura Digital', 250000.00, 2),
(204, 'Plataforma de Monitoreo de Red', 180000.00, 2),
(205, 'Panel de Gestión Institucional', 120000.00, 3);
GO

INSERT INTO Participa (NumProf, NumProy, FechaInicio, Rol)
VALUES

(101, 201, '2026-02-22', 'Líder del proyecto'),
(102, 201, '2026-02-22', 'Desarrolladora'),
(102, 202, '2026-03-08', 'Líder de desarrollo'),
(103, 203, '2026-03-22', 'Administrador de red'),
(104, 203, '2026-03-22', 'Especialista en seguridad'),
(104, 204, '2026-03-31', 'Líder de seguridad'),
(105, 205, '2026-04-22', 'Coordinador');
GO

INSERT INTO Dependiente (NombreDep, NumProf, FechaNaci, Parentesco)
VALUES

('Sofía Sánchez', 101, '2012-06-05', 'Hija'),
('Daniel Sánchez', 101, '2015-09-10', 'Hijo'),
('José Hernández', 102, '1985-10-10', 'Esposo'),
('Mariana Torres', 103, '2014-04-15', 'Hija'),
('Carlos Gómez', 104, '1984-07-18', 'Esposo'),
('Andrea López', 105, '2010-12-25', 'Hija');
GO