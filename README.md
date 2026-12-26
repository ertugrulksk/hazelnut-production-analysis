# Turkish Hazelnut Production Analysis (2014–2023)

## Project Overview

This project explores hazelnut production across 15 provinces in Türkiye between 2014 and 2023.

The objective is to clean, analyze, and visualize agricultural production data using Microsoft Excel and SQL Server, identifying production trends and differences between provinces.

## Dataset

- **Source:** TÜİK data reproduced in the General Directorate of Agricultural Research and Policy (TRGM/TEPGE), *Hard-Shelled Fruits Product Report 2024*, Appendix Table 1.
- **Period:** 2014–2023
- **Coverage:** 15 provinces
- **Total Records:** 150
- **Main Metric:** Hazelnut production (tons)

## Tools & Technologies

- Microsoft Excel
- Power Query
- PivotTables & PivotCharts
- Microsoft SQL Server
- SQL (CTEs, Window Functions, Aggregate Functions)

## Project Workflow

### 1. Data Preparation – Excel

- Imported and cleaned the original dataset using Power Query.
- Structured the data into an organized analytical table.
- Created PivotTables and PivotCharts.
- Developed an interactive dashboard with province filtering.

### 2. SQL Analysis

The SQL analysis includes:

- Data validation and quality checks.
- Yearly production analysis.
- Province-level production statistics.
- Production leader rankings.
- Window functions using LAG(), RANK(), and DENSE_RANK().
- Advanced analysis using multiple CTEs.

### 3. Data Quality Validation

The dataset was checked for:

- Duplicate province-year combinations.
- NULL values.
- Invalid production values.
- Record consistency.

**Validation Results:**
- 150 total records.
- 150 unique province-year combinations.
- 0 NULL records.
- 0 invalid production values.

## Key Findings

- Total recorded production across the dataset: **6,191,915 tons**.
- The dataset covers 15 provinces over 10 years.
- Annual production totals and province-level differences were examined.
- Production rankings were calculated to identify leading provinces.
## Visualizations

### Main Dashboard (2018-2023)
![Hazelnut Production Dashboard](Images/dashboard.png)

### Annual Production (2014–2023)
![Annual Hazelnut Production](Images/annual_production_2014_2023.png)

### Province Production Analysis
![Province Production Analysis](Images/province_production_analysis.png)

### Yearly and Province Production Analysis
![Yearly and Province Production Analysis](Images/yearly_and_province_production_analysis.png)
## Repository Structure

## Repository Structure

```text
hazelnut-production-analysis/
│
├── Excel/
│   ├── Hazelnut_Production_Analysis.xlsx
│   └── Hazelnut_Production_Analysis.pdf
│
├── SQL/
│   ├── 01_Data_Validation.sql
│   ├── 02_Yearly_Production.sql
│   ├── 03_Province_Analysis.sql
│   ├── 04_Production_Leaders.sql
│   ├── 05_Window_Functions.sql
│   └── 06_Advanced_Analysis.sql
│
├── Images/
│   ├── dashboard.png
│   ├── annual_production_2014_2023.png
│   ├── province_production_analysis.png
│   └── yearly_and_province_production_analysis.png
│
└── README.md
```

## Project Purpose

This project was developed as a practical portfolio project to strengthen data analysis skills, particularly in Excel, SQL, data cleaning, and analytical problem-solving.

---

**Author:** Ertuğrul Kesik

**GitHub:** [ertugrulksk](https://github.com/ertugrulksk)
