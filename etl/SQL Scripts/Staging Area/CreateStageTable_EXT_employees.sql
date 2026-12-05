IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'EXT_employees')
BEGIN
    CREATE TABLE [dbo].[EXT_employees]
    (
        [number]           [numeric](6,0) NULL,
        [code]             [varchar](20)  NULL,
        [name]             [varchar](30)  NULL,
        [group]            [varchar](20)  NULL,
        [departament]      [varchar](20)  NULL,
        [chief]            [numeric](6,0) NULL,
        [create_date]      [date]         NULL,
        [create_time]      [time]         NULL,
        [last_update_date] [date]         NULL,
        [last_update_time] [time]         NULL,
        [LoadDate]         [datetime]     NOT NULL DEFAULT (GETDATE())
    )
END
ELSE
    TRUNCATE TABLE [dbo].[EXT_employees]