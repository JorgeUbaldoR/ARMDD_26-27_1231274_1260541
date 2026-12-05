IF NOT EXISTS (SELECT name FROM sys.tables WHERE name = 'DimDate')
BEGIN
    CREATE TABLE [dbo].[DimDate]
    (
        [DateKey]          [int]         NOT NULL,
        [Date]             [date]        NOT NULL,
        [Year]             [smallint]    NOT NULL,
        [Semester]         [tinyint]     NOT NULL,
        [FourMonthPeriod]  [tinyint]     NOT NULL,
        [Quarter]          [tinyint]     NOT NULL,
        [Month]            [tinyint]     NOT NULL,
        [MonthName]        [varchar](10) NOT NULL,
        [WeekOfYear]       [tinyint]     NOT NULL,
        [DayOfMonth]       [tinyint]     NOT NULL,
        [DayOfWeek]        [tinyint]     NOT NULL,
        [DayOfWeekName]    [varchar](15) NOT NULL,
        [IsWeekend]        [varchar](3)  NOT NULL,
        [IsLastDayOfMonth] [varchar](3)  NOT NULL,
        [Season]           [varchar](10) NOT NULL,
        CONSTRAINT [PK_DimDate] PRIMARY KEY ([DateKey])
    )

    -- Membro -1: sem data (ex.: fatura por pagar)
    INSERT [dbo].[DimDate] ([DateKey], [Date], [Year], [Semester], [FourMonthPeriod], [Quarter], [Month], [MonthName], [WeekOfYear], [DayOfMonth], [DayOfWeek], [DayOfWeekName], [IsWeekend], [IsLastDayOfMonth], [Season])
    VALUES (-1, N'9999-12-31', 0, 0, 0, 0, 0, N'N/D', 0, 0, 0, N'N/D', N'N/D', N'N/D', N'N/D')
END
