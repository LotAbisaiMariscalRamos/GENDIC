USE GenDic
GO

-- =========================================================================
-- Author: Lot abisai
-- Create Date: 20261124
-- Description: Consultas generales
-- =========================================================================

SELECT * FROM [dbo].[Productos]
SELECT * FROM [dbo].[Pedidos]
SELECT * FROM [dbo].[DetallesPedido]
SELECT * FROM [dbo].[AuditoriaProductos]
SELECT * FROM [dbo].[Clientes]
--SELECT TOP 10 * FROM Clientes
--SELECT COUNT(*) FROM Clientes
SP_HELP 'Productos'
SP_HELP 'Pedidos'
SP_HELP 'DetallesPedido'
SP_HELP 'AuditoriaProductos'
SP_HELP 'Clientes'

SELECT @@SERVERNAME

-- ORDENA DE FORMA DESCENDENTE LA FECHA DE REGISTRO DE LA TABLA CLIENTES (INTERCEPCION)
SELECT 
		c.Nombre AS Cliente,
		p.PedidoID,
		p.Fecha,
		p.Total,
		p.Estado
		FROM Clientes AS c
		LEFT JOIN Pedidos AS p ON c.ClienteID = p.ClienteID
		ORDER BY P.Fecha DESC
GO

--Ordena los pedidos de forma descendente la fecha de registro
SELECT 
    c.Nombre AS Cliente,
    p.PedidoID,
    p.Fecha,
    p.Total,
    p.Estado
FROM Clientes AS c
INNER JOIN Pedidos AS p 
    ON c.ClienteID = p.ClienteID
ORDER BY p.Fecha DESC;
GO

SELECT 
    c.Nombre AS Cliente,
    p.PedidoID,
    p.Fecha,
    p.Total,
    p.Estado
FROM Clientes AS c
CROSS JOIN Pedidos AS p
WHERE c.ClienteID = p.ClienteID
ORDER BY p.Fecha DESC;
GO

--SACAR LOS CLIENTES QUE HICIERON PEDIDOS INCLUSO LOS QUE NO HAN HECHO PEDIDOS:
SELECT 
    c.Nombre AS Cliente,
    COUNT(p.PedidoID) AS TotalPedidos,
    ISNULL(SUM(p.Total),0) AS TotalGastado
    FROM Clientes AS c
    LEFT JOIN Pedidos AS p
    ON c.ClienteID = p.ClienteID
    GROUP BY c.ClienteID, c.Nombre
GO

-- JOINS CON COMBINACIONES DE TABLAS: REPORTE COMPLETO REAL
SELECT
    c.Nombre AS Cliente,
    p.PedidoID,
    p.Fecha,
    prod.Nombre AS Producto,
    dp.Cantidad,
    dp.PrecioUnitario,
    (dp.Cantidad * dp.PrecioUnitario) AS Subtotal
FROM Clientes AS c
INNER JOIN Pedidos AS p ON c.ClienteID = p.ClienteID
INNER JOIN DetallesPedido AS dp ON p.PedidoID = dp.PedidoID
INNER JOIN Productos AS prod ON dp.ProductoID = prod.ProductoID
WHERE p.Fecha >= '2024-01-01'
ORDER BY p.Fecha DESC, p.PedidoID
GO

SELECT * FROM VWVistaResumenVentas
WHERE TotalPedidos > 0
ORDER BY MontoTotal DESC;

---VISTA  SP
EXEC [dbo].[spObtenerClientePorID]
@CLIENTE =1

DECLARE @IDNuevo INT;
EXEC spInsertarPedido
    @ClienteID = 1,
    @Total = 15000.00,
    @NuevoPedidoID = @IDNuevo OUTPUT;

    PRINT 'Pedido creado con ID: '+CAST(@IDNuevo AS NVARCHAR);

    ---- PRUEBAS TRIGGERS (ACTUALIZAR UNA TABLA)
    --UPDATE
    --SELECT * FROM
    Productos
    SET PRECIO = 20.00
    WHERE PRODUCTOID=2

    --UPDATE
    SELECT *  
    Productos
    SET PRECIO = 40
    WHERE PRODUCTOID=6

    --UPDATE
    --SELECT * FROM
    Productos
    SET PRECIO = 35
    WHERE PRODUCTOID=4

    --UPDATE
    --SELECT * FROM
    Clientes
    SET TELEFONO = 7442280221
    WHERE ClienteID=2

    --UPDATE
    --SELECT * FROM
    Clientes
    SET TELEFONO = 5576443482
    WHERE ClienteID=4

    --Agregar un nuevo registro
    INSERT INTO
    Productos(Nombre, Categoria, Precio,Stock,FechaCreacion)
    VALUES
    ('nosWheW','comWWida',1220,314,null);

    SELECT * FROM AuditoriaProductos;
    GO

    --ELIMINAR

    --DELETE 
    Productos
    WHERE Productoid=7

    --DELETE 
    Productos
    WHERE Productoid=8

    --DELETE
    Clientes
    WHERE ClienteID=6