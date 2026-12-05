IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'ERR_invoices_lines')
BEGIN
    CREATE TABLE [dbo].[ERR_invoices_lines]
    (
        [ErrorID]               [int]           IDENTITY(1,1) NOT NULL,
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
        [ErrorCode]             [varchar](20)   NOT NULL,
        [ErrorDescription]      [varchar](255)  NOT NULL,
        [ErrorDate]             [datetime]      NOT NULL,
        CONSTRAINT [PK_ERR_invoices_lines] PRIMARY KEY ([ErrorID])
    )
END
