IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'MAP_ZoneCountry')
BEGIN
    CREATE TABLE [dbo].[MAP_ZoneCountry]
    (
        [ZoneCode] [numeric](5,0) NOT NULL,
        [Country]  [varchar](50)  NOT NULL,
        CONSTRAINT [PK_MAP_ZoneCountry] PRIMARY KEY ([ZoneCode])
    )

    INSERT [dbo].[MAP_ZoneCountry] ([ZoneCode], [Country]) VALUES (1, N'Portugal')
    INSERT [dbo].[MAP_ZoneCountry] ([ZoneCode], [Country]) VALUES (2, N'Portugal')
    INSERT [dbo].[MAP_ZoneCountry] ([ZoneCode], [Country]) VALUES (3, N'Portugal')
    INSERT [dbo].[MAP_ZoneCountry] ([ZoneCode], [Country]) VALUES (4, N'Portugal')
    INSERT [dbo].[MAP_ZoneCountry] ([ZoneCode], [Country]) VALUES (5, N'Espanha')
END
