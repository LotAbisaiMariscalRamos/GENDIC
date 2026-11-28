USE master;
GO
/*
P01R01_BD_E_DropDatabase
AUTORES: Lot Abisai Mariscal Ramos

FECHA: 20261127

  ==========================================
	CONTINGENCIA DE BASE DE DATOS
  ==========================================

  --SE EJECUTA DESDE MASTER: NO SE PUEDE ELIMINAR UNA BD ESTANDO CONECTADO A ELLA.
  --DROP DATABASE NO SE PUEDE EJECUTAR DENTRO DE UNA TRANSACCIÓN, POR ESO ESTE SCRIPT
  O USA BEGIN TRANSACTION / COMMIT / ROLLBACK.
  -SE PONE LA BD EN SINGLE_USER WITH ROLLBACK INMEDIATE PARA CERRAR CUALQUIER CONEXION
  ABIERTA (OTRAS PESTAÑAS SE SSMS, JOBS, ETC.)
*/
BEGIN TRY
--VALIDACIÓN
	IF EXISTS(SELECT 1 FROM master.dbo.sysdatabases WHERE name = N'GenDic')
		BEGIN
			--CERRAR CONEXIONES ABIERTAS A LA BD
			ALTER DATABASE GenDic SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
			--ELIMINAR: BASE DE DATOS GenDic
			DROP DATABASE GenDic;

			PRINT 'Base de Datos GenDic eliminada correctamente';
		END
	ELSE
		BEGIN
			PRINT 'La Base de Datos [GenDic] no existe'
		END
END TRY
BEGIN CATCH
	--Intentar restaurar acceso multi-usuario si algo falló
	IF EXISTS (SELECT 1 FROM master.dbo.sysdatabases WHERE name = 'GenDic')
		ALTER DATABASE GenDic SET MULTI_USER;
	THROW;
END CATCH
GO