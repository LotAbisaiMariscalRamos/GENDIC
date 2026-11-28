USE GenDic
GO

/*
PROYECTO: P01R01_DB_LAMR
AUTOR: LOT ABISAI
FECHA: 20261124
Description: Carga Inicial
*/

INSERT INTO Productos(Nombre, Categoria, Precio,Stock)
VALUES ('Cafe americano','Bebidas', 20.00, 5),
	   ('Capuchino', 'Bebidas', 45.00, 10),
	   ('Croissant', 'Panaderia', 25.00,50),
	   ('Cafe expresso','Bebidas',25.00,55),
	   ('Cafe capucchino','Bebidas',30.00,50),
	   ('Cafe mocha','Bebidas',30.00,50),
	   ('Cuerno','Panaderia',20.00,50),
	   ('Cemita','Panaderia',25.00,50),
	   ('Paste','Panaderia',35.00,50),
	   ('Muffin','Panaderia',30.00,50)
GO

INSERT INTO Clientes (Nombre, Email, Telefono)
VALUES ('Juan Pérez', 'juan@gmail.com', '5534576894'),
	   ('Pamela', 'pamela@gmail.com', '9671245786'),
	   ('Lot', 'lottaby@gmail.com', '7442280225'),
	   ('Abisai', 'abyy@gmail.com', '7744332211'),
	   ('Arleth', 'arleth@gmail.com', '5532415164'),
	   ('Genesis', 'gen@gmail.com', '5566778899'),
	   ('Maritzel', 'mari@gmail.com', '7443647212'),
	   ('Arely', 'arely@gmail.com', '6234163725'),
	   ('Isaias', 'isaias@gmail.com', '9900887766'),
	   ('Santiago', 'santi@gmail.com', '7766554433')
GO


INSERT INTO Pedidos (ClienteID,Total, Estado)
VALUES (1,20.00, 'Completado'),
	   (2,25.00, 'Completado'),
	   (1,25.00, 'Completado'),
	   (7,25.00, 'Completado'),
	   (3,45.00, 'Completado'),
	   (4,90.00, 'Completado'),
	   (5,150.00, 'Completado'),
	   (6,30.00, 'Completado'),
	   (7,30.00, 'Completado'),
	   (7,35.50, 'Completado') 

INSERT INTO DetallesPedido(PedidoID,ProductoID,ClienteID,Cantidad, PrecioUnitario)
VALUES (1,1,1,1,20.00),
       (2,3,2,1,25.00),
       (3,3,1,1,25.00),
	   (4,4,7,1,25.00),
	   (5,2,3,1,45.00),
	   (6,2,4,2,45.00)
GO