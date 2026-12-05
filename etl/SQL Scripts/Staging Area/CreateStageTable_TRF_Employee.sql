IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'TRF_Employee')
BEGIN
    CREATE TABLE [dbo].[TRF_Employee]
    (
        [EmployeeNumber] [numeric](6,0) NOT NULL,
        [Code]           [varchar](20)  NOT NULL,
        [Name]           [varchar](60)  NOT NULL,
        [EmployeeGroup]  [varchar](20)  NOT NULL,
        [Department]     [varchar](20)  NOT NULL,
        [ManagerNumber]  [numeric](6,0) NULL,
        [ManagerName]    [varchar](60)  NOT NULL,
        [IsManager]      [varchar](3)   NOT NULL,
        CONSTRAINT [PK_TRF_Employee] PRIMARY KEY ([EmployeeNumber])
    )
END
ELSE
    TRUNCATE TABLE [dbo].[TRF_Employee]