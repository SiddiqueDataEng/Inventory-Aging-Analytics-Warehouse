/*
 * Inventory Aging Analytics Warehouse
 * Project #51 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, SSRS
 * Created: 2014
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'AgingDW')
BEGIN
    ALTER DATABASE AgingDW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE AgingDW;
END
GO

CREATE DATABASE AgingDW
ON PRIMARY
(
    NAME = 'AgingDW_Data',
    FILENAME = 'C:\SQLData\AgingDW_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'AgingDW_Log',
    FILENAME = 'C:\SQLData\AgingDW_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE AgingDW SET RECOVERY SIMPLE;
ALTER DATABASE AgingDW SET AUTO_UPDATE_STATISTICS ON;
GO

USE AgingDW;
GO

PRINT 'Database AgingDW created successfully';
PRINT 'Project: Inventory Aging Analytics Warehouse';
PRINT 'Description: Slow-moving stock identification';
GO
