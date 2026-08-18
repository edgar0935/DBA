-- Limpieza previa si los usuarios ya existen
DROP USER IF EXISTS usuario_edgar;
DROP USER IF EXISTS usuario_pablo;

-- CREACIÓN DEL USUARIO DE CONSULTA (Solo Lectura)
CREATE USER usuario_edgar WITH PASSWORD '123456';

-- Otorgar conexión a la base de datos y esquema public
GRANT CONNECT ON DATABASE gamezone TO usuario_edgar;
GRANT USAGE ON SCHEMA public TO usuario_edgar;

-- Asignar permiso de SOLO LECTURA en todas las tablas
GRANT SELECT ON ALL TABLES IN SCHEMA public TO usuario_edgar;


-- CREACIÓN DEL USUARIO DE CAPTURA (Lectura, Inserción y Edición)
CREATE USER usuario_pablo WITH PASSWORD '123456!';

-- Otorgar conexión a la base de datos y esquema public
GRANT CONNECT ON DATABASE gamezone TO usuario_pablo;
GRANT USAGE ON SCHEMA public TO usuario_pablo;

-- Asignar permisos de Lectura, Escritura y Actualización
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO usuario_pablo;

-- Permitir el uso de secuencias (SERIAL) para generar IDs automáticos al insertar
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO usuario_pablo;

-- Consultar los usuarios creados y verificar que existen
SELECT usename AS nombre_usuario, usesuper AS es_superusuario 
FROM pg_user 
WHERE usename IN ('usuario_edgar', 'usuario_pablo');

-- Ver el detalle de permisos concedidos sobre las tablas
SELECT grantee AS usuario, table_name AS tabla, privilege_type AS permiso
FROM information_schema.role_table_grants 
WHERE grantee IN ('usuario_edgar', 'usuario_pablo')
ORDER BY grantee, table_name;