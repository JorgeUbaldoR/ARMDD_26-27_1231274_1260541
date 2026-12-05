IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'CTL_LoadControl')
BEGIN
    CREATE TABLE [dbo].[CTL_LoadControl]
    (
        [TableName]          [varchar](50) NOT NULL,
        [LastExtractionDate] [datetime]    NULL,
        CONSTRAINT [PK_CTL_LoadControl] PRIMARY KEY ([TableName])
    )

    INSERT [dbo].[CTL_LoadControl] ([TableName], [LastExtractionDate]) VALUES (N'invoices', NULL)
    INSERT [dbo].[CTL_LoadControl] ([TableName], [LastExtractionDate]) VALUES (N'invoices_lines', NULL)
END
