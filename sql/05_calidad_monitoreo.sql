--CALIDAD, RENDIMIENTO Y MONITOREO

-- PLAN DE EJECUCIÓN CON EXPLAIN ANALYZE
-- Mide el tiempo exacto de búsqueda y estrategia de ejecución
EXPLAIN ANALYZE 
SELECT v.titulo, c.nombre AS categoria, v.precio 
FROM videojuegos v
JOIN categorias c ON v.categoria_id = c.categoria_id
WHERE v.precio > 50;

-- MONITOREO DE CONEXIONES ACTIVAS
-- Muestra los usuarios conectados a la base de datos gamezone
SELECT pid, usename, datname, client_addr, state 
FROM pg_stat_activity 
WHERE datname = 'gamezone';

-- TAMAÑO DE LA BASE DE DATOS Y SUS TABLAS
-- Muestra cuánto espacio ocupa la base de datos en disco
SELECT pg_size_pretty(pg_database_size('gamezone')) AS tamano_base_datos;

-- Muestra el tamaño de cada tabla individualmente
SELECT relname AS tabla, pg_size_pretty(pg_total_relation_size(relid)) AS tamano_total
FROM pg_catalog.pg_statio_user_tables
ORDER BY pg_total_relation_size(relid) DESC;