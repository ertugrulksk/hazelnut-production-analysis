USE HazelnutProductionDB;
GO

-- PROJECT: Hazelnut Production Analysis
-- SECTION: Province Analysis

SELECT
    Province,
    SUM(Production_Tons) AS Total_Production,
    AVG(Production_Tons) AS Average_Production,
    MAX(Production_Tons) AS Maximum_Production,
    MIN(Production_Tons) AS Minimum_Production,

    CAST(
        SUM(Production_Tons) * 100.0 /
        SUM(SUM(Production_Tons)) OVER ()
        AS DECIMAL(10,2)
    ) AS Production_Share_Percentage

FROM dbo.[tbl_CleanHazelnut$]
GROUP BY Province
ORDER BY Total_Production DESC;
GO