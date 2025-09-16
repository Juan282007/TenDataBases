-- Crear la base de datos
CREATE DATABASE AdopcionMascotas;
GO
USE AdopcionMascotas;
GO

-- Procedimiento para crear toda la BD
CREATE PROCEDURE CrearBaseDeDatosAdopcion
AS
BEGIN
    -- Eliminar tablas si existen (orden inverso a las relaciones)
    IF OBJECT_ID('Mascota_Adoptante', 'U') IS NOT NULL DROP TABLE Mascota_Adoptante;
    IF OBJECT_ID('Mascota_Centro', 'U') IS NOT NULL DROP TABLE Mascota_Centro;
    IF OBJECT_ID('Cita', 'U') IS NOT NULL DROP TABLE Cita;
    IF OBJECT_ID('Mascota', 'U') IS NOT NULL DROP TABLE Mascota;
    IF OBJECT_ID('Adoptante', 'U') IS NOT NULL DROP TABLE Adoptante;
    IF OBJECT_ID('Veterinario', 'U') IS NOT NULL DROP TABLE Veterinario;
    IF OBJECT_ID('Centro_Adopcion', 'U') IS NOT NULL DROP TABLE Centro_Adopcion;

    -- Tabla Mascota
    CREATE TABLE Mascota (
        id_mascota INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100) NOT NULL,
        especie VARCHAR(50) NOT NULL,
        raza VARCHAR(50),
        edad INT,
        estado VARCHAR(50) -- disponible, adoptado, en tratamiento
    );

    -- Tabla Adoptante
    CREATE TABLE Adoptante (
        id_adoptante INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100) NOT NULL,
        correo VARCHAR(100),
        telefono VARCHAR(20),
        direccion VARCHAR(150)
    );

    -- Tabla Veterinario
    CREATE TABLE Veterinario (
        id_veterinario INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100) NOT NULL,
        especialidad VARCHAR(100),
        correo VARCHAR(100)
    );

    -- Tabla Centro de Adopción
    CREATE TABLE Centro_Adopcion (
        id_centro INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100) NOT NULL,
        ciudad VARCHAR(100),
        capacidad INT
    );

    -- Tabla Cita
    CREATE TABLE Cita (
        id_cita INT PRIMARY KEY IDENTITY(1,1),
        fecha DATE NOT NULL,
        motivo VARCHAR(200),
        id_mascota INT FOREIGN KEY REFERENCES Mascota(id_mascota),
        id_veterinario INT FOREIGN KEY REFERENCES Veterinario(id_veterinario)
    );

    -- Relación Mascota - Centro
    CREATE TABLE Mascota_Centro (
        id_mascota INT FOREIGN KEY REFERENCES Mascota(id_mascota),
        id_centro INT FOREIGN KEY REFERENCES Centro_Adopcion(id_centro),
        fecha_ingreso DATE NOT NULL,
        PRIMARY KEY(id_mascota, id_centro)
    );

    -- Relación Mascota - Adoptante
    CREATE TABLE Mascota_Adoptante (
        id_mascota INT FOREIGN KEY REFERENCES Mascota(id_mascota),
        id_adoptante INT FOREIGN KEY REFERENCES Adoptante(id_adoptante),
        fecha_adopcion DATE NOT NULL,
        PRIMARY KEY(id_mascota, id_adoptante)
    );

    -- Insertar 10 datos en cada tabla
    INSERT INTO Mascota (nombre, especie, raza, edad, estado) VALUES
    ('Mascota1', 'Perro', 'Raza1', 1, 'Disponible'),
    ('Mascota2', 'Gato', 'Raza2', 2, 'Adoptado'),
    ('Mascota3', 'Perro', 'Raza3', 3, 'En tratamiento'),
    ('Mascota4', 'Gato', 'Raza4', 4, 'Disponible'),
    ('Mascota5', 'Perro', 'Raza5', 5, 'Disponible'),
    ('Mascota6', 'Gato', 'Raza6', 2, 'Adoptado'),
    ('Mascota7', 'Perro', 'Raza7', 3, 'Disponible'),
    ('Mascota8', 'Gato', 'Raza8', 4, 'En tratamiento'),
    ('Mascota9', 'Perro', 'Raza9', 5, 'Disponible'),
    ('Mascota10', 'Gato', 'Raza10', 1, 'Adoptado');

    INSERT INTO Adoptante (nombre, correo, telefono, direccion) VALUES
    ('Adoptante1', 'adoptante1@mail.com', '3001111111', 'Direccion 1'),
    ('Adoptante2', 'adoptante2@mail.com', '3002222222', 'Direccion 2'),
    ('Adoptante3', 'adoptante3@mail.com', '3003333333', 'Direccion 3'),
    ('Adoptante4', 'adoptante4@mail.com', '3004444444', 'Direccion 4'),
    ('Adoptante5', 'adoptante5@mail.com', '3005555555', 'Direccion 5'),
    ('Adoptante6', 'adoptante6@mail.com', '3006666666', 'Direccion 6'),
    ('Adoptante7', 'adoptante7@mail.com', '3007777777', 'Direccion 7'),
    ('Adoptante8', 'adoptante8@mail.com', '3008888888', 'Direccion 8'),
    ('Adoptante9', 'adoptante9@mail.com', '3009999999', 'Direccion 9'),
    ('Adoptante10', 'adoptante10@mail.com', '3010000000', 'Direccion 10');

    INSERT INTO Veterinario (nombre, especialidad, correo) VALUES
    ('Veterinario1', 'Especialidad1', 'vet1@mail.com'),
    ('Veterinario2', 'Especialidad2', 'vet2@mail.com'),
    ('Veterinario3', 'Especialidad3', 'vet3@mail.com'),
    ('Veterinario4', 'Especialidad4', 'vet4@mail.com'),
    ('Veterinario5', 'Especialidad5', 'vet5@mail.com'),
    ('Veterinario6', 'Especialidad6', 'vet6@mail.com'),
    ('Veterinario7', 'Especialidad7', 'vet7@mail.com'),
    ('Veterinario8', 'Especialidad8', 'vet8@mail.com'),
    ('Veterinario9', 'Especialidad9', 'vet9@mail.com'),
    ('Veterinario10', 'Especialidad10', 'vet10@mail.com');

    INSERT INTO Centro_Adopcion (nombre, ciudad, capacidad) VALUES
    ('Centro1', 'Ciudad1', 10),
    ('Centro2', 'Ciudad2', 20),
    ('Centro3', 'Ciudad3', 30),
    ('Centro4', 'Ciudad4', 40),
    ('Centro5', 'Ciudad5', 50),
    ('Centro6', 'Ciudad6', 60),
    ('Centro7', 'Ciudad7', 70),
    ('Centro8', 'Ciudad8', 80),
    ('Centro9', 'Ciudad9', 90),
    ('Centro10', 'Ciudad10', 100);

    INSERT INTO Cita (fecha, motivo, id_mascota, id_veterinario) VALUES
    ('2025-09-01', 'Motivo1', 1, 1),
    ('2025-09-02', 'Motivo2', 2, 2),
    ('2025-09-03', 'Motivo3', 3, 3),
    ('2025-09-04', 'Motivo4', 4, 4),
    ('2025-09-05', 'Motivo5', 5, 5),
    ('2025-09-06', 'Motivo6', 6, 6),
    ('2025-09-07', 'Motivo7', 7, 7),
    ('2025-09-08', 'Motivo8', 8, 8),
    ('2025-09-09', 'Motivo9', 9, 9),
    ('2025-09-10', 'Motivo10', 10, 10);

    INSERT INTO Mascota_Centro (id_mascota, id_centro, fecha_ingreso) VALUES
    (1,1,'2025-08-01'),
    (2,2,'2025-08-02'),
    (3,3,'2025-08-03'),
    (4,4,'2025-08-04'),
    (5,5,'2025-08-05'),
    (6,6,'2025-08-06'),
    (7,7,'2025-08-07'),
    (8,8,'2025-08-08'),
    (9,9,'2025-08-09'),
    (10,10,'2025-08-10');

    INSERT INTO Mascota_Adoptante (id_mascota, id_adoptante, fecha_adopcion) VALUES
    (1,1,'2025-09-11'),
    (2,2,'2025-09-12'),
    (3,3,'2025-09-13'),
    (4,4,'2025-09-14'),
    (5,5,'2025-09-15'),
    (6,6,'2025-09-16'),
    (7,7,'2025-09-17'),
    (8,8,'2025-09-18'),
    (9,9,'2025-09-19'),
    (10,10,'2025-09-20');

    -- Consultas de verificación
    SELECT * FROM Mascota;
    SELECT * FROM Adoptante;
    SELECT * FROM Veterinario;
    SELECT * FROM Centro_Adopcion;
    SELECT * FROM Cita;
    SELECT * FROM Mascota_Centro;
    SELECT * FROM Mascota_Adoptante;
END;
GO

-- Ejecutar el procedimiento
EXEC CrearBaseDeDatosAdopcion;
GO

-- ====== CREACIÓN DE VISTAS ======

-- Vista 1: Mascotas y su centro de adopción
CREATE VIEW Vista_Mascotas_Centro AS
SELECT m.nombre AS Mascota, c.nombre AS Centro, mc.fecha_ingreso
FROM Mascota m
INNER JOIN Mascota_Centro mc ON m.id_mascota = mc.id_mascota
INNER JOIN Centro_Adopcion c ON mc.id_centro = c.id_centro;

-- Vista 2: Mascotas y sus adoptantes
CREATE VIEW Vista_Mascotas_Adoptante AS
SELECT m.nombre AS Mascota, a.nombre AS Adoptante, ma.fecha_adopcion
FROM Mascota m
INNER JOIN Mascota_Adoptante ma ON m.id_mascota = ma.id_mascota
INNER JOIN Adoptante a ON ma.id_adoptante = a.id_adoptante;

-- Vista 3: Citas veterinarias de cada mascota
CREATE VIEW Vista_Citas_Mascotas AS
SELECT m.nombre AS Mascota, v.nombre AS Veterinario, c.fecha, c.motivo
FROM Cita c
INNER JOIN Mascota m ON c.id_mascota = m.id_mascota
INNER JOIN Veterinario v ON c.id_veterinario = v.id_veterinario;

-- Vista 4: Centros y número de mascotas recibidas
CREATE VIEW Vista_Centros_Y_Mascotas AS
SELECT c.nombre AS Centro, COUNT(mc.id_mascota) AS Numero_Mascotas
FROM Centro_Adopcion c
LEFT JOIN Mascota_Centro mc ON c.id_centro = mc.id_centro
GROUP BY c.id_centro, c.nombre;

-- Vista 5: Adoptantes y número de mascotas adoptadas
CREATE VIEW Vista_Adoptantes_Y_Mascotas AS
SELECT a.nombre AS Adoptante, COUNT(ma.id_mascota) AS Numero_Adopciones
FROM Adoptante a
LEFT JOIN Mascota_Adoptante ma ON a.id_adoptante = ma.id_adoptante
GROUP BY a.id_adoptante, a.nombre;

-- Consultar vistas
SELECT * FROM Vista_Mascotas_Centro;
SELECT * FROM Vista_Mascotas_Adoptante;
SELECT * FROM Vista_Citas_Mascotas;
SELECT * FROM Vista_Centros_Y_Mascotas;
SELECT * FROM Vista_Adoptantes_Y_Mascotas;
