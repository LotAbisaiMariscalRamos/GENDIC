-- =========================================================================
-- Author: Lot Abisai Mariscal Ramos
-- Create Date: 20261123
-- Description: Creación de BD
-- =========================================================================
IF NOT EXISTS(SELECT name FROM master.sys.sysdatabases WHERE NAME = 'SGRATI')
	BEGIN
		CREATE DATABASE SGRATI;
		PRINT 'Base de datos SGRATI creada correctamente'
	END
ELSE
	BEGIN
		PRINT 'La base de datos SGRATI ya existe'
	END