USE GenDic
GO

--TIPOS DE TABLAS Y TABLAS TEMPORALES
--TABLA DE TIPO DE VARIABLE esta vive en tiempo de ejecución del script
DECLARE
@TABLA1 TABLE(
ID INT,
NOMBRE VARCHAR,
TELEFONO NUMERIC(10)
);

INSERT INTO @TABLA1 VALUES(1,'J',123);

SELECT * FROM @TABLA1;

--Temporary tables
--#Temporary table esta vive durante el tiempo de sesión
--Hasta que cerramos el servidor los datos están alojados fisicamente

create table #users(
nombre varchar(10),
clave varchar(10),
primary key(nombre)
)

SELECT * FROM #users;

INSERT INTO #users VALUES('nek','123');

--TABLAS FISICAS
--tblPersonal, esta tabla va tener la información de los trabajadores
CREATE TABLE tblPersonal(
id INT PRIMARY KEY IDENTITY(1,1),
nombre NVARCHAR (50),
apellidoPaterno NVARCHAR(50),
apellidoMatero NVARCHAR(50),
puesto NVARCHAR(50),
estatus BIT,
fechaRegistro DATETIME DEFAULT GETDATE()
)
GO

--PRODUCTOS
DECLARE
@Productos1 TABLE(
				Productoid INT, --Le esta dando Identidad Referencial
				Nombre NVARCHAR(100) NOT NULL,
				Categoria NVARCHAR(50) NOT NULL,
				Precio DECIMAL(10,2),
				Stock INT DEFAULT 0,  --Default asigna el 0 como automatico sí no hay dato
				FechaCreacion DATETIME DEFAULT GETDATE());
INSERT INTO @Productos1 (Nombre, Categoria, Precio,Stock)
VALUES ('Jugo de naranja','Bebidas', 15,15);
SELECT * FROM @Productos1;

create table #Productos1(
				Productoid INT, --Le esta dando Identidad Referencial
				Nombre NVARCHAR(100) NOT NULL,
				Categoria NVARCHAR(50) NOT NULL,
				Precio DECIMAL(10,2),
				Stock INT DEFAULT 0,  --Default asigna el 0 como automatico sí no hay dato
				FechaCreacion DATETIME DEFAULT GETDATE()
);
--INSERT INTO @Productos1(Nombre, Categoria, Precio,Stock)
--VALUES ('Cafe americano','Bebidas', 20.5, 5);
INSERT INTO #Productos1(Nombre, Categoria, Precio,Stock)
VALUES ('Cafe americano','Bebidas', 30, 5);
SELECT * FROM #Productos1;

--CLIENTES
DECLARE
@Clientes1 TABLE(
ClienteID INT,
				Nombre NVARCHAR(100) NOT NULL,
				Email NVARCHAR(100) NOT NULL,
				Telefono NVARCHAR(15)
			);

create table #Clientes1(
				ClienteID INT,
				Nombre NVARCHAR(100) NOT NULL,
				Email NVARCHAR(100) NOT NULL,
				Telefono NVARCHAR(15)
			);
			/*
--Pedidos
DECLARE
@Pedidos TABLE(
				PedidoID INT,
				ClienteID INT FOREIGN KEY REFERENCES Clientes(ClienteID),
				Fecha DATETIME DEFAULT GETDATE(),
				Total DECIMAL(10,2) NOT NULL,
				Estado NVARCHAR(20) DEFAULT 'Pendientes'
			);

create table #Pedidos(
	            PedidoID INT PRIMARY KEY IDENTITY(1,1),
				ClienteID INT FOREIGN KEY REFERENCES Clientes(ClienteID),
				Fecha DATETIME DEFAULT GETDATE(),
				Total DECIMAL(10,2) NOT NULL,
				Estado NVARCHAR(20) DEFAULT 'Pendientes'
			);

--Detalles pedido
DECLARE
@DetallesPedido1 TABLE(
	DetalleID INT PRIMARY KEY IDENTITY(1,1), -- Le estas dando Identidad Referencial
					PedidoID INT FOREIGN KEY REFERENCES Pedidos(PedidoID),
					ProductoID INT FOREIGN KEY REFERENCES Productos1(ProductoID),
					ClienteID INT FOREIGN KEY REFERENCES Clientes1(ClienteID),
					Cantidad int NOT NULL,
					PrecioUnitario DECIMAL(10,2) NOT NULL
				);

create table #DetallesPedido1(
	DetalleID INT PRIMARY KEY IDENTITY(1,1), -- Le estas dando Identidad Referencial
					PedidoID INT FOREIGN KEY REFERENCES Pedidos(PedidoID),
					ProductoID INT FOREIGN KEY REFERENCES Productos(ProductoID),
					ClienteID INT FOREIGN KEY REFERENCES Clientes(ClienteID),
					Cantidad int NOT NULL,
					PrecioUnitario DECIMAL(10,2) NOT NULL
				);

--AuditoriaProductos
DECLARE
@AuditoriaProductos1 TABLE(
	AuditoriaID INT PRIMARY KEY IDENTITY(1,1),
			ProductoID INT,
			Accion NVARCHAR(20),
			PrecioAnterior DECIMAL(10,2),
			PrecioNuevo DECIMAL(10,2),
			Usuario NVARCHAR(100),
			Fecha DATETIME DEFAULT GETDATE()
		);

create table #AuditoriaProductos(
	AuditoriaID INT PRIMARY KEY IDENTITY(1,1),
			ProductoID INT,
			Accion NVARCHAR(20),
			PrecioAnterior DECIMAL(10,2),
			PrecioNuevo DECIMAL(10,2),
			Usuario NVARCHAR(100),
			Fecha DATETIME DEFAULT GETDATE()
		);*/