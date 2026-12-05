IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'MAP_DuplicateCustomer')
BEGIN
    CREATE TABLE [dbo].[MAP_DuplicateCustomer]
    (
        [DuplicateNumber] [numeric](10,0) NOT NULL,
        [SurvivorNumber]  [numeric](10,0) NOT NULL,
        CONSTRAINT [PK_MAP_DuplicateCustomer] PRIMARY KEY ([DuplicateNumber])
    )
END
