IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'TRF_Product')
BEGIN
    CREATE TABLE [dbo].[TRF_Product]
    (
        [ProductReference] [varchar](18)  NOT NULL,
        [Designation]      [varchar](60)  NOT NULL,
        [Family]           [varchar](60)  NOT NULL,
        [Classification]   [varchar](20)  NOT NULL,
        [Category]         [varchar](35)  NOT NULL,
        [VatRate]          [numeric](5,2) NOT NULL,
        CONSTRAINT [PK_TRF_Product] PRIMARY KEY ([ProductReference])
    )
END
ELSE
    TRUNCATE TABLE [dbo].[TRF_Product]