IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'EXT_families')
BEGIN
    CREATE TABLE [dbo].[EXT_families]
    (
        [reference]        [varchar](18) NULL,
        [name]             [varchar](60) NULL,
        [classification]   [varchar](20) NULL,
        [create_date]      [date]        NULL,
        [create_time]      [time]        NULL,
        [last_update_date] [date]        NULL,
        [last_update_time] [time]        NULL,
        [LoadDate]         [datetime]    NOT NULL DEFAULT (GETDATE())
    )
END
ELSE
    TRUNCATE TABLE [dbo].[EXT_families]
