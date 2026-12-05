IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'DimCurrency')
BEGIN
    CREATE TABLE [dbo].[DimCurrency]
    (
        [CurrencyKey]  [int]          IDENTITY(1,1) NOT NULL,
        [CurrencyCode] [char](3)      NOT NULL,
        [CurrencyName] [varchar](30)  NOT NULL,
        [Symbol]       [nvarchar](5)  NULL,
        CONSTRAINT [PK_DimCurrency] PRIMARY KEY ([CurrencyKey])
    )

    -- Membro -1: moeda desconhecida
    SET IDENTITY_INSERT [dbo].[DimCurrency] ON
    INSERT [dbo].[DimCurrency] ([CurrencyKey], [CurrencyCode], [CurrencyName], [Symbol]) VALUES (-1, N'N/D', N'Desconhecido', NULL)
    SET IDENTITY_INSERT [dbo].[DimCurrency] OFF
END
