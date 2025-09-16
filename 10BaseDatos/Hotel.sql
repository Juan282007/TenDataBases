-- ================== CREACIÓN BASE DE DATOS ==================
CREATE DATABASE Hotel;
GO
USE Hotel;
GO

-- ================== PROCEDIMIENTO PARA CREAR TODA LA BD ==================
CREATE PROCEDURE CrearBaseDeDatosHotel
AS
BEGIN
    -- Eliminar tablas si existen (orden inverso a relaciones)
    IF OBJECT_ID('Reserva_Servicio', 'U') IS NOT NULL DROP TABLE Reserva_Servicio;
    IF OBJECT_ID('Empleado_Reserva', 'U') IS NOT NULL DROP TABLE Empleado_Reserva;
    IF OBJECT_ID('Reserva', 'U') IS NOT NULL DROP TABLE Reserva;
    IF OBJECT_ID('Habitacion', 'U') IS NOT NULL DROP TABLE Habitacion;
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
        telefono VARCHAR(20)
    );

    -- Tabla Habitacion
    CREATE TABLE Habitacion (
        id_habitacion INT PRIMARY KEY IDENTITY(1,1),
        numero VARCHAR(10) NOT NULL,
        tipo VARCHAR(50),
        precio_noche DECIMAL(10,2),
        estado VARCHAR(20)
    );

    -- Tabla Empleado
    CREATE TABLE Empleado (
        id_empleado INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100) NOT NULL,
        cargo VARCHAR(100),
        correo VARCHAR(100)
    );

    -- Tabla Servicio
    CREATE TABLE Servicio (
        id_servicio INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100) NOT NULL,
        descripcion VARCHAR(200),
        costo DECIMAL(10,2)
    );

    -- Tabla Reserva
    CREATE TABLE Reserva (
        id_reserva INT PRIMARY KEY IDENTITY(1,1),
        id_cliente INT FOREIGN KEY REFERENCES Cliente(id_cliente),
        id_habitacion INT FOREIGN KEY REFERENCES Habitacion(id_habitacion),
        fecha_entrada DATE NOT NULL,
        fecha_salida DATE NOT NULL,
        estado VARCHAR(20)
    );

    -- Relación Reserva - Servicio
    CREATE TABLE Reserva_Servicio (
        id_reserva INT FOREIGN KEY REFERENCES Reserva(id_reserva),
        id_servicio INT FOREIGN KEY REFERENCES Servicio(id_servicio),
        cantidad INT,
        PRIMARY KEY(id_reserva, id_servicio)
    );

    -- Relación Empleado - Reserva
    CREATE TABLE Empleado_Reserva (
        id_empleado INT FOREIGN KEY REFERENCES Empleado(id_empleado),
        id_reserva INT FOREIGN KEY REFERENCES Reserva(id_reserva),
        tarea_realizada VARCHAR(150),
        PRIMARY KEY(id_empleado, id_reserva)
    );

    -- ================== INSERTAR DATOS REPETITIVOS ==================

    -- Clientes
    INSERT INTO Cliente (nombre, correo, telefono) VALUES
    ('Cliente1','cliente@mail.com','3001111111'),
    ('Cliente2','cliente@mail.com','3001111111'),
    ('Cliente3','cliente@mail.com','3001111111'),
    ('Cliente4','cliente@mail.com','3001111111'),
    ('Cliente5','cliente@mail.com','3001111111'),
    ('Cliente6','cliente@mail.com','3001111111'),
    ('Cliente7','cliente@mail.com','3001111111'),
    ('Cliente8','cliente@mail.com','3001111111'),
    ('Cliente9','cliente@mail.com','3001111111'),
    ('Cliente10','cliente@mail.com','3001111111');

    -- Habitaciones
    INSERT INTO Habitacion (numero, tipo, precio_noche, estado) VALUES
    ('101','Sencilla',100000,'Disponible'),
    ('102','Sencilla',100000,'Disponible'),
    ('103','Sencilla',100000,'Disponible'),
    ('104','Doble',150000,'Ocupada'),
    ('105','Doble',150000,'Ocupada'),
    ('106','Doble',150000,'Ocupada'),
    ('107','Suite',250000,'Disponible'),
    ('108','Suite',250000,'Disponible'),
    ('109','Suite',250000,'Ocupada'),
    ('110','Suite',250000,'Ocupada');

    -- Empleados
    INSERT INTO Empleado (nombre, cargo, correo) VALUES
    ('Empleado1','Recepcionista','empleado@mail.com'),
    ('Empleado2','Recepcionista','empleado@mail.com'),
    ('Empleado3','Recepcionista','empleado@mail.com'),
    ('Empleado4','Limpieza','empleado@mail.com'),
    ('Empleado5','Limpieza','empleado@mail.com'),
    ('Empleado6','Limpieza','empleado@mail.com'),
    ('Empleado7','Cocinero','empleado@mail.com'),
    ('Empleado8','Cocinero','empleado@mail.com'),
    ('Empleado9','Cocinero','empleado@mail.com'),
    ('Empleado10','Cocinero','empleado@mail.com');

    -- Servicios
    INSERT INTO Servicio (nombre, descripcion, costo) VALUES
    ('Desayuno','Buffet',20000),
    ('Desayuno','Buffet',20000),
    ('Desayuno','Buffet',20000),
    ('Lavandería','Ropa',5000),
    ('Lavandería','Ropa',5000),
    ('Lavandería','Ropa',5000),
    ('Spa','Masajes',80000),
    ('Spa','Masajes',80000),
    ('Piscina','Acceso',15000),
    ('Piscina','Acceso',15000);

    -- Reservas
    INSERT INTO Reserva (id_cliente, id_habitacion, fecha_entrada, fecha_salida, estado) VALUES
    (1,1,'2025-09-01','2025-09-05','Activa'),
    (2,2,'2025-09-02','2025-09-06','Activa'),
    (3,3,'2025-09-03','2025-09-07','Activa'),
    (4,4,'2025-09-04','2025-09-08','Finalizada'),
    (5,5,'2025-09-05','2025-09-09','Activa'),
    (6,6,'2025-09-06','2025-09-10','Cancelada'),
    (7,7,'2025-09-07','2025-09-11','Activa'),
    (8,8,'2025-09-08','2025-09-12','Activa'),
    (9,9,'2025-09-09','2025-09-13','Finalizada'),
    (10,10,'2025-09-10','2025-09-14','Activa');

    -- Reserva_Servicio
    INSERT INTO Reserva_Servicio (id_reserva,id_servicio,cantidad) VALUES
    (1,1,2),(2,2,2),(3,3,1),(4,4,3),(5,5,2),
    (6,6,1),(7,7,1),(8,8,2),(9,9,3),(10,10,1);

    -- Empleado_Reserva
    INSERT INTO Empleado_Reserva (id_empleado,id_reserva,tarea_realizada) VALUES
    (1,1,'Check-in'),
    (2,2,'Check-in'),
    (3,3,'Check-in'),
    (4,4,'Limpieza'),
    (5,5,'Limpieza'),
    (6,6,'Limpieza'),
    (7,7,'Cocinar'),
    (8,8,'Cocinar'),
    (9,9,'Cocinar'),
    (10,10,'Cocinar');

    -- ================== CONSULTAS DE VERIFICACIÓN ==================
    SELECT * FROM Cliente;
    SELECT * FROM Habitacion;
    SELECT * FROM Empleado;
    SELECT * FROM Servicio;
    SELECT * FROM Reserva;
    SELECT * FROM Reserva_Servicio;
    SELECT * FROM Empleado_Reserva;
END;
GO

-- Ejecutar el procedimiento
EXEC CrearBaseDeDatosHotel;
GO

-- ================== CREACIÓN DE VISTAS ==================

-- Vista 1: Reservas con clientes
CREATE VIEW Vista_Reservas_Clientes AS
SELECT r.id_reserva, c.nombre AS Cliente, r.fecha_entrada, r.fecha_salida, r.estado
FROM Reserva r
INNER JOIN Cliente c ON r.id_cliente = c.id_cliente;

-- Vista 2: Reservas con habitaciones
CREATE VIEW Vista_Reservas_Habitaciones AS
SELECT r.id_reserva, h.numero AS Habitacion, h.tipo, h.precio_noche, r.estado
FROM Reserva r
INNER JOIN Habitacion h ON r.id_habitacion = h.id_habitacion;

-- Vista 3: Reservas con servicios
CREATE VIEW Vista_Reservas_Servicios AS
SELECT r.id_reserva, s.nombre AS Servicio, rs.cantidad, s.costo, (rs.cantidad * s.costo) AS Total_Servicio
FROM Reserva r
INNER JOIN Reserva_Servicio rs ON r.id_reserva = rs.id_reserva
INNER JOIN Servicio s ON rs.id_servicio = s.id_servicio;

-- Vista 4: Empleados asignados a reservas
CREATE VIEW Vista_Empleados_Reservas AS
SELECT er.id_reserva, e.nombre AS Empleado, e.cargo, er.tarea_realizada
FROM Empleado_Reserva er
INNER JOIN Empleado e ON er.id_empleado = e.id_empleado;

-- Vista 5: Total de ingresos por servicio
CREATE VIEW Vista_TotalPorServicio AS
SELECT s.nombre AS Servicio, SUM(rs.cantidad * s.costo) AS Total_Ingresos
FROM Servicio s
LEFT JOIN Reserva_Servicio rs ON s.id_servicio = rs.id_servicio
GROUP BY s.nombre;

-- ================== CONSULTAR VISTAS ==================
SELECT * FROM Vista_Reservas_Clientes;
SELECT * FROM Vista_Reservas_Habitaciones;
SELECT * FROM Vista_Reservas_Servicios;
SELECT * FROM Vista_Empleados_Reservas;
SELECT * FROM Vista_TotalPorServicio;