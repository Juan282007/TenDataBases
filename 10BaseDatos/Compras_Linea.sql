-- ================== CREACIÓN BASE DE DATOS ==================
CREATE DATABASE ComprasLinea;
GO
USE ComprasLinea;
GO

-- ================== PROCEDIMIENTO ==================
CREATE PROCEDURE CrearBaseDeDatosComprasLinea
AS
BEGIN
    -- Borrar tablas en orden inverso
    IF OBJECT_ID('Producto_Pedido','U') IS NOT NULL DROP TABLE Producto_Pedido;
    IF OBJECT_ID('Cliente_Direccion','U') IS NOT NULL DROP TABLE Cliente_Direccion;
    IF OBJECT_ID('Pedido','U') IS NOT NULL DROP TABLE Pedido;
    IF OBJECT_ID('Producto','U') IS NOT NULL DROP TABLE Producto;
    IF OBJECT_ID('MetodoPago','U') IS NOT NULL DROP TABLE MetodoPago;
    IF OBJECT_ID('Direccion','U') IS NOT NULL DROP TABLE Direccion;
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

    -- Dirección
    CREATE TABLE Direccion (
        id_direccion INT PRIMARY KEY IDENTITY(1,1),
        direccion VARCHAR(150),
        ciudad VARCHAR(50),
        pais VARCHAR(50)
    );

    -- Cliente_Direccion
    CREATE TABLE Cliente_Direccion (
        id_cliente INT FOREIGN KEY REFERENCES Cliente(id_cliente),
        id_direccion INT FOREIGN KEY REFERENCES Direccion(id_direccion),
        tipo VARCHAR(50),
        PRIMARY KEY(id_cliente,id_direccion)
    );

    -- Producto
    CREATE TABLE Producto (
        id_producto INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(100),
        descripcion VARCHAR(200),
        precio DECIMAL(10,2),
        stock INT
    );

    -- Método de Pago
    CREATE TABLE MetodoPago (
        id_metodoPago INT PRIMARY KEY IDENTITY(1,1),
        tipo VARCHAR(50),
        detalles VARCHAR(100)
    );

    -- Pedido
    CREATE TABLE Pedido (
        id_pedido INT PRIMARY KEY IDENTITY(1,1),
        fecha DATE,
        total DECIMAL(12,2),
        id_cliente INT FOREIGN KEY REFERENCES Cliente(id_cliente),
        id_metodoPago INT FOREIGN KEY REFERENCES MetodoPago(id_metodoPago)
    );

    -- Producto_Pedido
    CREATE TABLE Producto_Pedido (
        id_pedido INT FOREIGN KEY REFERENCES Pedido(id_pedido),
        id_producto INT FOREIGN KEY REFERENCES Producto(id_producto),
        cantidad INT,
        PRIMARY KEY(id_pedido,id_producto)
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

    -- Direcciones
    INSERT INTO Direccion(direccion,ciudad,pais) VALUES
    ('Direccion1','Ciudad1','Pais1'),
    ('Direccion2','Ciudad2','Pais2'),
    ('Direccion3','Ciudad3','Pais3'),
    ('Direccion4','Ciudad4','Pais4'),
    ('Direccion5','Ciudad5','Pais5'),
    ('Direccion6','Ciudad6','Pais6'),
    ('Direccion7','Ciudad7','Pais7'),
    ('Direccion8','Ciudad8','Pais8'),
    ('Direccion9','Ciudad9','Pais9'),
    ('Direccion10','Ciudad10','Pais10');

    -- Cliente_Direccion
    INSERT INTO Cliente_Direccion(id_cliente,id_direccion,tipo) VALUES
    (1,1,'Envio'),
    (2,2,'Envio'),
    (3,3,'Envio'),
    (4,4,'Envio'),
    (5,5,'Envio'),
    (6,6,'Envio'),
    (7,7,'Envio'),
    (8,8,'Envio'),
    (9,9,'Envio'),
    (10,10,'Envio');

    -- Productos
    INSERT INTO Producto(nombre,descripcion,precio,stock) VALUES
    ('Producto1','Descripcion1',1001,50),
    ('Producto2','Descripcion2',1002,51),
    ('Producto3','Descripcion3',1003,52),
    ('Producto4','Descripcion4',1004,53),
    ('Producto5','Descripcion5',1005,54),
    ('Producto6','Descripcion6',1006,55),
    ('Producto7','Descripcion7',1007,56),
    ('Producto8','Descripcion8',1008,57),
    ('Producto9','Descripcion9',1009,58),
    ('Producto10','Descripcion10',1010,59);

    -- Métodos de pago
    INSERT INTO MetodoPago(tipo,detalles) VALUES
    ('Pago1','Detalle1'),
    ('Pago2','Detalle2'),
    ('Pago3','Detalle3'),
    ('Pago4','Detalle4'),
    ('Pago5','Detalle5'),
    ('Pago6','Detalle6'),
    ('Pago7','Detalle7'),
    ('Pago8','Detalle8'),
    ('Pago9','Detalle9'),
    ('Pago10','Detalle10');

    -- Pedidos
    INSERT INTO Pedido(fecha,total,id_cliente,id_metodoPago) VALUES
    ('2025-02-01',2001,1,1),
    ('2025-02-02',2002,2,2),
    ('2025-02-03',2003,3,3),
    ('2025-02-04',2004,4,4),
    ('2025-02-05',2005,5,5),
    ('2025-02-06',2006,6,6),
    ('2025-02-07',2007,7,7),
    ('2025-02-08',2008,8,8),
    ('2025-02-09',2009,9,9),
    ('2025-02-10',2010,10,10);

    -- Producto_Pedido
    INSERT INTO Producto_Pedido(id_pedido,id_producto,cantidad) VALUES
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
END;
GO

-- Ejecutar el procedimiento
EXEC CrearBaseDeDatosComprasLinea;
GO

-- ================== VISTAS ==================

-- Vista 1: Pedidos con clientes
CREATE VIEW Vista_Pedidos_Clientes AS
SELECT p.id_pedido, c.nombre AS Cliente, p.fecha, p.total
FROM Pedido p
JOIN Cliente c ON p.id_cliente = c.id_cliente;
GO

-- Vista 2: Productos en pedidos
CREATE VIEW Vista_Productos_Pedidos AS
SELECT pp.id_pedido, pr.nombre AS Producto, pp.cantidad
FROM Producto_Pedido pp
JOIN Producto pr ON pp.id_producto = pr.id_producto;
GO

-- Vista 3: Pedidos con método de pago
CREATE VIEW Vista_Pedidos_MetodoPago AS
SELECT p.id_pedido, mp.tipo AS MetodoPago, mp.detalles, p.total
FROM Pedido p
JOIN MetodoPago mp ON p.id_metodoPago = mp.id_metodoPago;
GO

-- Vista 4: Clientes con direcciones
CREATE VIEW Vista_Clientes_Direcciones AS
SELECT c.nombre, d.direccion, d.ciudad, d.pais, cd.tipo
FROM Cliente c
JOIN Cliente_Direccion cd ON c.id_cliente = cd.id_cliente
JOIN Direccion d ON cd.id_direccion = d.id_direccion;
GO

-- Vista 5: Total de pedidos por cliente
CREATE VIEW Vista_TotalPedidosPorCliente AS
SELECT c.nombre, COUNT(p.id_pedido) AS TotalPedidos
FROM Cliente c
LEFT JOIN Pedido p ON c.id_cliente = p.id_cliente
GROUP BY c.nombre;
GO

-- ================== CONSULTAS DE PRUEBA ==================
SELECT * FROM Vista_Pedidos_Clientes;
SELECT * FROM Vista_Productos_Pedidos;
SELECT * FROM Vista_Pedidos_MetodoPago;
SELECT * FROM Vista_Clientes_Direcciones;
SELECT * FROM Vista_TotalPedidosPorCliente;