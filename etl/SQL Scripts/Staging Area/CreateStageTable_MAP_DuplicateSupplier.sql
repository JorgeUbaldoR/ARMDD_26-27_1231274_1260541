IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'MAP_DuplicateSupplier')
BEGIN
    CREATE TABLE [dbo].[MAP_DuplicateSupplier]
    (
        [DuplicateNumber] [numeric](10,0) NOT NULL,
        [SurvivorNumber]  [numeric](10,0) NOT NULL,
        CONSTRAINT [PK_MAP_DuplicateSupplier] PRIMARY KEY ([DuplicateNumber])
    )
END