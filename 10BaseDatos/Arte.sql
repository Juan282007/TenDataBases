-- ================== CREACIÓN DE BASE DE DATOS ==================
CREATE DATABASE Arte;
GO
USE Arte;
GO

-- ================== PROCEDIMIENTO (solo borra tablas) ==================
CREATE OR ALTER PROCEDURE CrearBaseDatos
AS
BEGIN
    -- Borrar tablas en orden inverso de dependencias
    IF OBJECT_ID('Obra_Exposicion','U') IS NOT NULL DROP TABLE Obra_Exposicion;
    IF OBJECT_ID('Obra_Artista','U') IS NOT NULL DROP TABLE Obra_Artista;
    IF OBJECT_ID('Venta','U') IS NOT NULL DROP TABLE Venta;
    IF OBJECT_ID('Obra','U') IS NOT NULL DROP TABLE Obra;
    IF OBJECT_ID('Artista','U') IS NOT NULL DROP TABLE Artista;
    IF OBJECT_ID('Exposicion','U') IS NOT NULL DROP TABLE Exposicion;
    IF OBJECT_ID('Cliente','U') IS NOT NULL DROP TABLE Cliente;
END;
GO

-- Ejecutar para limpiar la BD (si quieres)
EXEC CrearBaseDatos;
GO

-- ================== CREACIÓN DE TABLAS ==================
CREATE TABLE Artista (
    id_artista INT PRIMARY KEY IDENTITY(1,1),
    nombre VARCHAR(100),
    nacionalidad VARCHAR(50),
    fecha_nacimiento DATE
);

CREATE TABLE Obra (
    id_obra INT PRIMARY KEY IDENTITY(1,1),
    titulo VARCHAR(150),
    anio_creacion INT,
    tecnica VARCHAR(100),
    valor_estimado DECIMAL(12,2)
);

CREATE TABLE Exposicion (
    id_exposicion INT PRIMARY KEY IDENTITY(1,1),
    nombre VARCHAR(100),
    fecha_inicio DATE,
    fecha_fin DATE,
    lugar VARCHAR(100)
);

CREATE TABLE Cliente (
    id_cliente INT PRIMARY KEY IDENTITY(1,1),
    nombre VARCHAR(100),
    correo VARCHAR(100),
    telefono VARCHAR(20)
);

CREATE TABLE Venta (
    id_venta INT PRIMARY KEY IDENTITY(1,1),
    id_cliente INT FOREIGN KEY REFERENCES Cliente(id_cliente),
    id_obra INT FOREIGN KEY REFERENCES Obra(id_obra),
    fecha_venta DATE,
    monto DECIMAL(12,2)
);

CREATE TABLE Obra_Artista (
    id_obra INT FOREIGN KEY REFERENCES Obra(id_obra),
    id_artista INT FOREIGN KEY REFERENCES Artista(id_artista),
    rol VARCHAR(50),
    PRIMARY KEY(id_obra,id_artista)
);

CREATE TABLE Obra_Exposicion (
    id_obra INT FOREIGN KEY REFERENCES Obra(id_obra),
    id_exposicion INT FOREIGN KEY REFERENCES Exposicion(id_exposicion),
    PRIMARY KEY(id_obra,id_exposicion)
);
GO

-- ================== INSERTAR DATOS ==================

-- Artistas
INSERT INTO Artista(nombre,nacionalidad,fecha_nacimiento) VALUES
('Artista1','Colombiana','1980-01-01'),
('Artista2','Mexicana','1981-01-01'),
('Artista3','Argentina','1982-01-01'),
('Artista4','Peruana','1983-01-01'),
('Artista5','Chilena','1984-01-01'),
('Artista6','Colombiana','1985-01-01'),
('Artista7','Mexicana','1986-01-01'),
('Artista8','Argentina','1987-01-01'),
('Artista9','Peruana','1988-01-01'),
('Artista10','Chilena','1989-01-01');

-- Obras
INSERT INTO Obra(titulo,anio_creacion,tecnica,valor_estimado) VALUES
('Obra1',2001,'Óleo',1000001),
('Obra2',2002,'Acrílico',1000002),
('Obra3',2003,'Acuarela',1000003),
('Obra4',2004,'Tinta',1000004),
('Obra5',2005,'Mixta',1000005),
('Obra6',2006,'Óleo',1000006),
('Obra7',2007,'Acrílico',1000007),
('Obra8',2008,'Acuarela',1000008),
('Obra9',2009,'Tinta',1000009),
('Obra10',2010,'Mixta',1000010);

-- Exposiciones
INSERT INTO Exposicion(nombre,fecha_inicio,fecha_fin,lugar) VALUES
('Expo1','2025-01-01','2025-01-10','Ciudad1'),
('Expo2','2025-02-01','2025-02-10','Ciudad2'),
('Expo3','2025-03-01','2025-03-10','Ciudad3'),
('Expo4','2025-04-01','2025-04-10','Ciudad4'),
('Expo5','2025-05-01','2025-05-10','Ciudad5'),
('Expo6','2025-06-01','2025-06-10','Ciudad6'),
('Expo7','2025-07-01','2025-07-10','Ciudad7'),
('Expo8','2025-08-01','2025-08-10','Ciudad8'),
('Expo9','2025-09-01','2025-09-10','Ciudad9'),
('Expo10','2025-10-01','2025-10-10','Ciudad10');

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

-- Ventas
INSERT INTO Venta(id_cliente,id_obra,fecha_venta,monto) VALUES
(1,1,'2025-02-01',1200001),
(2,2,'2025-02-02',1200002),
(3,3,'2025-02-03',1200003),
(4,4,'2025-02-04',1200004),
(5,5,'2025-02-05',1200005),
(6,6,'2025-02-06',1200006),
(7,7,'2025-02-07',1200007),
(8,8,'2025-02-08',1200008),
(9,9,'2025-02-09',1200009),
(10,10,'2025-02-10',1200010);

-- Obra_Artista
INSERT INTO Obra_Artista(id_obra,id_artista,rol) VALUES
(1,1,'Pintor1'),
(2,2,'Pintor2'),
(3,3,'Pintor3'),
(4,4,'Pintor4'),
(5,5,'Pintor5'),
(6,6,'Pintor6'),
(7,7,'Pintor7'),
(8,8,'Pintor8'),
(9,9,'Pintor9'),
(10,10,'Pintor10');

-- Obra_Exposicion
INSERT INTO Obra_Exposicion(id_obra,id_exposicion) VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,5),
(6,6),
(7,7),
(8,8),
(9,9),
(10,10);
GO

-- ================== CREACIÓN DE VISTAS ==================

-- Vista 1: Obras con su artista
CREATE VIEW Vista_Obras_Artistas AS
SELECT o.titulo, a.nombre AS Artista, a.nacionalidad
FROM Obra o
JOIN Obra_Artista oa ON o.id_obra = oa.id_obra
JOIN Artista a ON oa.id_artista = a.id_artista;
GO

-- Vista 2: Obras con exposiciones
CREATE VIEW Vista_Obras_Exposiciones AS
SELECT o.titulo, e.nombre AS Exposicion, e.lugar
FROM Obra o
JOIN Obra_Exposicion oe ON o.id_obra = oe.id_obra
JOIN Exposicion e ON oe.id_exposicion = e.id_exposicion;
GO

-- Vista 3: Ventas con clientes
CREATE VIEW Vista_Ventas_Clientes AS
SELECT v.id_venta, c.nombre AS Cliente, o.titulo AS Obra, v.monto
FROM Venta v
JOIN Cliente c ON v.id_cliente = c.id_cliente
JOIN Obra o ON v.id_obra = o.id_obra;
GO

-- Vista 4: Total ventas por cliente
CREATE VIEW Vista_TotalVentasPorCliente AS
SELECT c.nombre, SUM(v.monto) AS TotalGastado
FROM Cliente c
JOIN Venta v ON c.id_cliente = v.id_cliente
GROUP BY c.nombre;
GO

-- Vista 5: Valor estimado vs valor de venta
CREATE VIEW Vista_ComparacionValores AS
SELECT o.titulo, o.valor_estimado, v.monto AS Valor_Venta
FROM Obra o
JOIN Venta v ON o.id_obra = v.id_obra;
GO

-- ================== CONSULTAS DE PRUEBA ==================
SELECT * FROM Vista_Obras_Artistas;
SELECT * FROM Vista_Obras_Exposiciones;
SELECT * FROM Vista_Ventas_Clientes;
SELECT * FROM Vista_TotalVentasPorCliente;
SELECT * FROM Vista_ComparacionValores;
GO
