```sql
CREATE DATABASE EmpresaDB;
GO

USE EmpresaDB;
GO


CREATE TABLE employee (
    ssn VARCHAR(15) NOT NULL
    CONSTRAINT pk_employee
    PRIMARY KEY,

    first_name VARCHAR(50) NOT NULL,

    last_name VARCHAR(50) NOT NULL,

    address VARCHAR(150) NOT NULL,

    birth_date DATE NOT NULL,

    salary DECIMAL(10,2) NOT NULL
    CONSTRAINT ck_employee_salary
    CHECK (salary > 0),

    sex CHAR(1) NOT NULL
    CONSTRAINT ck_employee_sex
    CHECK (sex IN ('M', 'F')),

    jefe VARCHAR(15) NULL
    CONSTRAINT fk_employee_jefe
    REFERENCES employee (ssn),

    dno INT NOT NULL
);
GO


CREATE TABLE department (
    number INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_department
    PRIMARY KEY,

    name VARCHAR(100) NOT NULL
    CONSTRAINT uq_department_name
    UNIQUE,

    manager VARCHAR(15) NOT NULL
    CONSTRAINT uq_department_manager
    UNIQUE,

    start_date DATE NOT NULL
);
GO


CREATE TABLE locations (
    num_location INT NOT NULL,

    number_dep INT NOT NULL
    CONSTRAINT fk_locations_department
    REFERENCES department (number),

    location VARCHAR(100) NOT NULL,

    CONSTRAINT pk_locations
    PRIMARY KEY (num_location, number_dep)
);
GO


CREATE TABLE projects (
    number INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_projects
    PRIMARY KEY,

    name VARCHAR(100) NOT NULL,

    location VARCHAR(100) NOT NULL,

    number_dsp INT NOT NULL
    CONSTRAINT fk_projects_department
    REFERENCES department (number)
);
GO


CREATE TABLE dependent (
    name VARCHAR(100) NOT NULL,

    ssn VARCHAR(15) NOT NULL
    CONSTRAINT fk_dependent_employee
    REFERENCES employee (ssn),

    sex CHAR(1) NOT NULL
    CONSTRAINT ck_dependent_sex
    CHECK (sex IN ('M', 'F')),

    relationship VARCHAR(50) NOT NULL,

    birth_date DATE NOT NULL,

    CONSTRAINT pk_dependent
    PRIMARY KEY (name, ssn)
);
GO

INSERT INTO employee (ssn, first_name, last_name, address, birth_date, salary, sex, jefe, dno)
VALUES
('EMP301', 'Claudia', 'Morales', 'Mineral de la Reforma, Hidalgo', '1992-12-28', 19000.00, 'F', NULL, 1),
('EMP302', 'Roberto', 'Salinas', 'Tulancingo, Hidalgo', '1986-05-10', 29500.00, 'M', NULL, 2),
('EMP303', 'Paola', 'Ramírez', 'Pachuca de Soto, Hidalgo', '1996-10-05', 18500.00, 'F', 'EMP301', 1),
('EMP304', 'Miguel', 'Ruiz', 'Tepeji del Río, Hidalgo', '1994-03-15', 17000.00, 'M', 'EMP302', 2),
('EMP305', 'Alejandro', 'Gómez', 'Ixmiquilpan, Hidalgo', '1990-07-22', 20000.00, 'M', 'EMP301', 1);
GO
```

## Diagrama 5 Empresabd
![Diagrama 5-Empresabd](/image/ConstruccionBD/05_empresa_imagen.jpeg)