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
    INSERT [dbo].[MAP_Correction] ([TableName], [ColumnName], [WrongValue], [CorrectValue]) VALUES (N'products', N'designation', N'Fusivel duplo', N'Fusível duplo')
    INSERT [dbo].[MAP_Correction] ([TableName], [ColumnName], [WrongValue], [CorrectValue]) VALUES (N'products', N'designation', N'Fusivel master', N'Fusível master')
    INSERT [dbo].[MAP_Correction] ([TableName], [ColumnName], [WrongValue], [CorrectValue]) VALUES (N'products', N'designation', N'Fusivel simples', N'Fusível simples')
    INSERT [dbo].[MAP_Correction] ([TableName], [ColumnName], [WrongValue], [CorrectValue]) VALUES (N'products', N'designation', N'Chip audio 2 canais', N'Chip áudio 2 canais')
    INSERT [dbo].[MAP_Correction] ([TableName], [ColumnName], [WrongValue], [CorrectValue]) VALUES (N'products', N'designation', N'Chip audio 4 canais', N'Chip áudio 4 canais')
    INSERT [dbo].[MAP_Correction] ([TableName], [ColumnName], [WrongValue], [CorrectValue]) VALUES (N'products', N'designation', N'Processador de audio 2 vias', N'Processador de áudio 2 vias')
    INSERT [dbo].[MAP_Correction] ([TableName], [ColumnName], [WrongValue], [CorrectValue]) VALUES (N'products', N'designation', N'Processador de audio 4 ias', N'Processador de áudio 4 vias')
    INSERT [dbo].[MAP_Correction] ([TableName], [ColumnName], [WrongValue], [CorrectValue]) VALUES (N'products', N'designation', N'Caixa p/ guitarra stratoritmo', N'Caixa para guitarra stratoritmo')
    INSERT [dbo].[MAP_Correction] ([TableName], [ColumnName], [WrongValue], [CorrectValue]) VALUES (N'products', N'designation', N'Rádio gravador c/ cd rrcd 2420', N'Rádio gravador com cd rrcd 2420')
    INSERT [dbo].[MAP_Correction] ([TableName], [ColumnName], [WrongValue], [CorrectValue]) VALUES (N'products', N'designation', N'Rádio gravador c/ cd rrcd 3400 mp3', N'Rádio gravador com cd rrcd 3400 mp3')
    INSERT [dbo].[MAP_Correction] ([TableName], [ColumnName], [WrongValue], [CorrectValue]) VALUES (N'suplliers', N'city', N'Bairro Leao XIII', N'Bairro Leão XIII')
    INSERT [dbo].[MAP_Correction] ([TableName], [ColumnName], [WrongValue], [CorrectValue]) VALUES (N'suplliers', N'zip_code', N'6200-398 COVILHA', N'6200-398 COVILHÃ')
END