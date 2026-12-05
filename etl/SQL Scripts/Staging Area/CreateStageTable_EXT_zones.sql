IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'EXT_zones')
BEGIN
    CREATE TABLE [dbo].[EXT_zones]
    (
        [code]     [numeric](5,0) NULL,
        [zone]     [varchar](50)  NULL,
        [LoadDate] [datetime]     NOT NULL DEFAULT (GETDATE())
    )
END
ELSE
    TRUNCATE TABLE [dbo].[EXT_zones]
