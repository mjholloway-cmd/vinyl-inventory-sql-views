-- ============================================================================
-- Project...: Vinyl Inventory Database - Reporting Views
-- Author....: Maya Holloway
-- Dialect...: T-SQL (Microsoft SQL Server)
-- Purpose...: Creates reusable SQL views for album inventory tracking and 
--             end-to-end sales/purchase reporting across 8 normalized tables.
--=============================================================================


-- ============================================================================
-- View 1: Album Inventory Report
-- Displays album details, artist, condition, purchase history, and seller info. 
-- =============================================================================
USE VVinylInventoryDatabaseII;
GO

IF OBJECT_ID('vw_AlbumInventoryReport', 'V') IS NOT NULL
    DROP VIEW vw_AlbumInventoryReport;
GO

Create View vw_AlbumInventoryReport AS
SELECT
     Album.AlbumKey,
	 Artist.Artist,
	 Inventory.InventoryKey,
	 Inventory.InventoryPrice,
     Inventory.Condition,
     Purchase.PurchaseDate,
	 PurchaseDetail.PurchasePrice,
	 CONCAT(
         Person.PersonLastName, ' ',		
		 Person.PersonFirstName, ' ',
		 Person.PersonPhone,' ', 
		 Person.PersonEmail 
	 ) AS Person,
	 Person.PersonKey,
     PurchaseDetail.PurchaseDetailKey
	 
FROM Album
INNER JOIN ArtistAlbum ON Album.AlbumKey=ArtistAlbum.AlbumKey
INNER JOIN Artist ON ArtistAlbum.ArtistKey = Artist.ArtistKey
INNER JOIN Inventory ON Inventory.AlbumKey = Album.AlbumKey
INNER JOIN PurchaseDetail ON Inventory.InventoryKey = PurchaseDetail.InventoryKey
INNER JOIN Purchase ON PurchaseDetail.PurchaseKey = Purchase.PurchaseKey
INNER JOIN Person ON Purchase.PersonKey = Person.PersonKey;
GO

--=================================================================================
-- View 2: Complete Detailed Report ("The Whole Kit and Caboodle")
--Connects sales, customers, inventory condition, album/artist data, and original purchase cost.
--=================================================================================
IF OBJECT_ID('vw_CompleteDetailedReport', 'V') IS NOT NULL
    DROP VIEW vw_CompleteDetailedReport;
GO

CREATE VIEW vw_CompleteDetailedReport AS
SELECT
	Sale.SaleKey,
	Sale.SaleDate,
    Person.PersonKey,   
    CONCAT(Person.PersonLastName, ' ', Person.PersonFirstName)AS Person,
    Person.PersonPhone,
    Person.PersonEmail,
    SaleDeatail.SaleDetailPrice,
    Inventory.Condition,
    Album.AlbumKey,
    Album.AlbumTitle,
    Artist.Artist,
    Purchase.PurchaseDate,
    PurchaseDetail.PurchasePrice
FROM Sale
INNER JOIN Person ON Sale.PersonKey = Person.PersonKey
INNER JOIN SaleDeatail ON Sale.SaleKey = SaleDeatail.SaleKey
INNER JOIN Inventory ON SaleDeatail.InventoryKey = Inventory.InventoryKey
INNER JOIN Album ON Inventory.AlbumKey = Album.AlbumKey
INNER JOIN ArtistAlbum ON Album.AlbumKey = ArtistAlbum.AlbumKey
INNER JOIN Artist ON ArtistAlbum.ArtistKey = Artist.ArtistKey
INNER JOIN PurchaseDetail ON PurchaseDetail.InventoryKey = Inventory.InventoryKey
INNER JOIN Purchase ON PurchaseDetail.PurchaseKey = Purchase.PurchaseKey
GO

--=============================================================================
-- Test Both Views
--=============================================================================
SELECT * FROM vw_AlbumInventoryReport;
SELECT * FROM vw_CompleteDetailedReport;
GO