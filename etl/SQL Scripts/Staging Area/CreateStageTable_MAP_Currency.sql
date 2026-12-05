IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'MAP_Currency')
BEGIN
    CREATE TABLE [dbo].[MAP_Currency]
    (
        [SourceValue]  [varchar](11) NOT NULL,
        [CurrencyCode] [char](3)     NOT NULL,
        [CurrencyName] [varchar](30) NOT NULL,
        [Symbol]       [nvarchar](5) NULL,
        CONSTRAINT [PK_MAP_Currency] PRIMARY KEY ([SourceValue])
    )

    INSERT [dbo].[MAP_Currency] ([SourceValue], [CurrencyCode], [CurrencyName], [Symbol]) VALUES (N'EURO', N'EUR', N'Euro', NCHAR(8364))
END
