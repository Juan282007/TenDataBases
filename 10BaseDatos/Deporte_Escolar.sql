-- ================== CREACIÓN BASE DE DATOS ==================
CREATE DATABASE DeporteEscolar;
GO
USE DeporteEscolar;
GO

-- ================== PROCEDIMIENTO ==================
CREATE PROCEDURE CrearBaseDatos
AS
BEGIN
    -- Borrar tablas en orden inverso
    IF OBJECT_ID('DeporteProfesor','U') IS NOT NULL DROP TABLE DeporteProfesor;
    IF OBJECT_ID('EventoEstudiante','U') IS NOT NULL DROP TABLE EventoEstudiante;
    IF OBJECT_ID('Resultado','U') IS NOT NULL DROP TABLE Resultado;
    IF OBJECT_ID('Evento','U') IS NOT NULL DROP TABLE Evento;
    IF OBJECT_ID('Profesor','U') IS NOT NULL DROP TABLE Profesor;
    IF OBJECT_ID('Deporte','U') IS NOT NULL DROP TABLE Deporte;
    IF OBJECT_ID('Estudiante','U') IS NOT NULL DROP TABLE Estudiante;
    END;
    GO
    -- Estudiante
    CREATE TABLE Estudiante (
        id_estudiante INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100),
        grado VARCHAR(20),
        edad INT
    );

    -- Deporte
    CREATE TABLE Deporte (
        id_deporte INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100),
        categoria VARCHAR(50)
    );

    -- Profesor
    CREATE TABLE Profesor (
        id_profesor INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100),
        especialidad VARCHAR(100),
        correo VARCHAR(100)
    );

    -- Evento
    CREATE TABLE Evento (
        id_evento INT PRIMARY KEY IDENTITY(1,1),
        nombre_evento VARCHAR(100),
        fecha DATE,
        lugar VARCHAR(100)
    );

    -- Resultado
    CREATE TABLE Resultado (
        id_resultado INT PRIMARY KEY IDENTITY(1,1),
        posicion INT,
        observaciones VARCHAR(200)
    );

    -- EventoEstudiante
    CREATE TABLE EventoEstudiante (
        id_evento INT FOREIGN KEY REFERENCES Evento(id_evento),
        id_estudiante INT FOREIGN KEY REFERENCES Estudiante(id_estudiante),
        id_resultado INT FOREIGN KEY REFERENCES Resultado(id_resultado),
        PRIMARY KEY(id_evento,id_estudiante,id_resultado)
    );

    -- DeporteProfesor
    CREATE TABLE DeporteProfesor (
        id_deporte INT FOREIGN KEY REFERENCES Deporte(id_deporte),
        id_profesor INT FOREIGN KEY REFERENCES Profesor(id_profesor),
        rol VARCHAR(50),
        PRIMARY KEY(id_deporte,id_profesor)
    );

    -- ================== INSERTAR DATOS ==================
    -- Estudiantes
    INSERT INTO Estudiante(nombre,grado,edad) VALUES
    ('Estudiante1','Grado1',11),
    ('Estudiante2','Grado2',12),
    ('Estudiante3','Grado3',13),
    ('Estudiante4','Grado4',14),
    ('Estudiante5','Grado5',15),
    ('Estudiante6','Grado6',16),
    ('Estudiante7','Grado7',17),
    ('Estudiante8','Grado8',18),
    ('Estudiante9','Grado9',19),
    ('Estudiante10','Grado10',20);

    -- Deportes
    INSERT INTO Deporte(nombre,categoria) VALUES
    ('Deporte1','Categoria1'),
    ('Deporte2','Categoria2'),
    ('Deporte3','Categoria3'),
    ('Deporte4','Categoria4'),
    ('Deporte5','Categoria5'),
    ('Deporte6','Categoria6'),
    ('Deporte7','Categoria7'),
    ('Deporte8','Categoria8'),
    ('Deporte9','Categoria9'),
    ('Deporte10','Categoria10');

    -- Profesores
    INSERT INTO Profesor(nombre,especialidad,correo) VALUES
    ('Profesor1','Especialidad1','prof1@mail.com'),
    ('Profesor2','Especialidad2','prof2@mail.com'),
    ('Profesor3','Especialidad3','prof3@mail.com'),
    ('Profesor4','Especialidad4','prof4@mail.com'),
    ('Profesor5','Especialidad5','prof5@mail.com'),
    ('Profesor6','Especialidad6','prof6@mail.com'),
    ('Profesor7','Especialidad7','prof7@mail.com'),
    ('Profesor8','Especialidad8','prof8@mail.com'),
    ('Profesor9','Especialidad9','prof9@mail.com'),
    ('Profesor10','Especialidad10','prof10@mail.com');

    -- Eventos
    INSERT INTO Evento(nombre_evento,fecha,lugar) VALUES
    ('Evento1','2025-01-01','Lugar1'),
    ('Evento2','2025-01-02','Lugar2'),
    ('Evento3','2025-01-03','Lugar3'),
    ('Evento4','2025-01-04','Lugar4'),
    ('Evento5','2025-01-05','Lugar5'),
    ('Evento6','2025-01-06','Lugar6'),
    ('Evento7','2025-01-07','Lugar7'),
    ('Evento8','2025-01-08','Lugar8'),
    ('Evento9','2025-01-09','Lugar9'),
    ('Evento10','2025-01-10','Lugar10');

    -- Resultados
    INSERT INTO Resultado(posicion,observaciones) VALUES
    (1,'Observacion1'),
    (2,'Observacion2'),
    (3,'Observacion3'),
    (4,'Observacion4'),
    (5,'Observacion5'),
    (6,'Observacion6'),
    (7,'Observacion7'),
    (8,'Observacion8'),
    (9,'Observacion9'),
    (10,'Observacion10');

    -- EventoEstudiante
    INSERT INTO EventoEstudiante(id_evento,id_estudiante,id_resultado) VALUES
    (1,1,1),
    (2,2,2),
    (3,3,3),
    (4,4,4),
    (5,5,5),
    (6,6,6),
    (7,7,7),
    (8,8,8),
    (9,9,9),
    (10,10,10);

    -- DeporteProfesor
    INSERT INTO DeporteProfesor(id_deporte,id_profesor,rol) VALUES
    (1,1,'Entrenador'),
    (2,2,'Asistente'),
    (3,3,'Entrenador'),
    (4,4,'Asistente'),
    (5,5,'Entrenador'),
    (6,6,'Asistente'),
    (7,7,'Entrenador'),
    (8,8,'Asistente'),
    (9,9,'Entrenador'),
    (10,10,'Asistente');
END;
GO

-- Ejecutar el procedimiento
EXEC CrearBaseDatos;
GO

-- ================== VISTAS ==================

-- Vista 1: Estudiantes con sus eventos y resultados
CREATE VIEW Vista_Eventos_Estudiantes AS
SELECT e.id_evento, ev.nombre_evento, es.nombre AS Estudiante, r.posicion, r.observaciones
FROM EventoEstudiante e
JOIN Evento ev ON e.id_evento = ev.id_evento
JOIN Estudiante es ON e.id_estudiante = es.id_estudiante
JOIN Resultado r ON e.id_resultado = r.id_resultado;
GO

-- Vista 2: Profesores y deportes
CREATE VIEW Vista_Profesores_Deportes AS
SELECT d.nombre AS Deporte, p.nombre AS Profesor, dp.rol
FROM DeporteProfesor dp
JOIN Deporte d ON dp.id_deporte = d.id_deporte
JOIN Profesor p ON dp.id_profesor = p.id_profesor;
GO

-- Vista 3: Eventos organizados
CREATE VIEW Vista_Eventos AS
SELECT id_evento, nombre_evento, fecha, lugar
FROM Evento;
GO

-- Vista 4: Estudiantes registrados
CREATE VIEW Vista_Estudiantes AS
SELECT id_estudiante, nombre, grado, edad
FROM Estudiante;
GO

-- Vista 5: Total estudiantes por evento
CREATE VIEW Vista_TotalEstudiantesPorEvento AS
SELECT ev.nombre_evento, COUNT(ee.id_estudiante) AS TotalEstudiantes
FROM Evento ev
LEFT JOIN EventoEstudiante ee ON ev.id_evento = ee.id_evento
GROUP BY ev.nombre_evento;
GO

-- ================== CONSULTAS DE PRUEBA ==================
SELECT * FROM Vista_Eventos_Estudiantes;
SELECT * FROM Vista_Profesores_Deportes;
SELECT * FROM Vista_Eventos;
SELECT * FROM Vista_Estudiantes;
SELECT * FROM Vista_TotalEstudiantesPorEvento;