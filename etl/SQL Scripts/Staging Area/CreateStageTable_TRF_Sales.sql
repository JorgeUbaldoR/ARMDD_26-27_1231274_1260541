IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'TRF_Sales')
BEGIN
    CREATE TABLE [dbo].[TRF_Sales]
    (
        [InvoiceLineNumber] [varchar](25)   NOT NULL,
        [InvoiceNumber]     [varchar](25)   NOT NULL,
        [InvoiceDate]       [date]          NOT NULL,
        [PaymentDate]       [date]          NULL,
        [CustomerNumber]    [numeric](10,0) NOT NULL,
        [ProductReference]  [varchar](18)   NOT NULL,
        [SupplierNumber]    [numeric](10,0) NULL,
        [EmployeeNumber]    [numeric](6,0)  NOT NULL,
        [CurrencyCode]      [char](3)       NOT NULL,
        [Quantity]          [numeric](14,4) NOT NULL,
        [UnitPrice]         [numeric](19,6) NOT NULL,
        [NetAmount]         [numeric](19,6) NOT NULL,
        [VatAmount]         [numeric](19,6) NOT NULL,
        [ShippingCost]      [numeric](19,6) NOT NULL,
        [GrossAmount]       [numeric](19,6) NOT NULL,
        [ExchangeRate]      [numeric](19,6) NOT NULL,
        [UnitPriceEUR]      [numeric](19,6) NOT NULL,
        [NetAmountEUR]      [numeric](19,6) NOT NULL,
        [VatAmountEUR]      [numeric](19,6) NOT NULL,
        [ShippingCostEUR]   [numeric](19,6) NOT NULL,
        [GrossAmountEUR]    [numeric](19,6) NOT NULL,
        CONSTRAINT [PK_TRF_Sales] PRIMARY KEY ([InvoiceLineNumber])
    )
END
ELSE
    TRUNCATE TABLE [dbo].[TRF_Sales]
