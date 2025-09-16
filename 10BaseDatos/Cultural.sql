-- ================== CREACIÓN BASE DE DATOS ==================
CREATE DATABASE Cultural;
GO
USE Cultural;
GO

-- ================== PROCEDIMIENTO ==================
CREATE PROCEDURE CrearBaseDatos
AS
BEGIN
    -- Borrar tablas en orden inverso
    IF OBJECT_ID('EventoOrganizador','U') IS NOT NULL DROP TABLE EventoOrganizador;
    IF OBJECT_ID('EventoArtista','U') IS NOT NULL DROP TABLE EventoArtista;
    IF OBJECT_ID('Entrada','U') IS NOT NULL DROP TABLE Entrada;
    IF OBJECT_ID('Asistente','U') IS NOT NULL DROP TABLE Asistente;
    IF OBJECT_ID('Organizador','U') IS NOT NULL DROP TABLE Organizador;
    IF OBJECT_ID('Artista','U') IS NOT NULL DROP TABLE Artista;
    IF OBJECT_ID('Evento','U') IS NOT NULL DROP TABLE Evento;
    END;
    GO
    -- Evento
    CREATE TABLE Evento (
        id_evento INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100),
        tipo VARCHAR(50),
        fecha DATE,
        hora TIME,
        lugar VARCHAR(100)
    );

    -- Artista
    CREATE TABLE Artista (
        id_artista INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100),
        especialidad VARCHAR(50),
        nacionalidad VARCHAR(50)
    );

    -- Organizador
    CREATE TABLE Organizador (
        id_organizador INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100),
        contacto VARCHAR(50),
        correo VARCHAR(100)
    );

    -- Asistente
    CREATE TABLE Asistente (
        id_asistente INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100),
        correo VARCHAR(100),
        edad INT
    );

    -- Entrada
    CREATE TABLE Entrada (
        id_entrada INT PRIMARY KEY IDENTITY(1,1),
        precio DECIMAL(10,2),
        tipo VARCHAR(50),
        disponibilidad INT,
        id_evento INT FOREIGN KEY REFERENCES Evento(id_evento)
    );

    -- Evento_Artista
    CREATE TABLE EventoArtista (
        id_evento INT FOREIGN KEY REFERENCES Evento(id_evento),
        id_artista INT FOREIGN KEY REFERENCES Artista(id_artista),
        rol VARCHAR(50),
        PRIMARY KEY(id_evento,id_artista)
    );

    -- Evento_Organizador
    CREATE TABLE EventoOrganizador (
        id_evento INT FOREIGN KEY REFERENCES Evento(id_evento),
        id_organizador INT FOREIGN KEY REFERENCES Organizador(id_organizador),
        responsabilidad VARCHAR(100),
        PRIMARY KEY(id_evento,id_organizador)
    );

    -- ================== INSERTAR DATOS ==================
    -- Eventos (incrementando en 1)
    INSERT INTO Evento(nombre,tipo,fecha,hora,lugar) VALUES
    ('Evento1','Tipo1','2025-01-01','10:00:00','Lugar1'),
    ('Evento2','Tipo2','2025-01-02','11:00:00','Lugar2'),
    ('Evento3','Tipo3','2025-01-03','12:00:00','Lugar3'),
    ('Evento4','Tipo4','2025-01-04','13:00:00','Lugar4'),
    ('Evento5','Tipo5','2025-01-05','14:00:00','Lugar5'),
    ('Evento6','Tipo6','2025-01-06','15:00:00','Lugar6'),
    ('Evento7','Tipo7','2025-01-07','16:00:00','Lugar7'),
    ('Evento8','Tipo8','2025-01-08','17:00:00','Lugar8'),
    ('Evento9','Tipo9','2025-01-09','18:00:00','Lugar9'),
    ('Evento10','Tipo10','2025-01-10','19:00:00','Lugar10');

    -- Artistas
    INSERT INTO Artista(nombre,especialidad,nacionalidad) VALUES
    ('Artista1','Especialidad1','Pais1'),
    ('Artista2','Especialidad2','Pais2'),
    ('Artista3','Especialidad3','Pais3'),
    ('Artista4','Especialidad4','Pais4'),
    ('Artista5','Especialidad5','Pais5'),
    ('Artista6','Especialidad6','Pais6'),
    ('Artista7','Especialidad7','Pais7'),
    ('Artista8','Especialidad8','Pais8'),
    ('Artista9','Especialidad9','Pais9'),
    ('Artista10','Especialidad10','Pais10');

    -- Organizadores
    INSERT INTO Organizador(nombre,contacto,correo) VALUES
    ('Organizador1','3000000001','organizador1@mail.com'),
    ('Organizador2','3000000002','organizador2@mail.com'),
    ('Organizador3','3000000003','organizador3@mail.com'),
    ('Organizador4','3000000004','organizador4@mail.com'),
    ('Organizador5','3000000005','organizador5@mail.com'),
    ('Organizador6','3000000006','organizador6@mail.com'),
    ('Organizador7','3000000007','organizador7@mail.com'),
    ('Organizador8','3000000008','organizador8@mail.com'),
    ('Organizador9','3000000009','organizador9@mail.com'),
    ('Organizador10','3000000010','organizador10@mail.com');

    -- Asistentes
    INSERT INTO Asistente(nombre,correo,edad) VALUES
    ('Asistente1','asistente1@mail.com',21),
    ('Asistente2','asistente2@mail.com',22),
    ('Asistente3','asistente3@mail.com',23),
    ('Asistente4','asistente4@mail.com',24),
    ('Asistente5','asistente5@mail.com',25),
    ('Asistente6','asistente6@mail.com',26),
    ('Asistente7','asistente7@mail.com',27),
    ('Asistente8','asistente8@mail.com',28),
    ('Asistente9','asistente9@mail.com',29),
    ('Asistente10','asistente10@mail.com',30);

    -- Entradas
    INSERT INTO Entrada(precio,tipo,disponibilidad,id_evento) VALUES
    (1000,'Tipo1',11,1),
    (2000,'Tipo2',12,2),
    (3000,'Tipo3',13,3),
    (4000,'Tipo4',14,4),
    (5000,'Tipo5',15,5),
    (6000,'Tipo6',16,6),
    (7000,'Tipo7',17,7),
    (8000,'Tipo8',18,8),
    (9000,'Tipo9',19,9),
    (10000,'Tipo10',20,10);

    -- Evento_Artista
    INSERT INTO EventoArtista(id_evento,id_artista,rol) VALUES
    (1,1,'Rol1'),
    (2,2,'Rol2'),
    (3,3,'Rol3'),
    (4,4,'Rol4'),
    (5,5,'Rol5'),
    (6,6,'Rol6'),
    (7,7,'Rol7'),
    (8,8,'Rol8'),
    (9,9,'Rol9'),
    (10,10,'Rol10');

    -- Evento_Organizador
    INSERT INTO EventoOrganizador(id_evento,id_organizador,responsabilidad) VALUES
    (1,1,'Responsabilidad1'),
    (2,2,'Responsabilidad2'),
    (3,3,'Responsabilidad3'),
    (4,4,'Responsabilidad4'),
    (5,5,'Responsabilidad5'),
    (6,6,'Responsabilidad6'),
    (7,7,'Responsabilidad7'),
    (8,8,'Responsabilidad8'),
    (9,9,'Responsabilidad9'),
    (10,10,'Responsabilidad10');
END;
GO

-- Ejecutar el procedimiento
EXEC CrearBaseDatos;
GO

-- ================== VISTAS ==================

-- Vista 1: Eventos con artistas
CREATE VIEW Vista_Eventos_Artistas AS
SELECT e.nombre AS Evento, a.nombre AS Artista, ea.rol
FROM Evento e
JOIN EventoArtista ea ON e.id_evento = ea.id_evento
JOIN Artista a ON ea.id_artista = a.id_artista;
GO

-- Vista 2: Eventos con organizadores
CREATE VIEW Vista_Eventos_Organizadores AS
SELECT e.nombre AS Evento, o.nombre AS Organizador, eo.responsabilidad
FROM Evento e
JOIN EventoOrganizador eo ON e.id_evento = eo.id_evento
JOIN Organizador o ON eo.id_organizador = o.id_organizador;
GO

-- Vista 3: Entradas disponibles por evento
CREATE VIEW Vista_Entradas_Disponibles AS
SELECT e.nombre AS Evento, en.tipo, en.precio, en.disponibilidad
FROM Entrada en
JOIN Evento e ON en.id_evento = e.id_evento;
GO

-- Vista 4: Asistentes registrados
CREATE VIEW Vista_Asistentes AS
SELECT id_asistente, nombre, correo, edad
FROM Asistente;
GO

-- Vista 5: Total de entradas por evento
CREATE VIEW Vista_TotalEntradasPorEvento AS
SELECT e.nombre AS Evento, SUM(en.disponibilidad) AS TotalEntradas
FROM Evento e
JOIN Entrada en ON e.id_evento = en.id_evento
GROUP BY e.nombre;
GO

-- ================== CONSULTAS DE PRUEBA ==================
SELECT * FROM Vista_Eventos_Artistas;
SELECT * FROM Vista_Eventos_Organizadores;
SELECT * FROM Vista_Entradas_Disponibles;
SELECT * FROM Vista_Asistentes;
SELECT * FROM Vista_TotalEntradasPorEvento;