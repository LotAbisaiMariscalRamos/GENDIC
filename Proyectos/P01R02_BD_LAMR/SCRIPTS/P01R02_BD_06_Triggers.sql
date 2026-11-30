USE GenDic
GO

/*
PR01R02_BD_LAMR
LOT ABISAI MARISCAL RAMOS
FECHA 20261126
DESCRIPCIÓN: CREACIÓN DE TRIGGERS

*/
CREATE OR ALTER TRIGGER TR_AuditarCambioPrecio
ON Productos
AFTER UPDATE
AS
BEGIN 
IF UPDATE (Precio)
BEGIN 
INSERT INTO AuditoriaProductos
(ProductoID,Accion,PrecioAnterior,PrecioNuevo,Usuario)

SELECT 
d.ProductoID,
'UPDATE',
d.Precio,
i.Precio,
SYSTEM_USER
FROM deleted AS d -- Te permite acceder a una tabla temporal para poder aceder al precio
INNER JOIN inserted AS i
ON
d.ProductoID=i.ProductoID
END
END
GO

CREATE OR ALTER TRIGGER TR_ValidarPrecioAntesUpdate
ON Productos 
INSTEAD OF UPDATE 
AS
BEGIN 
IF EXISTS (SELECT 1 FROM inserted WHERE Precio<=0)
BEGIN 
THROW 50001, 'El precio debe ser mayor a cero',1;
END 

UPDATE p
SET 
p.Nombre =i.Nombre, 
p.Categoria= i.Categoria,
p.Precio= i.Precio,
p.Stock=i.Stock,
p.FechaCreacion = i.FechaCreacion
FROM Productos AS p
INNER JOIN inserted AS i --Valores nuevos que se requerian guardar 
ON
p.ProductoID = i.ProductoID
END 
GO

--Auditar tabla AuditoriaProductos AFTER INSERT

CREATE OR ALTER TRIGGER TR_AuditarInsertProducto
ON Productos 
AFTER INSERT 
AS 
BEGIN 
INSERT INTO AuditoriaProductos
(ProductoID,Accion,PrecioAnterior,PrecioNuevo,Usuario)

SELECT 
i.ProductoID,
'INSERT',
NULL,
i.Precio,
SYSTEM_USER
FROM inserted AS i --es un INSERTE solo existe Inserted 
END 
GO 

CREATE OR ALTER TRIGGER TR_ValidarPrecioAntesInsert 
ON Productos --tabla a validad 
INSTEAD OF INSERT
AS
BEGIN 
IF EXISTS (SELECT 1 FROM inserted WHERE Precio<=0)
BEGIN 
THROW 50001,'El precio deber ser mayor a cero',1;
END

--Si paso la validacion, hacemos nosotros el INSERT que se cancelo 
INSERT INTO Productos (Nombre,Categoria,Precio,Stock,FechaCreacion)
SELECT
i.Nombre,
i.Categoria,
i.Precio,
i.Stock,
i.FechaCreacion
FROM inserted AS i --datos que se quieren guardar 
END 
GO

-- Auditar tabla AuditoriaProductos AFTER DELETE 

CREATE OR ALTER TRIGGER TR_AuditarDeleteProducto
ON Productos 
AFTER DELETE 
AS 
BEGIN 
INSERT INTO AuditoriaProductos
(ProductoID,Accion,PrecioAnterior,PrecioNuevo,Usuario)

SELECT 
d.ProductoID,
'DELETE',
d.Precio,
NULL,
SYSTEM_USER
FROM deleted AS d --en un deletd solo existe "deleted"
END 
GO 

--Validad ANTES de borrar (INSTEAD OF)
CREATE OR ALTER TRIGGER TR_ValidarAntesDelete
ON Productos
INSTEAD OF DELETE 
AS
BEGIN
IF EXISTS (
   SELECT 1 
   FROM deleted AS d --Productos que se querian borrar
   INNER JOIN DetallesPedido AS dp
   ON
   d.ProductoID= dp.ProductoID
)
BEGIN 
PRINT 'No se puede borrar un producto que ya tiene ventas';
END 
BEGIN  
        -- THROW detiene la ejecución automáticamente y lanza el error controlado
        THROW 50001, 'No se puede borrar un producto que ya tiene ventas', 1;
    END 
--Si no tiene ventas, hacemos nosotros DELETE que se cancelo
DELETE p
FROM Productos AS p
INNER JOIN deleted AS d 
ON
p.ProductoID = d.ProductoID
END 
GO
