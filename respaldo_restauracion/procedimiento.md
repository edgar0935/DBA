# procedimiento de respaldo y restauracion:
# *****************************************
# Generacion de respaldo con 'pg_dump':
# abrir CMD y ejecutar el siguiente comando:
pg_dump -U postgres -d gamezone -F p -f respaldos/gamezone_backup.sql

# pedirá la contraseña, si no aparece ningun registro en consola, entonces el respaldo se habrá hecho de manera correcta
# *****************************************

# Restauración de la Base de Datos
# Para restaurar la estructura y los datos en un entorno limpio:
psql -U postgres -d gamezone_restaurada -f respaldos/gamezone_backup.sql
