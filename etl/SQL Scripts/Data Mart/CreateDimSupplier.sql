IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'DimSupplier')
BEGIN
    CREATE TABLE [dbo].[DimSupplier]
    (
        [SupplierKey]    [int]           IDENTITY(1,1) NOT NULL,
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
        [StartDate]      [datetime]      NOT NULL,
        [EndDate]        [datetime]      NULL,
        [IsCurrent]      [bit]           NOT NULL,
        CONSTRAINT [PK_DimSupplier] PRIMARY KEY ([SupplierKey])
    )

    CREATE NONCLUSTERED INDEX [NonClusteredIndex-SupplierNumber] ON [dbo].[DimSupplier] ([SupplierNumber])

    -- Membro -1: fornecedor desconhecido
    SET IDENTITY_INSERT [dbo].[DimSupplier] ON
    INSERT [dbo].[DimSupplier] ([SupplierKey], [SupplierNumber], [Name], [TaxpayerNumber], [SupplierType], [EntityType], [PostalCode], [City], [Locality], [Zone], [Country], [StartDate], [EndDate], [IsCurrent])
    VALUES (-1, -1, N'Desconhecido', NULL, N'Desconhecido', N'Desconhecido', NULL, N'Desconhecido', NULL, N'Desconhecido', N'Desconhecido', N'1900-01-01', NULL, 1)
    SET IDENTITY_INSERT [dbo].[DimSupplier] OFF
END