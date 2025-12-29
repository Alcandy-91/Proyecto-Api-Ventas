CREATE DATABASE IF NOT EXISTS gestion_ventas;
USE gestion_ventas;

-- Creacion de tablas 
#####################################################################

CREATE TABLE Categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255)
);

CREATE TABLE Proveedores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    contacto VARCHAR(100),
    direccion VARCHAR(200)
);

CREATE TABLE Productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_categoria INT NOT NULL,
    id_proveedor INT NOT NULL,
    nombre VARCHAR(150) NOT NULL,
    descripcion VARCHAR(255),
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    CONSTRAINT fk_producto_categoria FOREIGN KEY (id_categoria) 
        REFERENCES Categorias(id),
    CONSTRAINT fk_producto_proveedor FOREIGN KEY (id_proveedor) 
        REFERENCES Proveedores(id)
);

CREATE TABLE Clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    email VARCHAR(150),
    telefono VARCHAR(20),
    direccion VARCHAR(200)
);

CREATE TABLE Empleados (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    email VARCHAR(150),
    telefono VARCHAR(20),
    puesto VARCHAR(100)
);

CREATE TABLE Ventas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_empleado INT NOT NULL,
    fecha DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_venta_cliente FOREIGN KEY (id_cliente)
        REFERENCES Clientes(id),
    CONSTRAINT fk_venta_empleado FOREIGN KEY (id_empleado)
        REFERENCES Empleados(id)
);

CREATE TABLE DetalleVenta (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_venta INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_detalle_venta FOREIGN KEY (id_venta)
        REFERENCES Ventas(id),
    CONSTRAINT fk_detalle_producto FOREIGN KEY (id_producto)
        REFERENCES Productos(id)
);

CREATE TABLE Almacen (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    fecha_actualizacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_almacen_producto FOREIGN KEY (id_producto)
        REFERENCES Productos(id)
);

-- Insercion de datos
#####################################################################

INSERT INTO Categorias (nombre, descripcion) VALUES
('Electrónica', 'Productos electrónicos como teléfonos, laptops y telefonos moviles'),
('Ropa', 'Prendas de vestir para hombres, mujeres y niños'),
('Hogar', 'Artículos para el hogar y la decoración');

INSERT INTO Proveedores (nombre, contacto, direccion) VALUES
('Electronic de S.A', 'Juan Pérez', 'Colonia kenney, cuarta entrada'),
('Moda y Estilo', 'María López', 'colonia san miguel,frente a iglesia mormona'),
('Hogar y Más', 'Carlos Ramírez', 'colonia la america, esqueina opuesta a farmacia siman');

INSERT INTO Productos (id_categoria, id_proveedor, nombre, descripcion, precio, stock) VALUES
(1, 1, 'Smartphone Modelo X', 'Teléfono inteligente con pantalla AMOLED', 8000.00, 50),
(2, 2, 'Camisa Casual', 'Camisa de algodón para hombres', 499.99, 100),
(3, 3, 'Lámpara LED', 'Lámpara de escritorio con luz regulable', 300.00, 75);

INSERT INTO Clientes (nombre, email, telefono, direccion) VALUES
('Ana Gómez', 'ana.gomez@gmail.com', '99774634', 'Colonia cerrogrande'),
('Luis Martínez', 'luis.martinez@gmail.com', '98674567', 'colonia la quezada'),
('Pedro Ramírez', 'pedro.ramirez@gmail.com', '33465786', 'recidencial centro america este');

INSERT INTO Empleados (nombre, email, telefono, puesto) VALUES
('Sofía Torres', 'sofia.torres@gmail.com', '98674576', 'Vendedor'),
('Jorge López', 'jorge.lopez@gmail.com', '98789833', 'Asistente'),
('Laura Fernández', 'laura.fernandez@gmail.com', '98678922', 'Gerente');

INSERT INTO Ventas (id_cliente, id_empleado, fecha, total) VALUES
(1, 2, 329.99),
(2, 3,75.00),
(3, 1,45.00);

INSERT INTO DetalleVenta (id_venta, id_producto, cantidad, precio_unitario, subtotal) VALUES
(1, 1, 1, 299.99, 299.99),
(2, 3, 2, 37.50, 75.00),
(3, 5, 1, 45.00, 45.00);

INSERT INTO Almacen (id_producto, cantidad, fecha_actualizacion) VALUES
(1, 50, '2024-04-20 10:00:00'),
(2, 100, '2024-04-20 10:05:00'),
(3, 75, '2024-04-20 10:10:00');


select * from productos;
select * from almacen;

-- procedimientos almacenados
#####################################################################

-- #1 actualizar stock

DELIMITER //

CREATE PROCEDURE sp_actualizar_stock(
    IN p_id_producto INT,
    IN p_cantidad INT
)
BEGIN
    -- Actualizar el stock del producto
    UPDATE Productos
    SET stock = stock + p_cantidad
    WHERE id = p_id_producto;

    -- Insertar movimiento en Almacen
    INSERT INTO Almacen (id_producto, cantidad, fecha_actualizacion)
    VALUES (p_id_producto, p_cantidad, NOW());
END //

DELIMITER ;

CALL sp_actualizar_stock(1, -5);

-- # 2 insertar venta

DELIMITER $$

CREATE PROCEDURE sp_insertar_venta (
    IN p_id_cliente INT,
    IN p_id_empleado INT,
    IN p_id_producto INT,
    IN p_cantidad INT
)
BEGIN
    DECLARE v_precio DECIMAL(10,2);
    DECLARE v_subtotal DECIMAL(10,2);
    DECLARE v_id_venta INT;

    -- Obtener precio del producto
    SELECT precio INTO v_precio
    FROM Productos
    WHERE id = p_id_producto;

    -- Calcular subtotal
    SET v_subtotal = v_precio * p_cantidad;

    -- Insertar venta
    INSERT INTO Ventas (id_cliente, id_empleado, fecha, total)
    VALUES (p_id_cliente, p_id_empleado, NOW(), 0);

    -- Obtener ID de la venta recién creada
    SET v_id_venta = LAST_INSERT_ID();

    -- Insertar detalle de venta
    INSERT INTO DetalleVenta (
        id_venta,
        id_producto,
        cantidad,
        precio_unitario,
        subtotal
    )
    VALUES (
        v_id_venta,
        p_id_producto,
        p_cantidad,
        v_precio,
        v_subtotal
    );

    -- Actualizar stock del producto
    UPDATE Productos
    SET stock = stock - p_cantidad
    WHERE id = p_id_producto;

    -- Registrar movimiento en almacén
    INSERT INTO Almacen (id_producto, cantidad, fecha_actualizacion)
    VALUES (p_id_producto, -p_cantidad, NOW());

    -- Actualizar total de la venta
    UPDATE Ventas
    SET total = v_subtotal
    WHERE id = v_id_venta;

END $$

DELIMITER ;

CALL sp_insertar_venta(1, 1, 2, 3);

-- #3 obtener producto

 DELIMITER $$

CREATE PROCEDURE sp_obtener_productos()
BEGIN
    SELECT 
        p.id,
        p.nombre,
        p.descripcion,
        p.precio,
        p.stock,
        c.nombre AS categoria,
        pr.nombre AS proveedor
    FROM Productos p
    INNER JOIN Categorias c ON p.id_categoria = c.id
    INNER JOIN Proveedores pr ON p.id_proveedor = pr.id;
END$$

DELIMITER ;

CALL sp_obtener_productos();


-- # 4 obtener ventas por cientes
DELIMITER $$

CREATE PROCEDURE sp_obtener_ventas_por_cliente(IN p_id_cliente INT)
BEGIN
    SELECT
        v.id AS id_venta,
        v.fecha,
        v.total,
        e.nombre AS empleado,
        dv.id_producto,
        p.nombre AS producto,
        dv.cantidad,
        dv.precio_unitario,
        dv.subtotal
    FROM Ventas v
    INNER JOIN Empleados e ON v.id_empleado = e.id
    INNER JOIN DetalleVenta dv ON v.id = dv.id_venta
    INNER JOIN Productos p ON dv.id_producto = p.id
    WHERE v.id_cliente = p_id_cliente
    ORDER BY v.fecha DESC, v.id;
END$$

DELIMITER ;

CALL sp_obtener_ventas_por_cliente(1);

-- #5 obtener producto

DELIMITER $$

CREATE PROCEDURE sp_obtener_producto(IN p_id_producto INT)
BEGIN
    SELECT 
        p.id,
        p.nombre,
        p.descripcion,
        p.precio,
        p.stock,
        c.nombre AS categoria,
        pr.nombre AS proveedor
    FROM Productos p
    INNER JOIN Categorias c ON p.id_categoria = c.id
    INNER JOIN Proveedores pr ON p.id_proveedor = pr.id
    WHERE p.id = p_id_producto;
END$$

DELIMITER ;

CALL sp_obtener_producto(1);


-- #6 obtener ventas

DELIMITER $$

CREATE PROCEDURE sp_obtener_ventas()
BEGIN
    SELECT
        v.id,
        v.fecha,
        v.total,
        c.nombre AS cliente,
        e.nombre AS empleado
    FROM Ventas v
    INNER JOIN Clientes c ON v.id_cliente = c.id
    INNER JOIN Empleados e ON v.id_empleado = e.id
    ORDER BY v.fecha DESC;
END$$


DELIMITER ;

CALL sp_obtener_ventas();

-- # 7 obtener proveedores

DELIMITER $$

CREATE PROCEDURE sp_obtener_proveedores()
BEGIN
    SELECT
        id,
        nombre,
        contacto,
        direccion
    FROM Proveedores
    ORDER BY nombre;
END$$

DELIMITER ;

CALL sp_obtener_proveedores();

-- #8 obtener proveedor

DELIMITER $$

CREATE PROCEDURE sp_obtener_proveedor(IN p_id_proveedor INT)
BEGIN
    SELECT
        id,
        nombre,
        contacto,
        direccion
    FROM Proveedores
    WHERE id = p_id_proveedor;
END$$

DELIMITER ;

CALL sp_obtener_proveedor(1);








