IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'MAP_SupplierEntityType')
BEGIN
    CREATE TABLE [dbo].[MAP_SupplierEntityType]
    (
        [SupplierNumber] [numeric](10,0) NOT NULL,
        [EntityType]     [varchar](20)   NOT NULL,
        CONSTRAINT [PK_MAP_SupplierEntityType] PRIMARY KEY ([SupplierNumber])
    )

    INSERT [dbo].[MAP_SupplierEntityType] ([SupplierNumber], [EntityType]) VALUES (3, N'Genérico')
    INSERT [dbo].[MAP_SupplierEntityType] ([SupplierNumber], [EntityType]) VALUES (13, N'Interno')
END