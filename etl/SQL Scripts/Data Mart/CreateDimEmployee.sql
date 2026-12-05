IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'DimEmployee')
BEGIN
    CREATE TABLE [dbo].[DimEmployee]
    (
        [EmployeeKey]    [int]          IDENTITY(1,1) NOT NULL,
        [EmployeeNumber] [numeric](6,0) NOT NULL,
        [Code]           [varchar](20)  NOT NULL,
        [Name]           [varchar](60)  NOT NULL,
        [EmployeeGroup]  [varchar](20)  NOT NULL,
        [Department]     [varchar](20)  NOT NULL,
        [ManagerKey]     [int]          NULL,
        [ManagerNumber]  [numeric](6,0) NULL,
        [ManagerName]    [varchar](60)  NOT NULL,
        [IsManager]      [varchar](3)   NOT NULL,
        [StartDate]      [datetime]     NOT NULL,
        [EndDate]        [datetime]     NULL,
        [IsCurrent]      [bit]          NOT NULL,
        CONSTRAINT [PK_DimEmployee] PRIMARY KEY ([EmployeeKey]),
        CONSTRAINT [FK_DimEmployee_Manager] FOREIGN KEY ([ManagerKey]) REFERENCES [dbo].[DimEmployee] ([EmployeeKey])
    )

    CREATE NONCLUSTERED INDEX [NonClusteredIndex-EmployeeNumber] ON [dbo].[DimEmployee] ([EmployeeNumber])

    -- Membro -1: funcionário desconhecido
    SET IDENTITY_INSERT [dbo].[DimEmployee] ON
    INSERT [dbo].[DimEmployee] ([EmployeeKey], [EmployeeNumber], [Code], [Name], [EmployeeGroup], [Department], [ManagerKey], [ManagerNumber], [ManagerName], [IsManager], [StartDate], [EndDate], [IsCurrent])
    VALUES (-1, -1, N'Desconhecido', N'Desconhecido', N'Desconhecido', N'Desconhecido', NULL, NULL, N'Sem chefia', N'Não', N'1900-01-01', NULL, 1)
    SET IDENTITY_INSERT [dbo].[DimEmployee] OFF
END