@echo off
rem This batch file is used to run all contingency scripts in the currente directory
rem Los scripts se ejecutan en orden inverso a la instalacion (A -> G).
setlocal

rem Get the current directory
set "SERVER=localhost"
set "AUTH=-E"
set "SQLCMD=sqlcmd -f 65001"
set "SCRIPTS_DIR=%~dp0"

rem Cambia el nombre de la base de datos en el script
set "DB=GenDic"

echo .
echo =======
echo ejecutando contingencia A: eliminacion de los jobs
echo =======

%SQLCMD% -S %SERVER% %AUTH% -C -d msdb -i "%SCRIPTS_DIR%P01R01_BD_A_ContingenciaJobs.sql" -b
if errorlevel 1 goto error
echo [OK] Contingencia A ejecutada con exito

echo .
echo =======
echo ejecutando contingencia B: eliminacion de los Triggers
echo =======

%SQLCMD% -S %SERVER% %AUTH% -C -d msdb -i "%SCRIPTS_DIR%P01R01_BD_B_ContingenciaTriggers.sql" -b
if errorlevel 1 goto error
echo [OK] Contingencia B ejecutado con exito

echo .
echo =======
echo ejecutando contingencia C: eliminacion de los SP
echo =======

%SQLCMD% -S %SERVER% %AUTH% -C -d msdb -i "%SCRIPTS_DIR%P01R01_BD_C_ContingenciaSP.sql" -b
if errorlevel 1 goto error
echo [OK] Contingencia C ejecutado con exito

echo .
echo =======
echo ejecutando contingencia D: eliminacion de la vistas
echo =======

%SQLCMD% -S %SERVER% %AUTH% -C -d msdb -i "%SCRIPTS_DIR%P01R01_BD_D_ContingenciaViews.sql" -b
if errorlevel 1 goto error
echo [OK] Contingencia D ejecutado con exito

echo .
echo =======
echo ejecutando contingencia E: limpieza de datos
echo =======

%SQLCMD% -S %SERVER% %AUTH% -C -d msdb -i "%SCRIPTS_DIR%P01R01_BD_E_ContingenciaInicialDatos.sql" -b
if errorlevel 1 goto error
echo [OK] Contingencia E ejecutado con exito

echo .
echo =======
echo ejecutando contingencia F: eliminacion de las tablas
echo =======

%SQLCMD% -S %SERVER% %AUTH% -C -d msdb -i "%SCRIPTS_DIR%P01R01_BD_F_ContigenciaTablas.sql" -b
if errorlevel 1 goto error
echo [OK] Contingencia F ejecutado con exito

echo .
echo =======
echo ejecutando contingencia G: eliminacion de la BD
echo =======

%SQLCMD% -S %SERVER% %AUTH% -C -d master -i "%SCRIPTS_DIR%P01R01_BD_G_DropDatabase.sql" -b
if errorlevel 1 goto error
echo [OK] Contingencia G ejecutado con exito

echo .
echo =======
echo SE EJECUTARON TODAS LOS CONTINGENCIAS CORRECTAMENTE
echo =======
goto end

:error
echo.
echo =======
echo ERROR FALLO LA EJECUCION DE LAS CONTINGENCIAS
echo =======
endlocal
cmd /k

:end
endlocal
cmd /k
