USE HazelnutProductionDB;
GO

-- PROJECT: Hazelnut Production Analysis
-- SECTION: Data Validation

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT Province) AS Total_Provinces,
    COUNT(DISTINCT [Year]) AS Total_Years,
    SUM(Production_Tons) AS Total_Production,
    MIN(Production_Tons) AS Minimum_Production,
    MAX(Production_Tons) AS Maximum_Production
FROM dbo.[tbl_CleanHazelnut$];
GO

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT CONCAT(Province, '-', [Year]))
        AS Unique_Province_Years,
    SUM(CASE
        WHEN Province IS NULL
          OR [Year] IS NULL
          OR Production_Tons IS NULL
        THEN 1 ELSE 0
    END) AS Null_Records,
    SUM(CASE
        WHEN Production_Tons <= 0
        THEN 1 ELSE 0
    END) AS Invalid_Production
FROM dbo.[tbl_CleanHazelnut$];
GO