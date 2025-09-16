-- ================== CREACIÓN BASE DE DATOS ==================
CREATE DATABASE Vuelos;
GO
USE Vuelos;
GO

-- ================== PROCEDIMIENTO ==================
CREATE PROCEDURE CrearBaseDatos
AS
BEGIN
    -- Borrar tablas en orden inverso
    IF OBJECT_ID('VueloAvion','U') IS NOT NULL DROP TABLE VueloAvion;
    IF OBJECT_ID('VueloPiloto','U') IS NOT NULL DROP TABLE VueloPiloto;
    IF OBJECT_ID('Reserva','U') IS NOT NULL DROP TABLE Reserva;
    IF OBJECT_ID('Avion','U') IS NOT NULL DROP TABLE Avion;
    IF OBJECT_ID('Piloto','U') IS NOT NULL DROP TABLE Piloto;
    IF OBJECT_ID('Vuelo','U') IS NOT NULL DROP TABLE Vuelo;
    IF OBJECT_ID('Pasajero','U') IS NOT NULL DROP TABLE Pasajero;
    END;
    GO
    -- Pasajero
    CREATE TABLE Pasajero (
        id_pasajero INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100),
        documento VARCHAR(20),
        correo VARCHAR(100)
    );

    -- Vuelo
    CREATE TABLE Vuelo (
        id_vuelo INT PRIMARY KEY IDENTITY(1,1),
        origen VARCHAR(100),
        destino VARCHAR(100),
        fecha_salida DATE,
        hora_salida TIME
    );

    -- Avion
    CREATE TABLE Avion (
        id_avion INT PRIMARY KEY IDENTITY(1,1),
        modelo VARCHAR(50),
        capacidad INT
    );

    -- Piloto
    CREATE TABLE Piloto (
        id_piloto INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100),
        licencia VARCHAR(50),
        experiencia INT
    );

    -- Reserva
    CREATE TABLE Reserva (
        id_reserva INT PRIMARY KEY IDENTITY(1,1),
        id_pasajero INT FOREIGN KEY REFERENCES Pasajero(id_pasajero),
        id_vuelo INT FOREIGN KEY REFERENCES Vuelo(id_vuelo),
        fecha_reserva DATE,
        asiento VARCHAR(10)
    );

    -- Vuelo-Piloto
    CREATE TABLE VueloPiloto (
        id_vuelo INT FOREIGN KEY REFERENCES Vuelo(id_vuelo),
        id_piloto INT FOREIGN KEY REFERENCES Piloto(id_piloto),
        rol VARCHAR(50),
        PRIMARY KEY(id_vuelo,id_piloto)
    );

    -- Vuelo-Avion
    CREATE TABLE VueloAvion (
        id_vuelo INT FOREIGN KEY REFERENCES Vuelo(id_vuelo),
        id_avion INT FOREIGN KEY REFERENCES Avion(id_avion),
        estado VARCHAR(50),
        PRIMARY KEY(id_vuelo,id_avion)
    );

    -- ================== INSERTAR DATOS ==================
    -- Pasajeros
    INSERT INTO Pasajero(nombre,documento,correo) VALUES
    ('Pasajero1','DOC1','pasajero1@mail.com'),
    ('Pasajero2','DOC2','pasajero2@mail.com'),
    ('Pasajero3','DOC3','pasajero3@mail.com'),
    ('Pasajero4','DOC4','pasajero4@mail.com'),
    ('Pasajero5','DOC5','pasajero5@mail.com'),
    ('Pasajero6','DOC6','pasajero6@mail.com'),
    ('Pasajero7','DOC7','pasajero7@mail.com'),
    ('Pasajero8','DOC8','pasajero8@mail.com'),
    ('Pasajero9','DOC9','pasajero9@mail.com'),
    ('Pasajero10','DOC10','pasajero10@mail.com');

    -- Vuelos
    INSERT INTO Vuelo(origen,destino,fecha_salida,hora_salida) VALUES
    ('Ciudad1','Destino1','2025-01-01','08:00:00'),
    ('Ciudad2','Destino2','2025-01-02','09:00:00'),
    ('Ciudad3','Destino3','2025-01-03','10:00:00'),
    ('Ciudad4','Destino4','2025-01-04','11:00:00'),
    ('Ciudad5','Destino5','2025-01-05','12:00:00'),
    ('Ciudad6','Destino6','2025-01-06','13:00:00'),
    ('Ciudad7','Destino7','2025-01-07','14:00:00'),
    ('Ciudad8','Destino8','2025-01-08','15:00:00'),
    ('Ciudad9','Destino9','2025-01-09','16:00:00'),
    ('Ciudad10','Destino10','2025-01-10','17:00:00');

    -- Aviones
    INSERT INTO Avion(modelo,capacidad) VALUES
    ('Modelo1',100),
    ('Modelo2',110),
    ('Modelo3',120),
    ('Modelo4',130),
    ('Modelo5',140),
    ('Modelo6',150),
    ('Modelo7',160),
    ('Modelo8',170),
    ('Modelo9',180),
    ('Modelo10',190);

    -- Pilotos
    INSERT INTO Piloto(nombre,licencia,experiencia) VALUES
    ('Piloto1','LIC1',5),
    ('Piloto2','LIC2',6),
    ('Piloto3','LIC3',7),
    ('Piloto4','LIC4',8),
    ('Piloto5','LIC5',9),
    ('Piloto6','LIC6',10),
    ('Piloto7','LIC7',11),
    ('Piloto8','LIC8',12),
    ('Piloto9','LIC9',13),
    ('Piloto10','LIC10',14);

    -- Reservas
    INSERT INTO Reserva(id_pasajero,id_vuelo,fecha_reserva,asiento) VALUES
    (1,1,'2025-01-01','A1'),
    (2,2,'2025-01-02','A2'),
    (3,3,'2025-01-03','A3'),
    (4,4,'2025-01-04','A4'),
    (5,5,'2025-01-05','A5'),
    (6,6,'2025-01-06','A6'),
    (7,7,'2025-01-07','A7'),
    (8,8,'2025-01-08','A8'),
    (9,9,'2025-01-09','A9'),
    (10,10,'2025-01-10','A10');

    -- VueloPiloto
    INSERT INTO VueloPiloto(id_vuelo,id_piloto,rol) VALUES
    (1,1,'Capitán'),
    (2,2,'Copiloto'),
    (3,3,'Capitán'),
    (4,4,'Copiloto'),
    (5,5,'Capitán'),
    (6,6,'Copiloto'),
    (7,7,'Capitán'),
    (8,8,'Copiloto'),
    (9,9,'Capitán'),
    (10,10,'Copiloto');

    -- VueloAvion
    INSERT INTO VueloAvion(id_vuelo,id_avion,estado) VALUES
    (1,1,'Programado'),
    (2,2,'En curso'),
    (3,3,'Aterrizado'),
    (4,4,'Cancelado'),
    (5,5,'Programado'),
    (6,6,'En curso'),
    (7,7,'Aterrizado'),
    (8,8,'Cancelado'),
    (9,9,'Programado'),
    (10,10,'En curso');
END;
GO

-- Ejecutar el procedimiento
EXEC CrearBaseDatos;
GO

-- ================== VISTAS ==================

-- Vista 1: Vuelos con pasajeros (reservas)
CREATE VIEW Vista_Vuelos_Pasajeros AS
SELECT v.id_vuelo, v.origen, v.destino, p.nombre AS Pasajero, r.asiento
FROM Vuelo v
JOIN Reserva r ON v.id_vuelo = r.id_vuelo
JOIN Pasajero p ON r.id_pasajero = p.id_pasajero;
GO

-- Vista 2: Vuelos con pilotos
CREATE VIEW Vista_Vuelos_Pilotos AS
SELECT v.id_vuelo, v.origen, v.destino, pi.nombre AS Piloto, vp.rol
FROM Vuelo v
JOIN VueloPiloto vp ON v.id_vuelo = vp.id_vuelo
JOIN Piloto pi ON vp.id_piloto = pi.id_piloto;
GO

-- Vista 3: Vuelos con avión asignado
CREATE VIEW Vista_Vuelos_Aviones AS
SELECT v.id_vuelo, v.origen, v.destino, a.modelo, va.estado
FROM Vuelo v
JOIN VueloAvion va ON v.id_vuelo = va.id_vuelo
JOIN Avion a ON va.id_avion = a.id_avion;
GO

-- Vista 4: Pasajeros registrados
CREATE VIEW Vista_Pasajeros AS
SELECT id_pasajero, nombre, documento, correo
FROM Pasajero;
GO

-- Vista 5: Total reservas por vuelo
CREATE VIEW Vista_TotalReservasPorVuelo AS
SELECT v.id_vuelo, v.origen, v.destino, COUNT(r.id_reserva) AS TotalReservas
FROM Vuelo v
LEFT JOIN Reserva r ON v.id_vuelo = r.id_vuelo
GROUP BY v.id_vuelo, v.origen, v.destino;
GO

-- ================== CONSULTAS DE PRUEBA ==================
SELECT * FROM Vista_Vuelos_Pasajeros;
SELECT * FROM Vista_Vuelos_Pilotos;
SELECT * FROM Vista_Vuelos_Aviones;
SELECT * FROM Vista_Pasajeros;
SELECT * FROM Vista_TotalReservasPorVuelo;