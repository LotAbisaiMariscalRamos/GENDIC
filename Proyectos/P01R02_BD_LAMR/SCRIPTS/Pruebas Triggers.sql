USE GenDic
GO

PRUEBAS TRIGGERS ---- (ACTUALIZAR UNA TABLA)
    --UPDATE
    --SELECT * FROM
    --Productos
    SET PRECIO = 30.00
    WHERE PRODUCTOID=2

    --UPDATE
    --SELECT *  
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

