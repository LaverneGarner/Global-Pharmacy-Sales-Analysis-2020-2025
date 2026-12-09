/*
Phase 8 - FINAL Validation Before PowerBI
------------------------------------------
1. Check the totlal revenue calculation
2. Check the numbers of distinct medications, categories and locations
3. Check whether your data covers every month in the expected period
4. Add Queries to portfolio
*/

---1---
SELECT SUM(CAST(units_sold AS DECIMAL(19, 4)) * CAST(unit_price AS DECIMAL(19, 4 ))) AS EstimatedRevenue,
	COUNT_BIG(*) AS IncludedRecords
FROM dbo.pharmacy_sales_cleaned
WHERE units_sold > 0 
	AND unit_price > 0
	AND units_sold IS NOT NULL
	AND unit_price IS NOT NULL;
	---> the total revenue for all sales for all 6 years is 4 127 654 676.28 wuth records of 175360

---2---
SELECT COUNT(DISTINCT medicine) AS UniqueMedications,
	COUNT(DISTINCT category) AS Uniquecategories,
	COUNT(DISTINCT country) AS UniqueCountries,
	COUNT(DISTINCT region) AS UniqueRegions,
	COUNT(DISTINCT age_group) AS UniqueAgeGroup
FROM dbo.pharmacy_sales_cleaned;
	--> used to validate dashboard

---3---
SELECT YEAR([date]) AS SalesYear,
	MONTH([date]) AS SalesMonth,
	COUNT_BIG(*) AS RecordCount
FROM dbo.pharmacy_sales_cleaned
WHERE [date] IS NOT NULL
GROUP BY YEAR([date]), MONTH([date])
ORDER BY SalesYear, SalesMonth;
	--> compared with dataset's documentes reporting period 
---4---
	