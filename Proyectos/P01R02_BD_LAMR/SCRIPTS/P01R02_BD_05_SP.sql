USE GenDic
GO 

/*
PROYECTO: P01R02_BD_LAMR
AUTOR: Lot Abisai Mariscal Ramos
FECHA: 20261127
DESCRIPCIÓN: Crear los sp
*/

CREATE OR ALTER PROCEDURE spObtenerClientePorID
	@Cliente INT
		AS
			BEGIN
				SELECT
				ClienteID,
				Nombre,
				Email,
				Telefono
				FROM Clientes
				WHERE ClienteID=@Cliente
			END
GO

CREATE OR ALTER PROCEDURE spInsertarPedido
	@ClienteID INT = 1,
	@Total DECIMAL(10,2)=500,
	@Estado NVARCHAR(20) = 'Pendiente',
	@NuevoPedidoID INT OUTPUT 
AS
BEGIN
	INSERT INTO Pedidos(ClienteID,Total,Estado,Fecha)
	VALUES (@ClienteID,@Total,@Estado,GETDATE());

	SET @NuevoPedidoID = SCOPE_IDENTITY();

	SELECT @NuevoPedidoID AS PedidoCreado;
	END;
	GO

	CREATE OR ALTER PROCEDURE dbo.spConsultarContenidoTablasGenDic
	AS
	BEGIN

	SELECT * FROM dbo.Productos;
	SELECT * FROM dbo.Clientes;
	SELECT * FROM dbo.Pedidos;
	SELECT * FROM dbo.DetallesPedido;
	SELECT * FROM dbo.AuditoriaProductos;

	END
GO

