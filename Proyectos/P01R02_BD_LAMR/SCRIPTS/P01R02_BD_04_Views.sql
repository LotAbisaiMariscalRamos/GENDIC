USE GenDic
GO
/* 
PROYECTO: P01R02_BD_LAMR
AUTOR; LOT ABISAI MARISCAL RAMOS
FECHA: 20261126
DESCRIPCION: CREACIÓN DE VISTAS
*/
CREATE OR ALTER VIEW dbo.VWVistaResumenVentas
AS
	SELECT
	c.ClienteID,
	c.Nombre AS Cliente,
	c.Email,
	COUNT(p.PedidoID) AS TotalPedidos,
	ISNULL(SUM(p.Total),0) AS MontoTotal,
	MAX(p.Fecha) AS UltimaCompra
	FROM Clientes AS c
	INNER JOIN Pedidos AS p
	ON c.ClienteID = p.ClienteID
	GROUP BY c.ClienteID, c.Nombre, c.Email;
	GO
	SELECT * FROM [dbo].[VWVistaResumenVentas];
