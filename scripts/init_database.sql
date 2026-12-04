
/*
============================================================
Create Data Warehouse Schemas
============================================================

Script purpose
    Create the bronze, silver, and gold schemas in the
    existing DataWerehouse database.

    bronze - Stores raw ERP and CRM data from CSV files.
    silver - Stores cleaned and standardized data.
    gold   - Organizes data for reporting and analysis.
*/
USE master;
GO

----Drop and create again The 'DataWerehouse' database
if exists (select 1 from sys.database where name ='DataWerehouse')
Begin
	Alter DATABASE DataWerehouse set single user with Rollback immediate;
	Drop DATABASE DataWerehouse;
END;
GO

--Create 'DataWereHouse' database
CREATE DATABASE DataWerehouse;
Go

use DataWerehouse;
Go

-- Create Schemas
Create Schema bronze;
Go

Create Schema silver;
Go

Create Schema gold;
Go




