```sql
CREATE DATABASE VentasDB;
GO

USE VentasDB;
GO

CREATE TABLE Category (
    CategoryId INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_category
    PRIMARY KEY,

    CategoryName VARCHAR(80) NOT NULL
    CONSTRAINT uq_category_name
    UNIQUE,

    Description VARCHAR(200) NULL
);
GO

CREATE TABLE Supplier (
    SupplierId INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_supplier
    PRIMARY KEY,

    CompanyName VARCHAR(100) NOT NULL
    CONSTRAINT uq_supplier_company_name
    UNIQUE,

    Contact VARCHAR(100) NOT NULL,

    Address VARCHAR(150) NOT NULL,

    City VARCHAR(80) NOT NULL,

    Region VARCHAR(80) NULL,

    Fax VARCHAR(20) NULL
);
GO

CREATE TABLE Shipper (
    ShipperId INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_shipper
    PRIMARY KEY,

    CompanyName VARCHAR(100) NOT NULL
    CONSTRAINT uq_shipper_company_name
    UNIQUE,

    Phone VARCHAR(20) NOT NULL
    CONSTRAINT uq_shipper_phone
    UNIQUE
);
GO

CREATE TABLE Entity (
    AddressId INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_entity
    PRIMARY KEY,

    PostalCode VARCHAR(10) NOT NULL,

    AddressLine1 VARCHAR(150) NOT NULL,

    AddressLine2 VARCHAR(150) NULL
);
GO

CREATE TABLE Customer (
    CustomerId INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_customer
    PRIMARY KEY,

    CompanyName VARCHAR(100) NOT NULL
    CONSTRAINT uq_customer_company_name
    UNIQUE,

    Contact VARCHAR(100) NOT NULL,

    City VARCHAR(80) NOT NULL,

    Region VARCHAR(80) NULL,

    AddressId INT NOT NULL
    CONSTRAINT fk_customer_entity
    REFERENCES Entity (AddressId)
);
GO

CREATE TABLE Employee (
    EmployeeId INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_employee
    PRIMARY KEY,

    FirstName VARCHAR(50) NOT NULL,

    LastName VARCHAR(50) NOT NULL,

    Address VARCHAR(150) NOT NULL,

    ReportsTo INT NULL
    CONSTRAINT fk_employee_reports_to
    REFERENCES Employee (EmployeeId)
);
GO

CREATE TABLE Product (
    ProductId INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_product
    PRIMARY KEY,

    ProductName VARCHAR(100) NOT NULL
    CONSTRAINT uq_product_name
    UNIQUE,

    QuantityPerUnit VARCHAR(50) NOT NULL,

    UnitPrice DECIMAL(10,2) NOT NULL
    CONSTRAINT ck_product_unit_price
    CHECK (UnitPrice > 0),

    UnitsInStock INT NOT NULL
    CONSTRAINT ck_product_units_in_stock
    CHECK (UnitsInStock >= 0),

    CategoryId INT NOT NULL
    CONSTRAINT fk_product_category
    REFERENCES Category (CategoryId),

    SupplierId INT NOT NULL
    CONSTRAINT fk_product_supplier
    REFERENCES Supplier (SupplierId)
);
GO

CREATE TABLE Orders (
    OrderId INT IDENTITY(1,1) NOT NULL
    CONSTRAINT pk_orders
    PRIMARY KEY,

    OrderDate DATE NOT NULL,

    RequiredDate DATE NOT NULL,

    CustomerId INT NOT NULL
    CONSTRAINT fk_orders_customer
    REFERENCES Customer (CustomerId),

    EmployeeId INT NOT NULL
    CONSTRAINT fk_orders_employee
    REFERENCES Employee (EmployeeId),

    ShipperId INT NOT NULL
    CONSTRAINT fk_orders_shipper
    REFERENCES Shipper (ShipperId),

    CONSTRAINT ck_orders_required_date
    CHECK (RequiredDate >= OrderDate)
);
GO

CREATE TABLE Details (
    ProductId INT NOT NULL
    CONSTRAINT fk_details_product
    REFERENCES Product (ProductId),

    OrderId INT NOT NULL
    CONSTRAINT fk_details_orders
    REFERENCES Orders (OrderId),

    Quantity INT NOT NULL
    CONSTRAINT ck_details_quantity
    CHECK (Quantity > 0),

    UnitPrice DECIMAL(10,2) NOT NULL
    CONSTRAINT ck_details_unit_price
    CHECK (UnitPrice > 0),

    Discount DECIMAL(5,2) NOT NULL CONSTRAINT df_details_discount DEFAULT 0
    CONSTRAINT ck_details_discount
    CHECK (Discount BETWEEN 0 AND 100),

    CONSTRAINT pk_details
    PRIMARY KEY (ProductId, OrderId)
);
GO

INSERT INTO Category (CategoryName, Description)
VALUES
('Deportes', 'Artículos para entrenamiento y juego'),
('Tecnología', 'Accesorios y dispositivos electrónicos'),
('Cocina', 'Utensilios y electrodomésticos'),
('Jardinería', 'Herramientas y productos para cultivo');
GO

INSERT INTO Supplier (CompanyName, Contact, Address, City, Region, Fax)
VALUES
('Distribuidora Hidalgo', 'Laura Jiménez', 'Av. Revolución 210', 'Tulancingo', 'Hidalgo', '7756006001'),
('Proveedora Central', 'Andrés Torres', 'Calle Juárez 18', 'Tula de Allende', 'Hidalgo', '7757007002'),
('Comercial Sierra Baja', 'Paola Ruiz', 'Calle Hidalgo 90', 'Tepeji del Río', 'Hidalgo', NULL);
GO

INSERT INTO Shipper (CompanyName, Phone)
VALUES
('Transporte Express', '7751112233'),
('Mensajería Rápida', '7752223344'),
('Carga Confiable', '7753334455');
GO

INSERT INTO Entity (PostalCode, AddressLine1, AddressLine2)
VALUES
('43600', 'Av. Hidalgo 300', 'Colonia Centro'),
('42855', 'Calle Benito Juárez 20', NULL),
('42975', 'Boulevard Reforma 150', 'Local 8'),
('42835', 'Calle Morelos 45', 'Colonia La Palma');
GO

INSERT INTO Customer (CompanyName, Contact, City, Region, AddressId)
VALUES
('Supermercado La Estrella', 'Pedro Gómez', 'Tulancingo', 'Hidalgo', 1),
('Tienda El Sol', 'Mariana Díaz', 'Tula de Allende', 'Hidalgo', 2),
('Mercado Reforma', 'Jorge Sánchez', 'Tepeji del Río', 'Hidalgo', 3),
('Servicios Integrales', 'Patricia Morales', 'Atotonilco de Tula', 'Hidalgo', 4);
GO

INSERT INTO Employee (FirstName, LastName, Address, ReportsTo)
VALUES
('Alejandro', 'Ramírez', 'Tulancingo, Hidalgo', NULL),
('Fernanda', 'López', 'Tula de Allende, Hidalgo', 1),
('Ricardo', 'González', 'Tepeji del Río, Hidalgo', 1),
('Valeria', 'Martínez', 'Atotonilco de Tula, Hidalgo', 2);
GO

INSERT INTO Product (ProductName, QuantityPerUnit, UnitPrice, UnitsInStock, CategoryId, SupplierId)
VALUES
('Balón de fútbol', 'Caja de 6 piezas', 250.00, 40, 1, 1),
('Raqueta de tenis', 'Paquete de 2 piezas', 480.00, 15, 1, 1),
('Laptop básica', 'Caja de 1 unidad', 8500.00, 10, 2, 2),
('Mouse inalámbrico', 'Paquete de 5 piezas', 320.00, 25, 2, 2),
('Sartén antiadherente', 'Caja de 4 piezas', 600.00, 30, 3, 3),
('Batidora eléctrica', 'Caja de 2 unidades', 1200.00, 12, 3, 3),
('Tierra para macetas', 'Saco de 20 kg', 150.00, 50, 4, 1),
('Regadera metálica', 'Caja de 3 piezas', 450.00, 18, 4, 1);
GO

INSERT INTO Orders (OrderDate, RequiredDate, CustomerId, EmployeeId, ShipperId)
VALUES
('2026-09-01', '2026-09-05', 1, 2, 1),
('2026-09-02', '2026-09-06', 2, 3, 2),
('2026-09-03', '2026-09-07', 3, 2, 1),
('2026-09-04', '2026-09-08', 4, 4, 3),
('2026-09-05', '2026-09-09', 1, 3, 2);
GO

```

## Diagrama 9 Ventasbd
![Diagrama 9-Ventasbd](/image/ConstruccionBD/09_ventas_imagen.jpeg)