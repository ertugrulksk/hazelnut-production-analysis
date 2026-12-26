USE HazelnutProductionDB;
GO

-- PROJECT: Hazelnut Production Analysis
-- SECTION: Yearly Production Analysis

SELECT
    [Year],
    SUM(Production_Tons) AS Total_Production,
    AVG(Production_Tons) AS Average_Production,
    LAG(SUM(Production_Tons)) OVER (
        ORDER BY [Year]
    ) AS Previous_Year_Production,
    SUM(Production_Tons) -
    LAG(SUM(Production_Tons)) OVER (
        ORDER BY [Year]
    ) AS Production_Difference
FROM dbo.[tbl_CleanHazelnut$]
GROUP BY [Year]
ORDER BY [Year];
GO