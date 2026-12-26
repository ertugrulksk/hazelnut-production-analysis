USE HazelnutProductionDB;
GO

-- PROJECT: Hazelnut Production Analysis
-- SECTION: Production Leaders

WITH ProvinceProduction AS (
    SELECT
        Province,
        SUM(Production_Tons) AS Total_Production
    FROM dbo.[tbl_CleanHazelnut$]
    GROUP BY Province
)
SELECT
    Province,
    Total_Production,
    RANK() OVER (
        ORDER BY Total_Production DESC
    ) AS Production_Rank
FROM ProvinceProduction
ORDER BY Production_Rank;
GO