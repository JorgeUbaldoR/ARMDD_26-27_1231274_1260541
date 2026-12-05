IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'TRF_Customer')
BEGIN
    CREATE TABLE [dbo].[TRF_Customer]
    (
        [CustomerNumber]        [numeric](10,0) NOT NULL,
        [Name]                  [varchar](55)   NOT NULL,
        [TaxpayerNumber]        [varchar](20)   NULL,
        [CustomerType]          [varchar](20)   NOT NULL,
        [Segment]               [varchar](25)   NOT NULL,
        [PaymentTermDays]       [smallint]      NOT NULL,
        [PostalCode]            [varchar](10)   NULL,
        [City]                  [varchar](45)   NOT NULL,
        [Locality]              [varchar](43)   NULL,
        [Zone]                  [varchar](50)   NOT NULL,
        [Country]               [varchar](50)   NOT NULL,
        CONSTRAINT [PK_TRF_Customer] PRIMARY KEY ([CustomerNumber])
    )
END
ELSE
    TRUNCATE TABLE [dbo].[TRF_Customer]
