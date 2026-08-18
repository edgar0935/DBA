--se tiene que generar primera la base de datos
create database gamezone;

--una vez creada, podemos crear las tablas abriendo
--un editor de sql y podemos poner el siguiente codigo:

--primero vamos a realizar una limpieza
-- si las tablas existen:
DROP TABLE IF EXISTS detalle_venta CASCADE;
DROP TABLE IF EXISTS ventas CASCADE;
DROP TABLE IF EXISTS videojuegos CASCADE;
DROP TABLE IF EXISTS clientes CASCADE;
DROP TABLE IF EXISTS categorias CASCADE;

-- tabla categorias
CREATE TABLE categorias (
    categoria_id SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion TEXT
);

-- tabla clientes
CREATE TABLE clientes (
    cliente_id SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(15),
    fecha_registro DATE DEFAULT CURRENT_DATE
);

-- tabla videojuegos
CREATE TABLE videojuegos (
    videojuego_id SERIAL PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    categoria_id INT NOT NULL,
    precio NUMERIC(8,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    clasificacion VARCHAR(10),
    CONSTRAINT fk_videojuegos_categorias 
        FOREIGN KEY (categoria_id) REFERENCES categorias(categoria_id) ON DELETE RESTRICT,
    CONSTRAINT chk_videojuego_precio 
        CHECK (precio > 0),
    CONSTRAINT chk_videojuego_stock 
        CHECK (stock >= 0)
);

-- tabla ventas
CREATE TABLE ventas (
    venta_id SERIAL PRIMARY KEY,
    cliente_id INT NOT NULL,
    fecha_venta TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total NUMERIC(10,2) DEFAULT 0.00,
    CONSTRAINT fk_ventas_clientes 
        FOREIGN KEY (cliente_id) REFERENCES clientes(cliente_id) ON DELETE RESTRICT
);

-- tabla detalle_venta
CREATE TABLE detalle_venta (
    detalle_id SERIAL PRIMARY KEY,
    venta_id INT NOT NULL,
    videojuego_id INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario NUMERIC(8,2) NOT NULL,
    CONSTRAINT fk_detalle_ventas 
        FOREIGN KEY (venta_id) REFERENCES ventas(venta_id) ON DELETE CASCADE,
    CONSTRAINT fk_detalle_videojuegos 
        FOREIGN KEY (videojuego_id) REFERENCES videojuegos(videojuego_id) ON DELETE RESTRICT,
    CONSTRAINT chk_detalle_cantidad 
        CHECK (cantidad > 0)
);

-- INDICES BÁSICOS DE OPTIMIZACIÓN:
--idx_videojuegos_categoria:
--Crea una estructura de búsqueda rápida sobre 
--la columna categoria_id de la tabla videojuegos. 
CREATE INDEX idx_videojuegos_categoria ON videojuegos(categoria_id);
CREATE INDEX idx_ventas_cliente ON ventas(cliente_id);

-------------------------------------------------------
-- esto es para crear la nueva base de datos de respaldo
--CREATE DATABASE gamezone_restaurada;
--********usar cuando sea necesario******
-------------------------------------------------------