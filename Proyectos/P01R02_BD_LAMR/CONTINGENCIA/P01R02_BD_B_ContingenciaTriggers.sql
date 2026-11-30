USE GenDic
GO

/*
PROYECTO: P01R02_BD_LAMR
AUTOR: Lot Abisai Mariscal Ramos
FECHA: 20261127
DESCRIPCIÓN: Creacion de contingencia

-- ACID */
--CONTINGENCIA DE TRIGGERS

--CONTINGENCIA DE TR_ValidarPrecioAntesUpdate
BEGIN TRANSACTION;

BEGIN TRY
--VALIDACIONES
	IF EXISTS(
		SELECT 1
		FROM sys.objects
		WHERE name = 'TR_ValidarPrecioAntesUpdate'
			AND type = 'TR'
			AND SCHEMA_NAME(schema_id) = 'dbo'
	)
		BEGIN 
			--ELIMINA R: TRIGGER TR_ValidarPrecioAntesUpdate
			DROP TRIGGER dbo.TR_ValidarPrecioAntesUpdate;
			PRINT 'TRIGGER TR_ValidarPrecioAntesUpdate eliminado correctamente';
		END
	ELSE
		BEGIN
			PRINT 'TRIGGER no [dbo.][TR_ValidarPrecioAntesUpdate] no existe.'
		END
		COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
	GO

	--

	BEGIN TRANSACTION;

BEGIN TRY
--VALIDACIONES
	IF EXISTS(
		SELECT 1
		FROM sys.objects
		WHERE name = 'TR_ValidarAntesDelete'
			AND type = 'TR'
			AND SCHEMA_NAME(schema_id) = 'dbo'
	)
		BEGIN 
			--ELIMINA R: TRIGGER TR_ValidarAntesDelete
			DROP TRIGGER dbo.TR_ValidarAntesDelete;
			PRINT 'TRIGGER TR_ValidarAntesDelete eliminado correctamente';
		END
	ELSE
		BEGIN
			PRINT 'TRIGGER no [dbo.][TR_ValidarAntesDelete] no existe.'
		END
		COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
	GO

	---
	BEGIN TRANSACTION;

BEGIN TRY
--VALIDACIONES
	IF EXISTS(
		SELECT 1
		FROM sys.objects
		WHERE name = 'TR_AuditarDeleteProducto'
			AND type = 'TR'
			AND SCHEMA_NAME(schema_id) = 'dbo'
	)
		BEGIN 
			--ELIMINA R: TRIGGER TR_AuditarDeleteProducto
			DROP TRIGGER dbo.TR_AuditarDeleteProducto;
			PRINT 'TRIGGER TR_AuditarDeleteProducto eliminado correctamente';
		END
	ELSE
		BEGIN
			PRINT 'TRIGGER no [dbo.][TR_AuditarDeleteProducto] no existe.'
		END
		COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
	GO


	---
		BEGIN TRANSACTION;

BEGIN TRY
--VALIDACIONES
	IF EXISTS(
		SELECT 1
		FROM sys.objects
		WHERE name = 'TR_AuditarInsertProducto'
			AND type = 'TR'
			AND SCHEMA_NAME(schema_id) = 'dbo'
	)
		BEGIN 
			--ELIMINA R: TRIGGER TR_AuditarInsertProducto
			DROP TRIGGER dbo.TR_AuditarInsertProducto;
			PRINT 'TRIGGER TR_AuditarInsertProducto eliminado correctamente';
		END
	ELSE
		BEGIN
			PRINT 'TRIGGER no [dbo.][TR_AuditarInsertProducto] no existe.'
		END
		COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
	GO

	---
		BEGIN TRANSACTION;

BEGIN TRY
--VALIDACIONES
	IF EXISTS(
		SELECT 1
		FROM sys.objects
		WHERE name = 'TR_ValidarPrecioAntesInsert'
			AND type = 'TR'
			AND SCHEMA_NAME(schema_id) = 'dbo'
	)
		BEGIN 
			--ELIMINA R: TRIGGER TR_ValidarPrecioAntesInsert
			DROP TRIGGER dbo.TR_ValidarPrecioAntesInsert;
			PRINT 'TRIGGER TR_ValidarPrecioAntesInsert eliminado correctamente';
		END
	ELSE
		BEGIN
			PRINT 'TRIGGER no [dbo.][TR_ValidarPrecioAntesInsert] no existe.'
		END
		COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
	GO

	--

		BEGIN TRANSACTION;

BEGIN TRY
--VALIDACIONES
	IF EXISTS(
		SELECT 1
		FROM sys.objects
		WHERE name = 'TR_AuditarCambioPrecio'
			AND type = 'TR'
			AND SCHEMA_NAME(schema_id) = 'dbo'
	)
		BEGIN 
			--ELIMINA R: TRIGGER TR_AuditarCambioPrecio
			DROP TRIGGER dbo.TR_AuditarCambioPrecio;
			PRINT 'TRIGGER TR_AuditarCambioPrecio eliminado correctamente';
		END
	ELSE
		BEGIN
			PRINT 'TRIGGER no [dbo.][TR_AuditarCambioPrecio] no existe.'
		END
		COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW;
	END CATCH
	GO