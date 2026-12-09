/*
Phase 2 - Establish the sales metrics
-------------------------------------
1. Calculate total units and estimated revenue
2. Count records and missing financial data
3. Analyse annual sales performance
4. Analyse monthly revenue trends
*/

---1---
SELECT 
	SUM(units_sold) AS TotalUnitsSold,
	SUM(
		CAST(units_sold AS DECIMAL(19, 4))
		* CAST(unit_price AS DECIMAL(19, 4))
	) AS EstimatedRevenue,
	AVG(CAST(unit_price AS DECIMAL(19, 4)))
		AS AverageUnitPrice
FROM dbo.pharmacy_sales_cleaned
WHERE units_sold > 0
	AND unit_price > 0;
	--> converted the data type and returned the total units sold of 78 534 584, 
	--> The total estimated revenue of 4127654676.28 
	--> And an average price per unit of 52.551273

---2---
SELECT 
	COUNT_BIG(*) AS TotalRecords,
	SUM(CASE
		WHEN units_sold IS NULL OR
			unit_price IS NULL
		THEN 1
		ELSE 0
		END) AS RecordsMissingSalesInputs,
	SUM(CASE 
		WHEN units_sold > 0 AND unit_price > 0
		THEN 1
		ELSE 0
		END) AS ValidPositiveSalesREcords
FROM dbo.pharmacy_sales_cleaned;
	--> total records match the valid positive sales records and have no missing inputs

---3---
SELECT 
	YEAR([date]) AS SalesYear,
	SUM (units_sold) AS TotalUnitsSold,
	SUM(
		CAST(units_sold AS DECIMAL(19, 4)) * CAST(unit_price AS DECIMAL(19, 4 ))
		) AS EstimatedRevenue
FROM dbo.pharmacy_sales_cleaned
WHERE [date] IS NOT NULL
	AND units_sold > 0
	AND unit_price > 0
GROUP BY YEAR([date])
ORDER BY SalesYear;
	--> The comparason between the total units sold and estimated revenue from the year 2020 to 2025

---4---
SELECT 
	YEAR([date]) AS SalesYear,
	MONTH([date]) AS SalesMonth,
	SUM(units_sold) AS TotalUnitsSold,
	SUM(
		CAST(units_sold AS DECIMAL(19, 4)) * CAST(unit_price AS DECIMAL(19, 4 ))
		) AS EstimatedRevenue
FROM dbo.pharmacy_sales_cleaned
WHERE [date] IS NOT NULL
		AND units_sold > 0
		AND unit_price > 0
GROUP BY YEAR ([date]), MONTH([date])
ORDER BY SalesYear, SalesMonth;
	--> monthly revenue trends for the 6 years indicate the chamge in units purchased and revenue made each month