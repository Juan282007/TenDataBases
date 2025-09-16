-- ================== CREACIÓN BASE DE DATOS ==================
CREATE DATABASE Facturacion;
GO
USE Facturacion;
GO

-- ================== PROCEDIMIENTO PARA CREAR TODA LA BD ==================
CREATE PROCEDURE CrearBaseDeDatosFacturacion
AS
BEGIN
    -- Eliminar tablas si existen (orden inverso a relaciones)
    IF OBJECT_ID('Factura_Servicio', 'U') IS NOT NULL DROP TABLE Factura_Servicio;
    IF OBJECT_ID('Empleado_Cliente', 'U') IS NOT NULL DROP TABLE Empleado_Cliente;
    IF OBJECT_ID('Factura', 'U') IS NOT NULL DROP TABLE Factura;
    IF OBJECT_ID('Medidor', 'U') IS NOT NULL DROP TABLE Medidor;
    IF OBJECT_ID('Cliente', 'U') IS NOT NULL DROP TABLE Cliente;
    IF OBJECT_ID('Empleado', 'U') IS NOT NULL DROP TABLE Empleado;
    IF OBJECT_ID('Servicio', 'U') IS NOT NULL DROP TABLE Servicio;
    END;
    GO
    -- Tabla Cliente
    CREATE TABLE Cliente (
        id_cliente INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100) NOT NULL,
        correo VARCHAR(100),
        telefono VARCHAR(20),
        direccion VARCHAR(150)
    );

    -- Tabla Empleado
    CREATE TABLE Empleado (
        id_empleado INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100) NOT NULL,
        cargo VARCHAR(100),
        correo VARCHAR(100)
    );

    -- Tabla Servicio (unidad_medida al final)
    CREATE TABLE Servicio (
        id_servicio INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100) NOT NULL,
        tarifa DECIMAL(10,2) NOT NULL,
        unidad_medida VARCHAR(50) NOT NULL
    );

    -- Tabla Medidor
    CREATE TABLE Medidor (
        id_medidor INT PRIMARY KEY IDENTITY(1,1),
        codigo VARCHAR(50) NOT NULL,
        tipo VARCHAR(50),
        ubicacion VARCHAR(150),
        id_cliente INT FOREIGN KEY REFERENCES Cliente(id_cliente)
    );

    -- Tabla Factura
    CREATE TABLE Factura (
        id_factura INT PRIMARY KEY IDENTITY(1,1),
        fecha_emision DATE NOT NULL,
        fecha_vencimiento DATE NOT NULL,
        total_pagos DECIMAL(10,2),
        id_cliente INT FOREIGN KEY REFERENCES Cliente(id_cliente)
    );

    -- Relación Factura - Servicio (muchos a muchos)
    CREATE TABLE Factura_Servicio (
        id_factura INT FOREIGN KEY REFERENCES Factura(id_factura),
        id_servicio INT FOREIGN KEY REFERENCES Servicio(id_servicio),
        consumo DECIMAL(10,2),
        subtotal DECIMAL(10,2),
        PRIMARY KEY(id_factura, id_servicio)
    );

    -- Relación Empleado - Cliente
    CREATE TABLE Empleado_Cliente (
        id_empleado INT FOREIGN KEY REFERENCES Empleado(id_empleado),
        id_cliente INT FOREIGN KEY REFERENCES Cliente(id_cliente),
        funcion VARCHAR(100),
        PRIMARY KEY(id_empleado, id_cliente)
    );

    -- ================== INSERTAR DATOS ==================

    -- Clientes
    INSERT INTO Cliente (nombre, correo, telefono, direccion) VALUES
    ('Cliente1','c1@mail.com','3001111111','Direccion 1'),
    ('Cliente2','c2@mail.com','3002222222','Direccion 2'),
    ('Cliente3','c3@mail.com','3003333333','Direccion 3'),
    ('Cliente4','c4@mail.com','3004444444','Direccion 4'),
    ('Cliente5','c5@mail.com','3005555555','Direccion 5'),
    ('Cliente6','c6@mail.com','3006666666','Direccion 6'),
    ('Cliente7','c7@mail.com','3007777777','Direccion 7'),
    ('Cliente8','c8@mail.com','3008888888','Direccion 8'),
    ('Cliente9','c9@mail.com','3009999999','Direccion 9'),
    ('Cliente10','c10@mail.com','3010000000','Direccion 10');

    -- Empleados
    INSERT INTO Empleado (nombre, cargo, correo) VALUES
    ('Empleado1','Cargo1','e1@mail.com'),
    ('Empleado2','Cargo2','e2@mail.com'),
    ('Empleado3','Cargo3','e3@mail.com'),
    ('Empleado4','Cargo4','e4@mail.com'),
    ('Empleado5','Cargo5','e5@mail.com'),
    ('Empleado6','Cargo6','e6@mail.com'),
    ('Empleado7','Cargo7','e7@mail.com'),
    ('Empleado8','Cargo8','e8@mail.com'),
    ('Empleado9','Cargo9','e9@mail.com'),
    ('Empleado10','Cargo10','e10@mail.com');

    -- Servicios (con unidad_medida al final)
    INSERT INTO Servicio (nombre, tarifa, unidad_medida) VALUES
    ('Agua',1000.00,'m3'),
    ('Luz',1500.00,'kWh'),
    ('Gas',1200.00,'m3'),
    ('Internet',800.00,'GB'),
    ('Teléfono',500.00,'minutos'),
    ('Cable',700.00,'canales'),
    ('Aseo',300.00,'servicio'),
    ('Alcantarillado',400.00,'m3'),
    ('Energía Solar',2000.00,'kWh'),
    ('Otro',100.00,'unidad');

    -- Medidores
    INSERT INTO Medidor (codigo, tipo, ubicacion, id_cliente) VALUES
    ('M001','Agua','Casa 1',1),
    ('M002','Luz','Casa 2',2),
    ('M003','Gas','Casa 3',3),
    ('M004','Agua','Casa 4',4),
    ('M005','Luz','Casa 5',5),
    ('M006','Gas','Casa 6',6),
    ('M007','Agua','Casa 7',7),
    ('M008','Luz','Casa 8',8),
    ('M009','Gas','Casa 9',9),
    ('M010','Agua','Casa 10',10);

    -- Facturas
    INSERT INTO Factura (fecha_emision, fecha_vencimiento, total_pagos, id_cliente) VALUES
    ('2025-09-01','2025-09-10',2000.00,1),
    ('2025-09-02','2025-09-11',3000.00,2),
    ('2025-09-03','2025-09-12',1500.00,3),
    ('2025-09-04','2025-09-13',1800.00,4),
    ('2025-09-05','2025-09-14',2200.00,5),
    ('2025-09-06','2025-09-15',2500.00,6),
    ('2025-09-07','2025-09-16',1000.00,7),
    ('2025-09-08','2025-09-17',2700.00,8),
    ('2025-09-09','2025-09-18',3000.00,9),
    ('2025-09-10','2025-09-19',3500.00,10);

    -- Factura_Servicio
    INSERT INTO Factura_Servicio (id_factura,id_servicio,consumo,subtotal) VALUES
    (1,1,10,10000),
    (2,2,20,30000),
    (3,3,15,18000),
    (4,4,5,4000),
    (5,5,10,5000),
    (6,6,8,5600),
    (7,7,12,3600),
    (8,8,14,5600),
    (9,9,6,12000),
    (10,10,25,2500);

    -- Empleado_Cliente
    INSERT INTO Empleado_Cliente (id_empleado,id_cliente,funcion) VALUES
    (1,1,'Gestión'),
    (2,2,'Atención'),
    (3,3,'Cobro'),
    (4,4,'Soporte'),
    (5,5,'Instalación'),
    (6,6,'Revisión'),
    (7,7,'Cobro'),
    (8,8,'Gestión'),
    (9,9,'Atención'),
    (10,10,'Revisión');

    -- ================== CONSULTAS DE VERIFICACIÓN ==================
    SELECT * FROM Cliente;
    SELECT * FROM Empleado;
    SELECT * FROM Servicio;
    SELECT * FROM Medidor;
    SELECT * FROM Factura;
    SELECT * FROM Factura_Servicio;
    SELECT * FROM Empleado_Cliente;
END;
GO

-- ================== EJECUTAR EL PROCEDIMIENTO ==================
EXEC CrearBaseDeDatosFacturacion;
GO

-- ================== CREACIÓN DE VISTAS ==================

-- Vista 1: Facturas y su cliente
CREATE VIEW Vista_Facturas_Clientes AS
SELECT f.id_factura, f.fecha_emision, f.total_pagos, c.nombre AS Cliente
FROM Factura f
INNER JOIN Cliente c ON f.id_cliente = c.id_cliente;

-- Vista 2: Facturas y sus servicios (incluye unidad_medida)
CREATE VIEW Vista_Facturas_Servicios AS
SELECT f.id_factura, c.nombre AS Cliente, s.nombre AS Servicio, s.unidad_medida,
       fs.consumo, fs.subtotal
FROM Factura f
INNER JOIN Cliente c ON f.id_cliente = c.id_cliente
INNER JOIN Factura_Servicio fs ON f.id_factura = fs.id_factura
INNER JOIN Servicio s ON fs.id_servicio = s.id_servicio;

-- Vista 3: Relación empleados - clientes
CREATE VIEW Vista_Empleado_Cliente AS
SELECT e.nombre AS Empleado, c.nombre AS Cliente, ec.funcion
FROM Empleado e
INNER JOIN Empleado_Cliente ec ON e.id_empleado = ec.id_empleado
INNER JOIN Cliente c ON ec.id_cliente = c.id_cliente;

-- Vista 4: Total facturado por cliente
CREATE VIEW Vista_TotalPorCliente AS
SELECT c.nombre AS Cliente, SUM(f.total_pagos) AS Total_Facturado
FROM Cliente c
LEFT JOIN Factura f ON c.id_cliente = f.id_cliente
GROUP BY c.nombre;

-- Vista 5: Total facturado por servicio (incluye unidad_medida)
CREATE VIEW Vista_TotalPorServicio AS
SELECT s.nombre AS Servicio, s.unidad_medida,
       SUM(fs.subtotal) AS Total_Servicio
FROM Servicio s
LEFT JOIN Factura_Servicio fs ON s.id_servicio = fs.id_servicio
GROUP BY s.nombre, s.unidad_medida;

-- ================== CONSULTAR VISTAS ==================
SELECT * FROM Vista_Facturas_Clientes;
SELECT * FROM Vista_Facturas_Servicios;
SELECT * FROM Vista_Empleado_Cliente;
SELECT * FROM Vista_TotalPorCliente;
SELECT * FROM Vista_TotalPorServicio;