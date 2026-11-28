@echo off
rem This batch file is used to run all contingency scripts in the currente directory
rem Los scripts se ejecutan en orden a la instalacion (1 -> 7).
setlocal

rem Get the current directory
set "SERVER=localhost"
set "AUTH=-E"
set "SQLCMD=sqlcmd -f 65001"
set "SCRIPTS_DIR=%~dp0"

echo.
echo =======
echo ejecutando Script 1: CREAR LA BASE DE datos
echo =======

%SQLCMD% -S %SERVER% %AUTH% -C -d master -i "%SCRIPTS_DIR%P01R01_BD_01_CreateDataBase.sql" -b
if errorlevel 1 goto error
echo [OK] SCRIPT 1 ejecutado con exito
    
rem Cambia el nombre de la base de datos en el script
set "DB=GenDic"
echo .

echo =====
echo Ejecutando Script 2: Creacion de las tablas
echo ======
%SQLCMD% -S %SERVER% %AUTH% -C -d %DB% -i "%SCRIPTS_DIR%P01R01_BD_02_CreateTables.sql" -b
if errorlevel 1 goto error
echo [OK] SCRIPT 2 ejecutado con exito

echo .

echo =======
echo ejecutando Script 3: CARGAR INICIAL
echo =======
%SQLCMD% -S %SERVER% %AUTH% -C -d %DB% -i "%SCRIPTS_DIR%P01R01_BD_03_InitialCharge.sql" -b
if errorlevel 1 goto error
echo [OK] SCRIPT 3 ejecutado con exito

echo .

echo =======
echo ejecutando Script 4: VISTAS
echo =======
%SQLCMD% -S %SERVER% %AUTH% -C -d %DB% -i "%SCRIPTS_DIR%P01R01_BD_04_Views.sql" -b
if errorlevel 1 goto error
echo [OK] SCRIPT 4 ejecutado con exito

echo .

echo =======
echo ejecutando Script 5: PROCEDIMIENTOS ALMACENADOS SP
echo =======
%SQLCMD% -S %SERVER% %AUTH% -C -d %DB% -i "%SCRIPTS_DIR%P01R01_BD_05_SP.sql" -b
if errorlevel 1 goto error
echo [OK] SCRIPT 5 ejecutado con exito

echo .

echo =======
echo ejecutando Script 6: TRIGGERS
echo =======
%SQLCMD% -S %SERVER% %AUTH% -C -d %DB% -i "%SCRIPTS_DIR%P01R01_BD_06_Triggers.sql" -b
if errorlevel 1 goto error
echo [OK] SCRIPT 6 ejecutado con exito

echo .

echo =======
echo ejecutando Script 7: JOBS
echo =======
%SQLCMD% -S %SERVER% %AUTH% -C -d %DB% -i "%SCRIPTS_DIR%P01R01_BD_07_Jobs.sql" -b
if errorlevel 1 goto error
echo [OK] SCRIPT 7 ejecutado con exito

echo .
echo =======
echo SE EJECUTARON TODOS LOS SCRIPTS CORRECTAMENTE
echo =======
goto end

:error
echo.
echo =======
echo ERROR FALLO LA EJECUCION DEL SCRIPT
echo =======
endlocal
cmd /k

:end
endlocal
cmd /k