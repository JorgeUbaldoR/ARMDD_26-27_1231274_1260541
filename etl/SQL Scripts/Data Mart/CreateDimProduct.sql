IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'DimProduct')
BEGIN
    CREATE TABLE [dbo].[DimProduct]
    (
        [ProductKey]       [int]          IDENTITY(1,1) NOT NULL,
        [ProductReference] [varchar](18)  NOT NULL,
        [Designation]      [varchar](60)  NOT NULL,
        [Family]           [varchar](60)  NOT NULL,
        [Classification]   [varchar](20)  NOT NULL,
        [Category]         [varchar](35)  NOT NULL,
        [VatRate]          [numeric](5,2) NOT NULL,
        [StartDate]        [datetime]     NOT NULL,
        [EndDate]          [datetime]     NULL,
        [IsCurrent]        [bit]          NOT NULL,
        CONSTRAINT [PK_DimProduct] PRIMARY KEY ([ProductKey])
    )

    CREATE NONCLUSTERED INDEX [NonClusteredIndex-ProductReference] ON [dbo].[DimProduct] ([ProductReference])

    -- Membro -1: produto desconhecido
    SET IDENTITY_INSERT [dbo].[DimProduct] ON
    INSERT [dbo].[DimProduct] ([ProductKey], [ProductReference], [Designation], [Family], [Classification], [Category], [VatRate], [StartDate], [EndDate], [IsCurrent])
    VALUES (-1, N'Desconhecido', N'Desconhecido', N'Desconhecido', N'Desconhecido', N'Desconhecido', 0, N'1900-01-01', NULL, 1)
    SET IDENTITY_INSERT [dbo].[DimProduct] OFF
END