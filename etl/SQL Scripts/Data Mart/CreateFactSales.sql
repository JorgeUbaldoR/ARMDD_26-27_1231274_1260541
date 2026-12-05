IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'FactSales')
BEGIN
    CREATE TABLE [dbo].[FactSales]
    (
        [InvoiceLineNumber] [varchar](25)   NOT NULL,
        [InvoiceNumber]     [varchar](25)   NOT NULL,
        [InvoiceDateKey]    [int]           NOT NULL,
        [PaymentDateKey]    [int]           NOT NULL,
        [CustomerKey]       [int]           NOT NULL,
        [ProductKey]        [int]           NOT NULL,
        [SupplierKey]       [int]           NOT NULL,
        [EmployeeKey]       [int]           NOT NULL,
        [CurrencyKey]       [int]           NOT NULL,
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
        CONSTRAINT [PK_FactSales] PRIMARY KEY ([InvoiceDateKey], [CustomerKey], [ProductKey], [InvoiceLineNumber])
    )
END
