IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'EXT_suplliers')
BEGIN
    CREATE TABLE [dbo].[EXT_suplliers]
    (
        [number]           [numeric](10,0) NULL,
        [name]             [varchar](55)   NULL,
        [taxpayer_number]  [varchar](20)   NULL,
        [city]             [varchar](43)   NULL,
        [zip_code]         [varchar](45)   NULL,
        [zone]             [numeric](5,0)  NULL,
        [type]             [varchar](20)   NULL,
        [create_date]      [date]          NULL,
        [create_time]      [time]          NULL,
        [last_update_date] [date]          NULL,
        [last_update_time] [time]          NULL,
        [LoadDate]         [datetime]      NOT NULL DEFAULT (GETDATE())
    )
END
ELSE
    TRUNCATE TABLE [dbo].[EXT_suplliers]