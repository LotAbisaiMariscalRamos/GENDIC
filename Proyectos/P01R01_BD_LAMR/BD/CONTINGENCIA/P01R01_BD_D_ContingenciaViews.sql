USE GenDic
GO

/*
PROYECTO: P01R01_BD_LAMR
AUTOR: Lot Abisai Mariscal Ramos
FECHA: 20261127
DESCRIPCIÓN: Creacion de contingencia
ACID */

--CONTINGENCIA DE VISTAS

BEGIN TRANSACTION
	BEGIN TRY
	--VALIDACION
	IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.VIEWS WHERE TABLE_NAME = 'VWVistaResumenVentas'
	AND TABLE_SCHEMA = 'dbo')
	BEGIN
		--ELIMINAR:VISTA VWVistaResumenVentas
		DROP VIEW dbo.VWVistaResumenVentas;
		PRINT 'Vista VWVistaResumenVentas eliminada correctamente.';
	END
	ELSE
		BEGIN
		PRINT 'La vista [dbo][VWVistaResumenVentas] no existe.'
		END
		COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH 
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION;
		THROW
	END CATCH
GO
