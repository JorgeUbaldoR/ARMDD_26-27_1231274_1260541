IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'EXT_invoices')
BEGIN
    CREATE TABLE [dbo].[EXT_invoices]
    (
        [invoice_stamp_id] [char](25)      NULL,
        [invoice_date]     [date]          NULL,
        [customer]         [numeric](10,0) NULL,
        [employee]         [numeric](6,0)  NULL,
        [payment_date]     [date]          NULL,
        [currency]         [varchar](11)   NULL,
        [products_total]   [numeric](19,6) NULL,
        [shipping_cost]    [numeric](19,6) NULL,
        [total_for_vat]    [numeric](19,6) NULL,
        [vat_value]        [numeric](19,6) NULL,
        [final_total]      [numeric](19,6) NULL,
        [create_date]      [date]          NULL,
        [create_time]      [time]          NULL,
        [last_update_date] [date]          NULL,
        [last_update_time] [time]          NULL,
        [LoadDate]         [datetime]      NOT NULL DEFAULT (GETDATE())
    )
END
ELSE
    TRUNCATE TABLE [dbo].[EXT_invoices]
