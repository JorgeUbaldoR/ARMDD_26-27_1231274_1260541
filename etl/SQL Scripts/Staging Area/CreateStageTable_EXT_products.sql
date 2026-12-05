IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'EXT_products')
BEGIN
    CREATE TABLE [dbo].[EXT_products]
    (
        [reference]        [char](18)      NULL,
        [designation]      [char](60)      NULL,
        [family]           [varchar](18)   NULL,
        [category]         [int]           NULL,
        [supplyer]         [numeric](10,0) NULL,
        [vat_rate]         [numeric](2,0)  NULL,
        [classification]   [varchar](20)   NULL,
        [create_date]      [date]          NULL,
        [create_time]      [time]          NULL,
        [last_update_date] [date]          NULL,
        [last_update_time] [time]          NULL,
        [LoadDate]         [datetime]      NOT NULL DEFAULT (GETDATE())
    )
END
ELSE
    TRUNCATE TABLE [dbo].[EXT_products]