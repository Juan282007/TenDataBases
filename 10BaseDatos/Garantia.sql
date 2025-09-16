-- ================== CREACIÓN BASE DE DATOS ==================
CREATE DATABASE Garantia;
GO
USE Garantia;
GO

-- ================== PROCEDIMIENTO ==================
CREATE PROCEDURE CrearBaseDeDatosGarantia
AS
BEGIN
    -- Borrar tablas en orden inverso
    IF OBJECT_ID('Reclamo_Tecnico','U') IS NOT NULL DROP TABLE Reclamo_Tecnico;
    IF OBJECT_ID('Producto_Cliente','U') IS NOT NULL DROP TABLE Producto_Cliente;
    IF OBJECT_ID('Diagnostico','U') IS NOT NULL DROP TABLE Diagnostico;
    IF OBJECT_ID('Reclamo','U') IS NOT NULL DROP TABLE Reclamo;
    IF OBJECT_ID('Producto','U') IS NOT NULL DROP TABLE Producto;
    IF OBJECT_ID('Tecnico','U') IS NOT NULL DROP TABLE Tecnico;
    IF OBJECT_ID('Cliente','U') IS NOT NULL DROP TABLE Cliente;
    END;
    GO
   
    -- Cliente
    CREATE TABLE Cliente (
        id_cliente INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100),
        correo VARCHAR(100),
        telefono VARCHAR(20)
    );

    -- Producto
    CREATE TABLE Producto (
        id_producto INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100),
        marca VARCHAR(50),
        fecha_compra DATE
    );

    -- Reclamo
    CREATE TABLE Reclamo (
        id_reclamo INT PRIMARY KEY IDENTITY(1,1),
        id_cliente INT FOREIGN KEY REFERENCES Cliente(id_cliente),
        fecha_reclamo DATE,
        descripcion VARCHAR(200),
        estado VARCHAR(20)
    );

    -- Tecnico
    CREATE TABLE Tecnico (
        id_tecnico INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100),
        especialidad VARCHAR(50),
        correo VARCHAR(100)
    );

    -- Diagnostico
    CREATE TABLE Diagnostico (
        id_diagnostico INT PRIMARY KEY IDENTITY(1,1),
        id_tecnico INT FOREIGN KEY REFERENCES Tecnico(id_tecnico),
        resultado VARCHAR(100),
        fecha_diagnostico DATE
    );

    -- Producto_Cliente
    CREATE TABLE Producto_Cliente (
        id_producto INT FOREIGN KEY REFERENCES Producto(id_producto),
        id_cliente INT FOREIGN KEY REFERENCES Cliente(id_cliente),
        fecha_entrega DATE,
        PRIMARY KEY(id_producto,id_cliente)
    );

    -- Reclamo_Tecnico
    CREATE TABLE Reclamo_Tecnico (
        id_reclamo INT FOREIGN KEY REFERENCES Reclamo(id_reclamo),
        id_tecnico INT FOREIGN KEY REFERENCES Tecnico(id_tecnico),
        fecha_inspeccion DATE,
        PRIMARY KEY(id_reclamo,id_tecnico)
    );

    -- ================== INSERTAR DATOS ==================

    -- Clientes
    INSERT INTO Cliente(nombre,correo,telefono) VALUES
    ('Cliente1','cliente1@mail.com','3001111111'),
    ('Cliente2','cliente2@mail.com','3001111112'),
    ('Cliente3','cliente3@mail.com','3001111113'),
    ('Cliente4','cliente4@mail.com','3001111114'),
    ('Cliente5','cliente5@mail.com','3001111115'),
    ('Cliente6','cliente6@mail.com','3001111116'),
    ('Cliente7','cliente7@mail.com','3001111117'),
    ('Cliente8','cliente8@mail.com','3001111118'),
    ('Cliente9','cliente9@mail.com','3001111119'),
    ('Cliente10','cliente10@mail.com','3001111120');

    -- Productos
    INSERT INTO Producto(nombre,marca,fecha_compra) VALUES
    ('Producto1','Marca1','2025-01-01'),
    ('Producto2','Marca2','2025-01-02'),
    ('Producto3','Marca3','2025-01-03'),
    ('Producto4','Marca4','2025-01-04'),
    ('Producto5','Marca5','2025-01-05'),
    ('Producto6','Marca6','2025-01-06'),
    ('Producto7','Marca7','2025-01-07'),
    ('Producto8','Marca8','2025-01-08'),
    ('Producto9','Marca9','2025-01-09'),
    ('Producto10','Marca10','2025-01-10');

    -- Reclamos
    INSERT INTO Reclamo(id_cliente,fecha_reclamo,descripcion,estado) VALUES
    (1,'2025-02-01','Defecto en pantalla','Pendiente'),
    (2,'2025-02-02','Falla de batería','Pendiente'),
    (3,'2025-02-03','Botón no funciona','Pendiente'),
    (4,'2025-02-04','Problema de sonido','Pendiente'),
    (5,'2025-02-05','No enciende','Pendiente'),
    (6,'2025-02-06','Falla de conexión','Pendiente'),
    (7,'2025-02-07','Carcasa dañada','Pendiente'),
    (8,'2025-02-08','Problema de carga','Pendiente'),
    (9,'2025-02-09','Defecto en cámara','Pendiente'),
    (10,'2025-02-10','No reconoce SIM','Pendiente');

    -- Técnicos
    INSERT INTO Tecnico(nombre,especialidad,correo) VALUES
    ('Tecnico1','Electrónica','tecnico1@mail.com'),
    ('Tecnico2','Software','tecnico2@mail.com'),
    ('Tecnico3','Electrónica','tecnico3@mail.com'),
    ('Tecnico4','Software','tecnico4@mail.com'),
    ('Tecnico5','Electrónica','tecnico5@mail.com'),
    ('Tecnico6','Software','tecnico6@mail.com'),
    ('Tecnico7','Electrónica','tecnico7@mail.com'),
    ('Tecnico8','Software','tecnico8@mail.com'),
    ('Tecnico9','Electrónica','tecnico9@mail.com'),
    ('Tecnico10','Software','tecnico10@mail.com');

    -- Diagnósticos
    INSERT INTO Diagnostico(id_tecnico,resultado,fecha_diagnostico) VALUES
    (1,'Requiere cambio de pantalla','2025-03-01'),
    (2,'Reemplazo de batería','2025-03-02'),
    (3,'Reparación de botones','2025-03-03'),
    (4,'Cambio de altavoz','2025-03-04'),
    (5,'Revisión de tarjeta madre','2025-03-05'),
    (6,'Actualización de firmware','2025-03-06'),
    (7,'Cambio de carcasa','2025-03-07'),
    (8,'Revisión de cargador','2025-03-08'),
    (9,'Cambio de cámara','2025-03-09'),
    (10,'Revisión de lector SIM','2025-03-10');

    -- Producto_Cliente
    INSERT INTO Producto_Cliente(id_producto,id_cliente,fecha_entrega) VALUES
    (1,1,'2025-01-15'),
    (2,2,'2025-01-16'),
    (3,3,'2025-01-17'),
    (4,4,'2025-01-18'),
    (5,5,'2025-01-19'),
    (6,6,'2025-01-20'),
    (7,7,'2025-01-21'),
    (8,8,'2025-01-22'),
    (9,9,'2025-01-23'),
    (10,10,'2025-01-24');

    -- Reclamo_Tecnico
    INSERT INTO Reclamo_Tecnico(id_reclamo,id_tecnico,fecha_inspeccion) VALUES
    (1,1,'2025-02-15'),
    (2,2,'2025-02-16'),
    (3,3,'2025-02-17'),
    (4,4,'2025-02-18'),
    (5,5,'2025-02-19'),
    (6,6,'2025-02-20'),
    (7,7,'2025-02-21'),
    (8,8,'2025-02-22'),
    (9,9,'2025-02-23'),
    (10,10,'2025-02-24');
END;
GO

-- Ejecutar el procedimiento
EXEC CrearBaseDeDatosGarantia;
GO

-- ================== VISTAS ==================

-- Vista 1: Reclamos con sus clientes
CREATE VIEW Vista_Reclamos_Clientes AS
SELECT r.id_reclamo, c.nombre AS Cliente, r.descripcion, r.estado
FROM Reclamo r
JOIN Cliente c ON r.id_cliente = c.id_cliente;
GO

-- Vista 2: Productos con clientes
CREATE VIEW Vista_Productos_Clientes AS
SELECT p.nombre AS Producto, c.nombre AS Cliente, pc.fecha_entrega
FROM Producto p
JOIN Producto_Cliente pc ON p.id_producto = pc.id_producto
JOIN Cliente c ON pc.id_cliente = c.id_cliente;
GO

-- Vista 3: Reclamos con técnicos asignados
CREATE VIEW Vista_Reclamos_Tecnicos AS
SELECT r.id_reclamo, r.descripcion, t.nombre AS Tecnico, rt.fecha_inspeccion
FROM Reclamo r
JOIN Reclamo_Tecnico rt ON r.id_reclamo = rt.id_reclamo
JOIN Tecnico t ON rt.id_tecnico = t.id_tecnico;
GO

-- Vista 4: Diagnósticos realizados por técnico
CREATE VIEW Vista_Diagnosticos_Tecnicos AS
SELECT d.id_diagnostico, t.nombre AS Tecnico, d.resultado, d.fecha_diagnostico
FROM Diagnostico d
JOIN Tecnico t ON d.id_tecnico = t.id_tecnico;
GO

-- Vista 5: Total de reclamos por cliente
CREATE VIEW Vista_TotalReclamosPorCliente AS
SELECT c.nombre, COUNT(r.id_reclamo) AS TotalReclamos
FROM Cliente c
LEFT JOIN Reclamo r ON c.id_cliente = r.id_cliente
GROUP BY c.nombre;
GO

-- ================== CONSULTAS DE PRUEBA ==================
SELECT * FROM Vista_Reclamos_Clientes;
SELECT * FROM Vista_Productos_Clientes;
SELECT * FROM Vista_Reclamos_Tecnicos;
SELECT * FROM Vista_Diagnosticos_Tecnicos;
SELECT * FROM Vista_TotalReclamosPorCliente;