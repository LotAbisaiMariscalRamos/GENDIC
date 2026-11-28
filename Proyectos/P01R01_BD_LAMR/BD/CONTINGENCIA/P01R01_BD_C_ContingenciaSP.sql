USE GenDic
GO

/*
PROYECTO: P01R01_BD_LAMR
AUTOR: Lot Abisai Mariscal Ramos
FECHA: 20261127
DESCRIPCIÓN: Creacion de contingencia

-- ACID */
--CONTINGENCIA DE SP
BEGIN TRANSACTION

BEGIN TRY
--VALIDACION
	IF EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'spObtenerClientePorId'
	AND ROUTINE_SCHEMA = 'dbo')
	BEGIN
		--ELIMIAR_ PROCEDIMIENTO spObtenerClientePorId
		DROP PROCEDURE dbo.spObtenerClientePorID;
		PRINT 'Procedimiento spObtenerClientePorId eliminado correctamente.';
	END
ELSE
	BEGIN
		PRINT 'El procedimiento [dbo][spObtenerClientePorId] no existe.'
			END
		COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW
	END CATCH
GO

--
BEGIN TRANSACTION

BEGIN TRY
--VALIDACION
	IF EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'spInsertarPedido'
	AND ROUTINE_SCHEMA = 'dbo')
	BEGIN
		--ELIMIAR_ PROCEDIMIENTO spInsertarPedido
		DROP PROCEDURE dbo.spInsertarPedido;
		PRINT 'Procedimiento spInsertarPedido eliminado correctamente.';
	END
ELSE
	BEGIN
		PRINT 'El procedimiento [dbo][spInsertarPedido] no existe.'
			END
		COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW
	END CATCH
GO

--
BEGIN TRANSACTION

BEGIN TRY
--VALIDACION
	IF EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'spConsultarContenidoTablasGenDic'
	AND ROUTINE_SCHEMA = 'dbo')
	BEGIN
		--ELIMIAR_ PROCEDIMIENTO spConsultarContenidoTablasGenDic
		DROP PROCEDURE dbo.spConsultarContenidoTablasGenDic;
		PRINT 'Procedimiento spConsultarContenidoTablasGenDic eliminado correctamente.';
	END
ELSE
	BEGIN
		PRINT 'El procedimiento [dbo][spConsultarContenidoTablasGenDic] no existe.'
			END
		COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW
	END CATCH
GO
