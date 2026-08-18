@echo off
echo 
echo  GameZone - Respaldos Automatizados
echo 

:: Configurar variables del entorno
set PGPASSWORD=
set DB_NAME=gamezone
set DB_USER=postgres
set BACKUP_DIR=..\respaldos
set FECHA=%date:~-4%%date:~3,2%%date:~0,2%_%time:~0,2%%time:~3,2%
set FECHA=%FECHA: =0%

:: Crear carpeta de respaldos si no existe
if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%"

echo Generando respaldo de la base de datos %DB_NAME%...
pg_dump -U %DB_USER% -d %DB_NAME% -F p -f "%BACKUP_DIR%\gamezone_auto_%FECHA%.sql"

if %ERRORLEVEL% equ 0 (
    echo.
    echo ¡Respaldo completado con exito!
    echo Archivo guardado en: %BACKUP_DIR%\gamezone_auto_%FECHA%.sql
) else (
    echo.
    echo Ocurrio un error al generar el respaldo. Verifique sus credenciales de PostgreSQL.
)

pause