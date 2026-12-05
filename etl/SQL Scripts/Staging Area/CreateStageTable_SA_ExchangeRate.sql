IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'SA_ExchangeRate')
BEGIN
    CREATE TABLE [dbo].[SA_ExchangeRate]
    (
        [CurrencyCode] [char](3)       NOT NULL,
        [RateDate]     [date]          NOT NULL,
        [RateToEUR]    [numeric](19,6) NOT NULL,
        [Source]       [varchar](50)   NOT NULL,
        [LoadDate]     [datetime]      NOT NULL DEFAULT (GETDATE()),
        CONSTRAINT [PK_SA_ExchangeRate] PRIMARY KEY ([CurrencyCode], [RateDate])
    )
END
