-- CREAR BASE DE DATOS
CREATE DATABASE taller_mecanico;
USE taller_mecanico;

-- =========================
-- TABLA USUARIO
-- =========================
CREATE TABLE usuario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    documento VARCHAR(20),
    telefono VARCHAR(20),
    correo VARCHAR(100) UNIQUE,
    pass VARCHAR(50),
    rol VARCHAR(20) 
);

-- =========================
-- TABLA CLIENTE
-- =========================
CREATE TABLE cliente (
    cedula VARCHAR(20) PRIMARY KEY,
    nombre VARCHAR(100),
    telefono VARCHAR(20),
    correo VARCHAR(100)
);

-- =========================
-- TABLA PRODUCTO
-- =========================
CREATE TABLE producto (
    id INT PRIMARY KEY,
    descripcion VARCHAR(100),
    precio DOUBLE,
    stock INT
);

-- =========================
-- TABLA VEHICULO
-- =========================
CREATE TABLE vehiculo (
    id_vehiculo INT AUTO_INCREMENT PRIMARY KEY,
    placa VARCHAR(20),
    marca VARCHAR(50),
    modelo VARCHAR(50),
    cedula_cliente VARCHAR(20),
    FOREIGN KEY (cedula_cliente) REFERENCES cliente(cedula)
);

-- =========================
-- TABLA FACTURA
-- =========================
CREATE TABLE factura (
    id_factura INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATETIME,
    cedula_cliente VARCHAR(20),
    total DOUBLE,
    FOREIGN KEY (cedula_cliente) REFERENCES cliente(cedula)
);

-- =========================
-- TABLA DETALLE FACTURA
-- =========================
CREATE TABLE detalle_factura (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_factura INT,
    id_producto INT,
    cantidad INT,
    subtotal DOUBLE,
    FOREIGN KEY (id_factura) REFERENCES factura(id_factura),
    FOREIGN KEY (id_producto) REFERENCES producto(id)
);

-- =========================
-- TABLA REPARACION
-- =========================
CREATE TABLE reparacion (
    id_reparacion INT AUTO_INCREMENT PRIMARY KEY,
    id_vehiculo INT,
    descripcion VARCHAR(200),
    costo DOUBLE,
    FOREIGN KEY (id_vehiculo) REFERENCES vehiculo(id_vehiculo)
);

-- =========================
-- PROCEDURES (g_)
-- =========================

DELIMITER //

CREATE PROCEDURE g_usuario(
    IN pnombre VARCHAR(100),
    IN pdocumento VARCHAR(20),
    IN ptelefono VARCHAR(20),
    IN pcorreo VARCHAR(100),
    IN ppass VARCHAR(50),
    IN prol VARCHAR(20)
)
BEGIN
    INSERT INTO usuario(nombre, documento, telefono, correo, pass, rol)
    VALUES(pnombre, pdocumento, ptelefono, pcorreo, ppass, prol);
END //

CREATE PROCEDURE g_cliente(
    IN pcedula VARCHAR(20),
    IN pnombre VARCHAR(100),
    IN ptelefono VARCHAR(20),
    IN pcorreo VARCHAR(100)
)
BEGIN
    INSERT INTO cliente VALUES(pcedula, pnombre, ptelefono, pcorreo);
END //

CREATE PROCEDURE g_producto(
    IN pid INT,
    IN pdesc VARCHAR(100),
    IN pprecio DOUBLE,
    IN pstock INT
)
BEGIN
    INSERT INTO producto VALUES(pid, pdesc, pprecio, pstock);
END //

CREATE PROCEDURE g_vehiculo(
    IN pplaca VARCHAR(20),
    IN pmarca VARCHAR(50),
    IN pmodelo VARCHAR(50),
    IN pcedula VARCHAR(20)
)
BEGIN
    INSERT INTO vehiculo(placa, marca, modelo, cedula_cliente)
    VALUES(pplaca, pmarca, pmodelo, pcedula);
END //

CREATE PROCEDURE g_detalle_factura(
    IN pidFactura INT,
    IN pidProducto INT,
    IN pcantidad INT,
    IN psubtotal DOUBLE
)
BEGIN
    INSERT INTO detalle_factura(id_factura, id_producto, cantidad, subtotal)
    VALUES(pidFactura, pidProducto, pcantidad, psubtotal);
END //

DELIMITER ;

-- =========================
-- INSERTS DE PRUEBA
-- =========================

-- USUARIOS
CALL g_usuario('Juan Perez', '1001', '3001111111', 'juan@mail.com', '1234', 'ADMIN');
CALL g_usuario('Maria Lopez', '1002', '3002222222', 'maria@mail.com', '1234', 'ADMIN');
CALL g_usuario('Carlos Ruiz', '1003', '3003333333', 'carlos@mail.com', '1234', 'ADMIN');

CALL g_usuario('Ana Torres', '2001', '3004444444', 'ana@mail.com', '1234', 'CAJERO');
CALL g_usuario('Luis Gomez', '2002', '3005555555', 'luis@mail.com', '1234', 'CAJERO');
CALL g_usuario('Sofia Diaz', '2003', '3006666666', 'sofia@mail.com', '1234', 'CAJERO');

-- CLIENTES
INSERT INTO cliente VALUES ('1001', 'Juan Perez', '300123', 'juan@mail.com');
INSERT INTO cliente VALUES ('1002', 'Maria Lopez', '300456', 'maria@mail.com');

-- PRODUCTOS
INSERT INTO producto VALUES (1, 'Filtro de aceite', 25000, 10);
INSERT INTO producto VALUES (2, 'Pastillas de freno', 80000, 5);
INSERT INTO producto VALUES (3, 'Aceite motor', 40000, 20);

-- VEHICULOS
INSERT INTO vehiculo (placa, marca, modelo, cedula_cliente) 
VALUES ('ABC123', 'Toyota', 'Corolla', '1001');

-- REPARACIONES
INSERT INTO reparacion (id_vehiculo, descripcion, costo)
VALUES (1, 'Cambio de aceite', 80000);