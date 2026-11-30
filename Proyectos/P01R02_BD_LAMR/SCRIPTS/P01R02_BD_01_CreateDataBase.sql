/*
PROYECTO: P01R02_BD_LAMR
AUTOR: Lot Abisai Mariscal Ramos
FECHA: 20261124
DESCRIPCIÓN: Crear la base de datos

-- ACID Son las buenas practicas del desarrollo de BD
-- Atomicidad todas las instrucciones se comporta como una sola
-- Consistencia la base de datos pasa de un estado valido a otro una vez que se ejecute la transacción
-- (isolation) aislamiento Pueden existir varias transacciones ejecutandose pero deben afectarse entre si
-- Durabilidad Una vez se confirman los cambios esta va persistir en la BD

SOLID ES PARA PROGRAMACIÓN
-- Principio de responsabilidad unica
-- Principio de abierto o cerrado
-- Principio de sustitución de liskov
-- Principio de segregación de interfaces
-- Principio de inversión de dependencias
*/

IF NOT EXISTS(SELECT name FROM master.dbo.sysdatabases WHERE NAME = 'GenDic')
	BEGIN
		CREATE DATABASE GenDic;
		PRINT 'Base de datos GenDic creada correctamente'
	END
ELSE
	BEGIN
		PRINT 'La base de datos GenDic ya existe'
	END
