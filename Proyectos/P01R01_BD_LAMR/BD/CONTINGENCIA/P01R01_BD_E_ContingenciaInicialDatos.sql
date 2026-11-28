USE GenDic
GO

/*
PROYECTO: P01R01_BD_LAMR
AUTOR: Lot Abisai Mariscal Ramos
FECHA: 20261127
DESCRIPCIÓN: Creacion de contingencia
ACID */

--CONTINGENCIA DE DATOS (LIMPIEZA DE TABLAS

/*TRUNCATE NO SE PUEDE USAR EN TABLAS REFERENCIADAS POR UNA FOREIGN KEY, POR ESO SE USA DELETE
ORDEN:
1. DetallesPedido
2. Pedidos
3.Clientes
4.Productos
5. AuditoriaProductos (Al final porque los triggers de productos pueden generar registros de auditoria al borrar)
*/
--DETALLES PEDIDOS
BEGIN TRANSACTION
	BEGIN TRY
		--VALIDACION
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'DetallesPedido'
			AND TABLE_SCHEMA ='dbo')
			BEGIN
				--ELIMINAR: DATOS DE DETALLES PEDIDO
				DELETE FROM dbo.DetallesPedido;
				PRINT 'Datos de DetallesPedido eliminados correctamente';
			END
		ELSE
			BEGIN
			PRINT 'La tabla [dbo][DetallesPedido] no existe.'
			END
	COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
		ROLLBACK TRANSACTION;
		THROW
	END CATCH
GO

-- PEDIDOS
BEGIN TRANSACTION
	BEGIN TRY
		--VALIDACION
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Pedidos'
			AND TABLE_SCHEMA ='dbo')
			BEGIN
				--ELIMINAR: DATOS DE DETALLES PEDIDO
				DELETE FROM dbo.Pedidos;
				PRINT 'Datos de Pedidos eliminados correctamente';
			END
		ELSE
			BEGIN
			PRINT 'La tabla [dbo][Pedidos] no existe.'
			END
	COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
		ROLLBACK TRANSACTION;
		THROW
	END CATCH
GO

-- CLIENTES
BEGIN TRANSACTION
	BEGIN TRY
		--VALIDACION
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Clientes'
			AND TABLE_SCHEMA ='dbo')
			BEGIN
				--ELIMINAR: DATOS DE DETALLES PEDIDO
				DELETE FROM dbo.Clientes
				PRINT 'Datos de Clientes eliminados correctamente';
			END
		ELSE
			BEGIN
			PRINT 'La tabla [dbo][Clientes] no existe.'
			END
	COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
		ROLLBACK TRANSACTION;
		THROW
	END CATCH
GO

-- PRODUCTOS
BEGIN TRANSACTION
	BEGIN TRY
		--VALIDACION
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Productos'
			AND TABLE_SCHEMA ='dbo')
			BEGIN
				--ELIMINAR: DATOS DE DETALLES PEDIDO
				DELETE FROM dbo.Productos
				PRINT 'Datos de Productos eliminados correctamente';
			END
		ELSE
			BEGIN
			PRINT 'La tabla [dbo][Productos] no existe.'
			END
	COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
		ROLLBACK TRANSACTION;
		THROW
	END CATCH
GO

-- AuditoriasProductos
BEGIN TRANSACTION
	BEGIN TRY
		--VALIDACION
		IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'AuditoriaProductos'
			AND TABLE_SCHEMA ='dbo')
			BEGIN
				--ELIMINAR: DATOS DE DETALLES PEDIDO
				DELETE FROM dbo.AuditoriaProductos
				PRINT 'Datos de AuditoriaProductos eliminados correctamente';
			END
		ELSE
			BEGIN
			PRINT 'La tabla [dbo][AuditoriaProductos] no existe.'
			END
	COMMIT TRANSACTION;
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
		ROLLBACK TRANSACTION;
		THROW
	END CATCH
GO