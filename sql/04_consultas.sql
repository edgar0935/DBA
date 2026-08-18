-- CONSULTA SENCILLA: Catálogo de videojuegos con stock disponible
-- Propósito: Ver rápidamente qué títulos tienen piezas para venta.
SELECT titulo, precio, stock, clasificacion 
FROM videojuegos 
WHERE stock > 0
ORDER BY titulo ASC;


-- CONSULTA CON FILTRO (WHERE): Juegos maduros (Clasificación 'M') o de precio alto
-- Propósito: Filtrar juegos para público adulto con precio mayor a $800.
SELECT titulo, precio, clasificacion 
FROM videojuegos 
WHERE clasificacion = 'M' AND precio > 800.00;


-- CONSULTA CON JOIN: Catálogo enriquecido con el nombre de su categoría
-- Propósito: Mostrar el género en texto legible en lugar del ID numérico.
SELECT 
    v.videojuego_id,
    v.titulo,
    c.nombre AS categoria,
    v.precio,
    v.stock
FROM videojuegos v
INNER JOIN categorias c ON v.categoria_id = c.categoria_id
ORDER BY c.nombre;


-- CONSULTA MULTITABLA CON JOIN: Historial detallado de compras por cliente
-- Propósito: Generar el desglose de qué cliente compró qué videojuego y en qué fecha.
SELECT 
    ve.venta_id,
    ve.fecha_venta,
    CONCAT(cli.nombre, ' ', cli.apellido) AS cliente,
    vid.titulo AS videojuego,
    det.cantidad,
    det.precio_unitario,
    (det.cantidad * det.precio_unitario) AS subtotal
FROM ventas ve
INNER JOIN clientes cli ON ve.cliente_id = cli.cliente_id
INNER JOIN detalle_venta det ON ve.venta_id = det.venta_id
INNER JOIN videojuegos vid ON det.videojuego_id = vid.videojuego_id
ORDER BY ve.fecha_venta DESC;


-- CONSULTA DE ADMINISTRACIÓN (GROUP BY + SUM + COUNT): Reporte de ventas por cliente
-- Propósito: Identificar a los mejores clientes, cuántas compras han realizado y cuánto han gastado total.
SELECT 
    cli.cliente_id,
    CONCAT(cli.nombre, ' ', cli.apellido) AS cliente,
    cli.email,
    COUNT(ve.venta_id) AS total_compras,
    SUM(ve.total) AS total_gastado
FROM clientes cli
INNER JOIN ventas ve ON cli.cliente_id = ve.cliente_id
GROUP BY cli.cliente_id, cli.nombre, cli.apellido, cli.email
ORDER BY total_gastado DESC;


--CONSULTAS PARA HACER PRUEBAS CON LOS PERMISOS DE CADA USUARIO
--USUARIO EDGAR (SOLO LECTURA)
select * from videojuegos v ; 
INSERT INTO categorias (nombre, descripcion) VALUES ('Carreras Sim', 'Simuladores automovilísticos'); --MARCARÁ ERROR POR LO QUE NO TIENE PERMISO DE INSERSIÓN


--USUARIO PABLO (LECTURA, INSERSIÓN Y ACTUALIZACION DE DATOS)
INSERT INTO categorias (nombre, descripcion) VALUES ('Carreras Sim', 'Simuladores automovilísticos');
UPDATE categorias SET descripcion = 'Simulación de carreras alta precisión' WHERE nombre = 'Carreras Sim';
DELETE FROM clientes WHERE cliente_id = 1; --MARCARÁ ERROR POR LO QUE NO TIENE PERMISO DE BORRADO



