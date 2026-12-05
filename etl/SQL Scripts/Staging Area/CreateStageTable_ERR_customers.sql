IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'ERR_customers')
BEGIN
    CREATE TABLE [dbo].[ERR_customers]
    (
        [ErrorID]           [int]           IDENTITY(1,1) NOT NULL,
        [number]            [numeric](10,0) NULL,
        [name]              [varchar](55)   NULL,
        [taxpayer_number]   [varchar](20)   NULL,
        [clity]             [varchar](43)   NULL,
        [zip_code]          [varchar](45)   NULL,
        [zone]              [numeric](5,0)  NULL,
        [type]              [varchar](20)   NULL,
        [days_pay_invoices] [numeric](3,0)  NULL,
        [segment]           [varchar](25)   NULL,
        [create_date]       [date]          NULL,
        [create_time]       [time]          NULL,
        [last_update_date]  [date]          NULL,
        [last_update_time]  [time]          NULL,
        [ErrorCode]         [varchar](20)   NOT NULL,
        [ErrorDescription]  [varchar](255)  NOT NULL,
        [ErrorDate]         [datetime]      NOT NULL,
        CONSTRAINT [PK_ERR_customers] PRIMARY KEY ([ErrorID])
    )
END
