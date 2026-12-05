IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'MAP_Correction')
BEGIN
    CREATE TABLE [dbo].[MAP_Correction]
    (
        [TableName]    [varchar](30)  NOT NULL,
        [ColumnName]   [varchar](30)  NOT NULL,
        [WrongValue]   [varchar](100) NOT NULL,
        [CorrectValue] [varchar](100) NOT NULL,
        CONSTRAINT [PK_MAP_Correction] PRIMARY KEY ([TableName], [ColumnName], [WrongValue])
    )

    -- Jorge: customers, families, categories (IDs 8, 39 e 40)
    INSERT [dbo].[MAP_Correction] ([TableName], [ColumnName], [WrongValue], [CorrectValue]) VALUES (N'customers', N'clity', N'Bairro Alem Rio', N'Bairro Além do Rio')
    INSERT [dbo].[MAP_Correction] ([TableName], [ColumnName], [WrongValue], [CorrectValue]) VALUES (N'families', N'name', N'Monotorização e Verificação', N'Monitorização e Verificação')
    INSERT [dbo].[MAP_Correction] ([TableName], [ColumnName], [WrongValue], [CorrectValue]) VALUES (N'categories', N'Category', N'Leitor de Cd', N'Leitor de CD')
    INSERT [dbo].[MAP_Correction] ([TableName], [ColumnName], [WrongValue], [CorrectValue]) VALUES (N'categories', N'Category', N'Leitor de Mp3', N'Leitor de MP3')

    -- Luis: products e suplliers (IDs 48 e 64)
END
