IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'DimCustomer')
BEGIN
    CREATE TABLE [dbo].[DimCustomer]
    (
        [CustomerKey]     [int]           IDENTITY(1,1) NOT NULL,
        [CustomerNumber]  [numeric](10,0) NOT NULL,
        [Name]            [varchar](55)   NOT NULL,
        [TaxpayerNumber]  [varchar](20)   NULL,
        [CustomerType]    [varchar](20)   NOT NULL,
        [Segment]         [varchar](25)   NOT NULL,
        [PaymentTermDays] [smallint]      NOT NULL,
        [PostalCode]      [varchar](10)   NULL,
        [City]            [varchar](45)   NOT NULL,
        [Locality]        [varchar](43)   NULL,
        [Zone]            [varchar](50)   NOT NULL,
        [Country]         [varchar](50)   NOT NULL,
        [StartDate]       [datetime]      NOT NULL,
        [EndDate]         [datetime]      NULL,
        [IsCurrent]       [bit]           NOT NULL,
        CONSTRAINT [PK_DimCustomer] PRIMARY KEY ([CustomerKey])
    )

    CREATE NONCLUSTERED INDEX [NonClusteredIndex-CustomerNumber] ON [dbo].[DimCustomer] ([CustomerNumber])

    -- Membro -1: cliente desconhecido
    SET IDENTITY_INSERT [dbo].[DimCustomer] ON
    INSERT [dbo].[DimCustomer] ([CustomerKey], [CustomerNumber], [Name], [TaxpayerNumber], [CustomerType], [Segment], [PaymentTermDays], [PostalCode], [City], [Locality], [Zone], [Country], [StartDate], [EndDate], [IsCurrent])
    VALUES (-1, -1, N'Desconhecido', NULL, N'Desconhecido', N'Desconhecido', 0, NULL, N'Desconhecido', NULL, N'Desconhecido', N'Desconhecido', N'1900-01-01', NULL, 1)
    SET IDENTITY_INSERT [dbo].[DimCustomer] OFF
END
