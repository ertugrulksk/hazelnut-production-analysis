USE HazelnutProductionDB;
GO

-- PROJECT: Hazelnut Production Analysis
-- SECTION: Advanced SQL Analysis

WITH ProvinceStats AS (
    SELECT
        Province,
        COUNT(DISTINCT [Year]) AS Active_Years,
        SUM(Production_Tons) AS Total_Production,
        AVG(Production_Tons) AS Average_Production,
        MIN([Year]) AS First_Production_Year,
        MAX([Year]) AS Last_Production_Year
    FROM dbo.[tbl_CleanHazelnut$]
    GROUP BY Province
),
RankedProvinces AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            ORDER BY Total_Production DESC
        ) AS Production_Rank
    FROM ProvinceStats
)
SELECT
    Province,
    Total_Production,
    Average_Production,
    Active_Years,
    First_Production_Year,
    Last_Production_Year,
    Production_Rank,

    CASE
        WHEN Active_Years >= 5
        THEN '5+ Years'
        ELSE 'Under 5 Years'
    END AS Production_Duration

FROM RankedProvinces
ORDER BY Production_Rank;
GO