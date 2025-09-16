-- ================== CREACIÓN BASE DE DATOS ==================
CREATE DATABASE DonacionSangre;
GO
USE DonacionSangre;
GO

-- ================== PROCEDIMIENTO ==================
CREATE PROCEDURE CrearBaseDatos
AS
BEGIN
    -- Borrar tablas en orden inverso
    IF OBJECT_ID('Transfusion','U') IS NOT NULL DROP TABLE Transfusion;
    IF OBJECT_ID('DonanteCampana','U') IS NOT NULL DROP TABLE DonanteCampana;
    IF OBJECT_ID('Extraccion','U') IS NOT NULL DROP TABLE Extraccion;
    IF OBJECT_ID('Campana','U') IS NOT NULL DROP TABLE Campana;
    IF OBJECT_ID('BancoSangre','U') IS NOT NULL DROP TABLE BancoSangre;
    IF OBJECT_ID('Receptor','U') IS NOT NULL DROP TABLE Receptor;
    IF OBJECT_ID('Donante','U') IS NOT NULL DROP TABLE Donante;
    END;
    GO
    -- Donante
    CREATE TABLE Donante (
        id_donante INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100),
        grupo_sanguineo VARCHAR(5),
        edad INT,
        correo VARCHAR(100)
    );

    -- Receptor
    CREATE TABLE Receptor (
        id_receptor INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100),
        grupo_sanguineo VARCHAR(5),
        hospital VARCHAR(100),
        correo VARCHAR(100)
    );

    -- Campaña
    CREATE TABLE Campana (
        id_campana INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100),
        fecha DATE,
        lugar VARCHAR(100),
        organizador VARCHAR(100)
    );

    -- Banco de Sangre
    CREATE TABLE BancoSangre (
        id_banco INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100),
        ciudad VARCHAR(100),
        capacidad_unidades INT
    );

    -- Extracción
    CREATE TABLE Extraccion (
        id_extraccion INT PRIMARY KEY IDENTITY(1,1),
        id_donante INT FOREIGN KEY REFERENCES Donante(id_donante),
        fecha DATE,
        unidades_extraidas INT
    );

    -- DonanteCampaña (relación N:N)
    CREATE TABLE DonanteCampana (
        id_donante INT FOREIGN KEY REFERENCES Donante(id_donante),
        id_campana INT FOREIGN KEY REFERENCES Campana(id_campana),
        PRIMARY KEY(id_donante,id_campana)
    );

    -- Transfusión
    CREATE TABLE Transfusion (
        id_transfusion INT PRIMARY KEY IDENTITY(1,1),
        id_banco INT FOREIGN KEY REFERENCES BancoSangre(id_banco),
        id_receptor INT FOREIGN KEY REFERENCES Receptor(id_receptor),
        fecha_transfusion DATE,
        unidades INT
    );

    -- ================== INSERTAR DATOS ==================
    -- Donantes
    INSERT INTO Donante(nombre,grupo_sanguineo,edad,correo) VALUES
    ('Donante1','A+',20,'don1@mail.com'),
    ('Donante2','O-',21,'don2@mail.com'),
    ('Donante3','B+',22,'don3@mail.com'),
    ('Donante4','AB-',23,'don4@mail.com'),
    ('Donante5','A-',24,'don5@mail.com'),
    ('Donante6','O+',25,'don6@mail.com'),
    ('Donante7','B-',26,'don7@mail.com'),
    ('Donante8','AB+',27,'don8@mail.com'),
    ('Donante9','A+',28,'don9@mail.com'),
    ('Donante10','O-',29,'don10@mail.com');

    -- Receptores
    INSERT INTO Receptor(nombre,grupo_sanguineo,hospital,correo) VALUES
    ('Receptor1','A+', 'Hospital1','rec1@mail.com'),
    ('Receptor2','O-', 'Hospital2','rec2@mail.com'),
    ('Receptor3','B+', 'Hospital3','rec3@mail.com'),
    ('Receptor4','AB-', 'Hospital4','rec4@mail.com'),
    ('Receptor5','A-', 'Hospital5','rec5@mail.com'),
    ('Receptor6','O+', 'Hospital6','rec6@mail.com'),
    ('Receptor7','B-', 'Hospital7','rec7@mail.com'),
    ('Receptor8','AB+', 'Hospital8','rec8@mail.com'),
    ('Receptor9','A+', 'Hospital9','rec9@mail.com'),
    ('Receptor10','O-', 'Hospital10','rec10@mail.com');

    -- Campañas
    INSERT INTO Campana(nombre,fecha,lugar,organizador) VALUES
    ('Campana1','2025-01-01','Lugar1','Organizador1'),
    ('Campana2','2025-01-02','Lugar2','Organizador2'),
    ('Campana3','2025-01-03','Lugar3','Organizador3'),
    ('Campana4','2025-01-04','Lugar4','Organizador4'),
    ('Campana5','2025-01-05','Lugar5','Organizador5'),
    ('Campana6','2025-01-06','Lugar6','Organizador6'),
    ('Campana7','2025-01-07','Lugar7','Organizador7'),
    ('Campana8','2025-01-08','Lugar8','Organizador8'),
    ('Campana9','2025-01-09','Lugar9','Organizador9'),
    ('Campana10','2025-01-10','Lugar10','Organizador10');

    -- Bancos de sangre
    INSERT INTO BancoSangre(nombre,ciudad,capacidad_unidades) VALUES
    ('Banco1','Ciudad1',100),
    ('Banco2','Ciudad2',200),
    ('Banco3','Ciudad3',300),
    ('Banco4','Ciudad4',400),
    ('Banco5','Ciudad5',500),
    ('Banco6','Ciudad6',600),
    ('Banco7','Ciudad7',700),
    ('Banco8','Ciudad8',800),
    ('Banco9','Ciudad9',900),
    ('Banco10','Ciudad10',1000);

    -- Extracciones
    INSERT INTO Extraccion(id_donante,fecha,unidades_extraidas) VALUES
    (1,'2025-02-01',1),
    (2,'2025-02-02',2),
    (3,'2025-02-03',3),
    (4,'2025-02-04',4),
    (5,'2025-02-05',5),
    (6,'2025-02-06',6),
    (7,'2025-02-07',7),
    (8,'2025-02-08',8),
    (9,'2025-02-09',9),
    (10,'2025-02-10',10);

    -- DonanteCampaña
    INSERT INTO DonanteCampana(id_donante,id_campana) VALUES
    (1,1),(2,2),(3,3),(4,4),(5,5),
    (6,6),(7,7),(8,8),(9,9),(10,10);

    -- Transfusiones
    INSERT INTO Transfusion(id_banco,id_receptor,fecha_transfusion,unidades) VALUES
    (1,1,'2025-03-01',1),
    (2,2,'2025-03-02',2),
    (3,3,'2025-03-03',3),
    (4,4,'2025-03-04',4),
    (5,5,'2025-03-05',5),
    (6,6,'2025-03-06',6),
    (7,7,'2025-03-07',7),
    (8,8,'2025-03-08',8),
    (9,9,'2025-03-09',9),
    (10,10,'2025-03-10',10);
END;
GO

-- Ejecutar el procedimiento
EXEC CrearBaseDatos;
GO

-- ================== VISTAS ==================

-- Vista 1: Donantes y sus extracciones
CREATE VIEW Vista_Donantes_Extracciones AS
SELECT d.nombre AS Donante, d.grupo_sanguineo, e.fecha, e.unidades_extraidas
FROM Extraccion e
JOIN Donante d ON e.id_donante = d.id_donante;
GO

-- Vista 2: Receptores y transfusiones
CREATE VIEW Vista_Receptores_Transfusiones AS
SELECT r.nombre AS Receptor, r.hospital, t.fecha_transfusion, t.unidades, b.nombre AS Banco
FROM Transfusion t
JOIN Receptor r ON t.id_receptor = r.id_receptor
JOIN BancoSangre b ON t.id_banco = b.id_banco;
GO

-- Vista 3: Donantes que participaron en campañas
CREATE VIEW Vista_Donantes_Campanas AS
SELECT d.nombre AS Donante, c.nombre AS Campana, c.fecha, c.lugar
FROM DonanteCampana dc
JOIN Donante d ON dc.id_donante = d.id_donante
JOIN Campana c ON dc.id_campana = c.id_campana;
GO

-- Vista 4: Bancos de sangre
CREATE VIEW Vista_Bancos AS
SELECT id_banco, nombre, ciudad, capacidad_unidades
FROM BancoSangre;
GO

-- Vista 5: Total de unidades transfundidas por receptor
CREATE VIEW Vista_TotalTransfusionesPorReceptor AS
SELECT r.nombre AS Receptor, SUM(t.unidades) AS TotalUnidades
FROM Transfusion t
JOIN Receptor r ON t.id_receptor = r.id_receptor
GROUP BY r.nombre;
GO

-- ================== CONSULTAS DE PRUEBA ==================
SELECT * FROM Vista_Donantes_Extracciones;
SELECT * FROM Vista_Receptores_Transfusiones;
SELECT * FROM Vista_Donantes_Campanas;
SELECT * FROM Vista_Bancos;
SELECT * FROM Vista_TotalTransfusionesPorReceptor;