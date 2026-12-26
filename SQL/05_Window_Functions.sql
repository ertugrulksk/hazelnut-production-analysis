USE HazelnutProductionDB;
GO

-- PROJECT: Hazelnut Production Analysis
-- SECTION: Window Functions

WITH YearlyProvinceProduction AS (
    SELECT
        [Year],
        Province,
        SUM(Production_Tons) AS Total_Production
    FROM dbo.[tbl_CleanHazelnut$]
    GROUP BY [Year], Province
)
SELECT
    [Year],
    Province,
    Total_Production,

    LAG(Total_Production) OVER (
        PARTITION BY Province
        ORDER BY [Year]
    ) AS Previous_Production,

    RANK() OVER (
        PARTITION BY [Year]
        ORDER BY Total_Production DESC
    ) AS Production_Rank,

    DENSE_RANK() OVER (
        PARTITION BY [Year]
        ORDER BY Total_Production DESC
    ) AS Dense_Production_Rank

FROM YearlyProvinceProduction
ORDER BY [Year], Production_Rank;
GO