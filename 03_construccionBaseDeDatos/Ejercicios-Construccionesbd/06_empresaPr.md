```sql
CREATE DATABASE EmpresaProyectosDB;
GO

USE EmpresaProyectosDB;
GO


CREATE TABLE department (
    number INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_department
    PRIMARY KEY,

    name VARCHAR(100) NOT NULL
    CONSTRAINT uq_department_name
    UNIQUE,

    manager VARCHAR(15) NULL
    CONSTRAINT uq_department_manager
    UNIQUE,

    start_date DATE NOT NULL
);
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

    dept_number INT NOT NULL
    CONSTRAINT fk_employee_department
    REFERENCES department (number)
);
GO


ALTER TABLE department
ADD CONSTRAINT fk_department_manager
FOREIGN KEY (manager)
REFERENCES employee (ssn);
GO


CREATE TABLE locations (
    id_location INT NOT NULL,

    dept_number INT NOT NULL
    CONSTRAINT fk_locations_department
    REFERENCES department (number),

    location VARCHAR(100) NOT NULL,

    CONSTRAINT pk_locations
    PRIMARY KEY (id_location, dept_number)
);
GO


CREATE TABLE projects (
    number INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_projects
    PRIMARY KEY,

    name VARCHAR(100) NOT NULL,

    location VARCHAR(100) NOT NULL,

    dept_number INT NOT NULL
    CONSTRAINT fk_projects_department
    REFERENCES department (number)
);
GO


CREATE TABLE dependent (
    id_dependent INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_dependent
    PRIMARY KEY,

    ssn VARCHAR(15) NOT NULL
    CONSTRAINT fk_dependent_employee
    REFERENCES employee (ssn),

    name VARCHAR(100) NOT NULL,

    sex CHAR(1) NOT NULL
    CONSTRAINT ck_dependent_sex
    CHECK (sex IN ('M', 'F')),

    relationship VARCHAR(50) NOT NULL,

    birth_date DATE NOT NULL
);
GO


CREATE TABLE works_on (
    ssn VARCHAR(15) NOT NULL
    CONSTRAINT fk_works_on_employee
    REFERENCES employee (ssn),

    project_number INT NOT NULL
    CONSTRAINT fk_works_on_project
    REFERENCES projects (number),

    hours DECIMAL(5,2) NOT NULL
    CONSTRAINT ck_works_on_hours
    CHECK (hours > 0),

    CONSTRAINT pk_works_on
    PRIMARY KEY (ssn, project_number)
);
GO


INSERT INTO department (name, manager, start_date)
VALUES
('Innovación Tecnológica', NULL, '2025-04-10'),
('Marketing Digital', NULL, '2025-05-15'),
('Finanzas Corporativas', NULL, '2025-06-01');

GO

INSERT INTO employee (ssn, first_name, last_name, address, birth_date, salary, sex, dept_number)
VALUES
('201', 'Roberto', 'Salinas', 'Tulancingo, Hidalgo', '1987-03-22', 30000.00, 'M', 1),
('202', 'Fernanda', 'López', 'Tula de Allende, Hidalgo', '1990-08-14', 28500.00, 'F', 2),
('203', 'Miguel', 'Ruiz', 'Tepeji del Río, Hidalgo', '1985-12-05', 32000.00, 'M', 3),
('204', 'Paola', 'Ramírez', 'Pachuca de Soto, Hidalgo', '1992-01-19', 21000.00, 'F', 1),
('205', 'Claudia', 'Morales', 'Ixmiquilpan, Hidalgo', '1996-04-07', 19500.00, 'F', 2),
('206', 'Jorge', 'Martínez', 'Mineral de la Reforma, Hidalgo', '1998-09-30', 18000.00, 'M', 3);

GO
```

## Diagrama 6 EmpresaProyectosDB
![Diagrama 6-EmpresaProyectosDB](/image/ConstruccionBD/06_empresaPr_imagen.jpeg)