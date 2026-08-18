--insercion de datos para prueba de base de datos (GameZone)
-- Limpiar datos previos si existen (en orden inverso por llaves foráneas)
TRUNCATE TABLE detalle_venta, ventas, videojuegos, clientes, categorias RESTART IDENTITY CASCADE;

-- INSERTAR CATEGORÍAS (5 registros)
INSERT INTO categorias (nombre, descripcion) VALUES
('Acción / Aventura', 'Juegos de combate, exploración y narrativa en tercera persona.'),
('RPG', 'Juegos de rol con desarrollo de personajes y mundos extensos.'),
('Deportes / Carreras', 'Simuladores deportivos y carreras competitivas.'),
('Estrategia', 'Juegos de gestión, táctica y construcción en tiempo real o por turnos.'),
('Indie', 'Desarrollos independientes aclamados por la crítica.');

-- INSERTAR CLIENTES
INSERT INTO clientes (nombre, apellido, email, telefono) VALUES
('Carlos', 'Mendoza', 'carlos.mendoza.dev@gmail.com', '6189421083'),
('Ana', 'García', 'ana.garcia.gamer@gmail.com', '6183018492'),
('Luis', 'Hernández', 'luis.h.play@gmail.com', '6185839201'),
('Valeria', 'Torres', 'valeria.torres.gt@gmail.com', '6187124930'),
('Mateo', 'López', 'mateo.lopez.99@gmail.com', '6184930281'),
('Sofía', 'Ramírez', 'sofia.ramirez.bytes@gmail.com', '6188204913'),
('Diego', 'Sánchez', 'diego.sanchez.pro@gmail.com', '6181593820'),
('María', 'Flores', 'maria.flores.gamez@gmail.com', '6186392014');

-- INSERTAR VIDEOJUEGOS
INSERT INTO videojuegos (titulo, categoria_id, precio, stock, clasificacion) VALUES
('Black Myth: Wukong', 1, 1299.00, 15, 'M'),
('Helldivers 2', 1, 899.00, 20, 'M'),
('Final Fantasy VII Rebirth', 2, 1499.00, 12, 'T'),
('Dragon''s Dogma 2', 2, 1399.00, 10, 'M'),
('EA Sports FC 25', 3, 1399.00, 25, 'E'),
('Mario Kart 8 Deluxe', 3, 1199.00, 18, 'E'),
('Frostpunk 2', 4, 799.00, 8, 'M'),
('Manor Lords', 4, 599.00, 14, 'T'),
('Hades II', 5, 450.00, 30, 'T'),
('Balatro', 5, 299.00, 40, 'E10+');

-- INSERTAR VENTAS
INSERT INTO ventas (cliente_id, fecha_venta, total) VALUES
(1, '2026-08-01 10:30:00', 2198.00), 
(2, '2026-08-01 15:45:00', 1499.00), 
(3, '2026-08-03 11:15:00', 1997.00), 
(4, '2026-08-03 18:20:00', 450.00),  
(5, '2026-08-05 09:50:00', 1299.00), 
(6, '2026-08-05 16:30:00', 1398.00); 

-- INSERTAR DETALLE DE VENTAS
INSERT INTO detalle_venta (venta_id, videojuego_id, cantidad, precio_unitario) VALUES
-- Venta 1 (Carlos): Wukong + Helldivers 2
(1, 1, 1, 1299.00),
(1, 2, 1, 899.00),

-- Venta 2 (Ana): Final Fantasy VII Rebirth
(2, 3, 1, 1499.00),

-- Venta 3 (Luis): EA Sports FC 25 + 2 copias de Balatro
(3, 5, 1, 1399.00),
(3, 10, 2, 299.00),

-- Venta 4 (Valeria): Hades II
(4, 9, 1, 450.00),

-- Venta 5 (Mateo): Black Myth: Wukong
(5, 1, 1, 1299.00),

-- Venta 6 (Sofía): Manor Lords + Frostpunk 2
(6, 8, 1, 599.00),
(6, 7, 1, 799.00);