drop database sistema_de_facturacion;
create database Sistema_de_Facturacion;

use Sistema_de_Facturacion;

CREATE TABLE usuario (
    id_user INT PRIMARY KEY AUTO_INCREMENT,
    user VARCHAR(50),
    pass VARCHAR(50),
    id_profile INT
);

CREATE TABLE cliente (
    cedula VARCHAR(20) PRIMARY KEY,
    nombre VARCHAR(100),
    telefono VARCHAR(20),
    correo VARCHAR(100)
);

CREATE TABLE vehiculo (
    id_vehiculo INT PRIMARY KEY AUTO_INCREMENT,
    placa VARCHAR(10),
    marca VARCHAR(50),
    modelo VARCHAR(50),
    cedula_cliente VARCHAR(20),
    FOREIGN KEY (cedula_cliente) REFERENCES cliente(cedula)
);

CREATE TABLE reparacion (
    id_reparacion INT PRIMARY KEY AUTO_INCREMENT,
    fecha DATE,
    descripcion TEXT,
    costo DOUBLE,
    id_vehiculo INT,
    FOREIGN KEY (id_vehiculo) REFERENCES vehiculo(id_vehiculo)
);

CREATE TABLE producto (
    id INT PRIMARY KEY,
    descripcion VARCHAR(100),
    precio DOUBLE,
    stock INT
);

CREATE TABLE factura (
    id_factura INT PRIMARY KEY AUTO_INCREMENT,
    fecha DATE,
    cedula_cliente VARCHAR(20),
    total DOUBLE,
    FOREIGN KEY (cedula_cliente) REFERENCES cliente(cedula)
);

CREATE TABLE detalle_factura (
    id_detalle INT PRIMARY KEY AUTO_INCREMENT,
    id_factura INT,
    id_producto INT,
    cantidad INT,
    subtotal DOUBLE,
    FOREIGN KEY (id_factura) REFERENCES factura(id_factura),
    FOREIGN KEY (id_producto) REFERENCES producto(id)
);

delimiter //


CREATE PROCEDURE g_usuario(
    IN p_user VARCHAR(50),
    IN p_pass VARCHAR(50),
    IN p_id_profile INT
)
BEGIN
    INSERT INTO usuario (user, pass, id_profile)
    VALUES (p_user, p_pass, p_id_profile);
END //

CREATE PROCEDURE g_cliente(
    IN p_cedula VARCHAR(20),
    IN p_nombre VARCHAR(100),
    IN p_telefono VARCHAR(20),
    IN p_correo VARCHAR(100)
)
BEGIN
    INSERT INTO cliente (cedula, nombre, telefono, correo)
    VALUES (p_cedula, p_nombre, p_telefono, p_correo);
END //

CREATE PROCEDURE g_vehiculo(
    IN p_placa VARCHAR(10),
    IN p_marca VARCHAR(50),
    IN p_modelo VARCHAR(50),
    IN p_cedula_cliente VARCHAR(20)
)
BEGIN
    INSERT INTO vehiculo (placa, marca, modelo, cedula_cliente)
    VALUES (p_placa, p_marca, p_modelo, p_cedula_cliente);
END //

CREATE PROCEDURE g_reparacion(
    IN p_fecha DATE,
    IN p_descripcion TEXT,
    IN p_costo DOUBLE,
    IN p_id_vehiculo INT
)
BEGIN
    INSERT INTO reparacion (fecha, descripcion, costo, id_vehiculo)
    VALUES (p_fecha, p_descripcion, p_costo, p_id_vehiculo);
END //

CREATE PROCEDURE g_producto(
    IN p_id INT,
    IN p_descripcion VARCHAR(100),
    IN p_precio DOUBLE,
    IN p_stock INT
)
BEGIN
    INSERT INTO producto (id, descripcion, precio, stock)
    VALUES (p_id, p_descripcion, p_precio, p_stock);
END //



CREATE PROCEDURE g_factura(
    IN p_fecha DATE,
    IN p_cedula_cliente VARCHAR(20),
    IN p_total DOUBLE
)
BEGIN
    INSERT INTO factura (fecha, cedula_cliente, total)
    VALUES (p_fecha, p_cedula_cliente, p_total);
END //

CREATE PROCEDURE g_detalle_factura(
    IN p_id_factura INT,
    IN p_id_producto INT,
    IN p_cantidad INT,
    IN p_subtotal DOUBLE
)
BEGIN
    INSERT INTO detalle_factura (id_factura, id_producto, cantidad, subtotal)
    VALUES (p_id_factura, p_id_producto, p_cantidad, p_subtotal);
END //


SELECT * FROM usuario;//




