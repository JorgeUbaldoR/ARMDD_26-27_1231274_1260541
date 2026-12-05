IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'TRF_Supplier')
BEGIN
    CREATE TABLE [dbo].[TRF_Supplier]
    (
        [SupplierNumber] [numeric](10,0) NOT NULL,
        [Name]           [varchar](55)   NOT NULL,
        [TaxpayerNumber] [varchar](20)   NULL,
        [SupplierType]   [varchar](20)   NOT NULL,
        [EntityType]     [varchar](20)   NOT NULL,
        [PostalCode]     [varchar](10)   NULL,
        [City]           [varchar](45)   NOT NULL,
        [Locality]       [varchar](43)   NULL,
        [Zone]           [varchar](50)   NOT NULL,
        [Country]        [varchar](50)   NOT NULL,
        CONSTRAINT [PK_TRF_Supplier] PRIMARY KEY ([SupplierNumber])
    )
END
ELSE
    TRUNCATE TABLE [dbo].[TRF_Supplier]