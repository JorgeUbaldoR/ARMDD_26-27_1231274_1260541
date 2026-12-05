IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'EXT_invoices_lines')
BEGIN
    CREATE TABLE [dbo].[EXT_invoices_lines]
    (
        [invoice_line_stamp_id] [char](25)      NULL,
        [invoice_stamp_id]      [char](25)      NULL,
        [product]               [char](18)      NULL,
        [quantity]              [numeric](14,4) NULL,
        [unit_price]            [numeric](19,6) NULL,
        [line_total]            [numeric](19,6) NULL,
        [line_vat]              [numeric](19,6) NULL,
        [create_date]           [date]          NULL,
        [create_time]           [time]          NULL,
        [last_update_date]      [date]          NULL,
        [last_update_time]      [time]          NULL,
        [LoadDate]              [datetime]      NOT NULL DEFAULT (GETDATE())
    )
END
ELSE
    TRUNCATE TABLE [dbo].[EXT_invoices_lines]
