USE SGRATI;
GO

-- =========================================================================
-- Author:Lot Abisai
-- Create Date: 20261123
-- Description: Creación de las tablas para la BD
-- =========================================================================

BEGIN TRANSACTION
	BEGIN TRY
		IF NOT EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = N'Roles' AND TABLE_SCHEMA = 'dbo')
		BEGIN
			CREATE TABLE Roles (
                IdRol INT IDENTITY(1,1) PRIMARY KEY,
                NombreRol VARCHAR(50) NOT NULL UNIQUE,
                Activo BIT NOT NULL DEFAULT 1
            );
			PRINT 'Tabla Roles creada correctamente'
		END
		ELSE
		BEGIN
			PRINT 'Tabla Roles ya existe'
		END
	COMMIT TRANSACTION
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0
			ROLLBACK TRANSACTION
		PRINT('Hubo un error al intentar crear tabla');
	END CATCH
GO

-- Tabla de Regiones
CREATE TABLE dbo.Usuarios (
    IdUsuario INT IDENTITY(1,1) PRIMARY KEY,
    NombreUsuario NVARCHAR(30) NOT NULL,
    ApPaterno NVARCHAR(50) NOT NULL,
    ApMaterno NVARCHAR(50) NOT NULL,
    EmailUsuario NVARCHAR(100) NOT NULL UNIQUE,
    PassUsuario NVARCHAR(200) NOT NULL,
    UserUsuario NVARCHAR(20) NOT NULL,
    TelUsuario NVARCHAR(10) NOT NULL,
        CONSTRAINT FK_Usuarios_Roles FOREIGN KEY (IdRol) REFERENCES dbo.Roles(IdRol)
);
-- Tabla de Proveedores
CREATE TABLE dbo.Proveedores (
    IdProveedor INT IDENTITY(1,1) PRIMARY KEY,
    NombreProveedor NVARCHAR(30) NOT NULL,
    RFC NVARCHAR(13) NOT NULL,
    TelefonoProveedor NVARCHAR(10) NOT NULL,
    EmailProveedor NVARCHAR(100) NOT NULL UNIQUE,
    ActividadProveedor NVARCHAR(20) NOT NULL,
    FechaEntrega DATETIME NOT NULL,
    Observaciones NVARCHAR(200) NOT NULL
);

-- Tabla de Activos
CREATE TABLE dbo.Activos (
    IdActivo INT IDENTITY(1,1) PRIMARY KEY,
    UbicacionActivo NVARCHAR(200) NOT NULL,
    FechaRegistro DATETIME NOT NULL,
    FechaAsignacion DATE NOT NULL,
    FechaMantenimiento DATE NOT NULL,
    FechaBaja DATE NOT NULL,
    EstadoActivo NVARCHAR (20),
    DescripcionActivo NVARCHAR (200),
        CONSTRAINT FK_Activo_Usuario FOREIGN KEY (IdUsuario) REFERENCES dbo.Usuarios(IdUsuario),
        CONSTRAINT FK_Activo_Proveedor FOREIGN KEY (IdProveedor) REFERENCES dbo.Proveedores(IdProveedor)
);