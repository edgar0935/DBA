

Proyecto final: Administracion de Base De Datos

Nombre del proyecto: Sistema de gestion de base de datos para 'GameZone' (tienda de videojuegos)

Intengrantes:
Garcia Santillan Edgar Jair
Sanchez Irigoyen Pablo Manuel
Materia: Administracion de Base de Datos

Descripcion Breve:
GameZone es una tienda especializada en venta de videojuegos, el objetivo del proyecto es administrar de manera efectiva el catalogo de videojuegos, registro de clientes, control de inventacio y transacciones realizada, agilizando el trabajo general de la tienda

Modelo relacional: ubicado en /evidencias/modelo relacional.png

Requisitos para ejecutar el proyecto:
PostgreSQL 16 o superior
DBeaver o cualquier editor GUI SQL
Git configurado en el sistema
CMD/ Poweshell (para comandos 'pg_dump' y '.bat')

Orden de Ejecución de los Scripts SQL

Ejecuta los scripts de la carpeta `sql/` en este orden:

1. `01_creacion.sql`: Crea la base de datos, las 5 tablas, llaves primarias, foráneas e índices.
2. `02_datos.sql`: Reinicia contadores e inserta los datos iniciales de prueba.
3. `03_usuarios_permisos.sql`: Crea los usuarios (`usuario_edgar` y `usuario_pablo`) y asigna sus permisos.
4. `04_consultas.sql`: Contiene las consultas analíticas y pruebas de permisos.
5. `05_calidad_monitoreo.sql`: Mide rendimiento (`EXPLAIN ANALYZE`), conexiones activas y peso en disco.


Procedimientos Administrativos

Respaldo y Restauración: (respaldo_restauracion/procedimiento.md) mediante el uso de los comandos `pg_dump` y `psql`.

Importación y Exportación: Proceso de transferencia de archivos `.csv` documentado en [`importacion_exportacion/procedimiento.md`](importacion_exportacion/procedimiento.md).

Automatización: Un script ejecutable `.bat` en la carpeta [`automatizacion/`](automatizacion/) que automatiza la creación de copias de seguridad fechadas en Windows.


Pruebas de Usuarios, Monitoreo y Calidad

Pruebas de Seguridad: Se validaron los accesos creando roles con privilegios limitados para restringir operaciones de modificación sobre tablas sensibles a usuarios no autorizados.
Monitoreo y Rendimiento: Mediante `EXPLAIN ANALYZE` se analizó el plan de ejecución del motor de PostgreSQL para verificar el uso eficiente de los índices de clave foránea (`idx_videojuegos_categoria` e `idx_ventas_cliente`), reduciendo los tiempos de consulta a menos de 1 milisegundo.


Sección Teórica de MongoDB (NoSQL)
El análisis comparativo entre PostgreSQL y MongoDB, sus ventajas, limitaciones y un ejemplo del catálogo en formato JSON se encuentra en la sección:
[Investigación Teórica de MongoDB](teoria_mongodb/fundamentos.md)

Concluciones y fuentes consultadas:

Conclusión 1: 
  Aprender a estructurar la base de datos de GameZone en PostgreSQL me ayudó a entender cómo se conectan las tablas mediante llaves primarias y foráneas, y lo importante que es configurar roles y permisos para que no cualquier usuario pueda modificar o borrar información sensible.

Conclusión  
  Este proy:ecto me sirvió para poner en práctica la parte operativa de un DBA, desde automatizar los respaldos con scripts hasta solucionar errores al importar datos desde archivos CSV. Además, la investigación de MongoDB me dejó claro cuándo conviene usar una base de datos NoSQL sobre una relacional.

Fuentes Consultadas
Google. (2026). Gemini (Modelo de lenguaje grande). Asistente IA utilizado para apoyo en la estructuración de scripts SQL, documentación del proyecto y redacción teórica. https://gemini.google.com/
PostgreSQL Global Development Group. (2026). PostgreSQL 16 Documentation. https://www.postgresql.org/docs/
MongoDB, Inc. (2026). MongoDB Manual and Data Modeling Concepts. https://www.mongodb.com/docs/
Silberschatz, A., Korth, H. F., & Sudarshan, S. (2020). Database System Concepts (7th ed.). McGraw-Hill.