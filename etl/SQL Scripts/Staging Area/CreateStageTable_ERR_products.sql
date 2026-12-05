IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'ERR_products')
BEGIN
    CREATE TABLE [dbo].[ERR_products]
    (
        [ErrorID]          [int]           IDENTITY(1,1) NOT NULL,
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
        [ErrorCode]        [varchar](20)   NOT NULL,
        [ErrorDescription] [varchar](255)  NOT NULL,
        [ErrorDate]        [datetime]      NOT NULL,
        CONSTRAINT [PK_ERR_products] PRIMARY KEY ([ErrorID])
    )
END