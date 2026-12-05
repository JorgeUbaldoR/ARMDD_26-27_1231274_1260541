IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'EXT_categories')
BEGIN
    CREATE TABLE [dbo].[EXT_categories]
    (
        [Code]     [int]         NULL,
        [Category] [varchar](35) NULL,
        [LoadDate] [datetime]    NOT NULL DEFAULT (GETDATE())
    )
END
ELSE
    TRUNCATE TABLE [dbo].[EXT_categories]
