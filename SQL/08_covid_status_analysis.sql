/*
Phase 7 - COVID Status analysis
-------------------------------
1. Comoare sales by COVID status
2. Compare medication categories by COVID Status
3. Compare monthly sales accross COVID-status groups
*/

---1---
SELECT covid_flag,
	COUNT_BIG(*) AS RecordCount,
	SUM(units_sold) AS TotalUnitsSold,
	SUM(CAST(units_sold AS DECIMAL(19, 4)) * CAST(unit_price AS DECIMAL(19, 4 ))) AS EstimatedRevenue
FROM dbo.pharmacy_sales_cleaned
WHERE covid_flag IS NOT NULL
	AND units_sold > 0
	ANd unit_price > 0 
GROUP BY covid_flag
ORDER BY covid_flag;
	--> the record count almost doubled for records where the covid groups didn't have covid

---2---
SELECT covid_flag,
	category,
	SUM(units_sold) AS TotalUnitsSold,
	SUM(CAST(units_sold AS DECIMAL(19, 4 )) * CAST(unit_price AS DECIMAL(19, 4))) AS EstimatedRevenue
FROM dbo.pharmacy_sales_cleaned
WHERE covid_flag IS NOT NULL
	AND category IS NOT NULL
	AND units_sold > 0
	AND unit_price > 0 
GROUP BY covid_flag, category
ORDER BY category, covid_flag;
	--> the medication categories that show the largest difference between covid status groups reflect that those with covoid had less units sold tho them

---3---
SELECT YEAR([date]) AS SalesYear,
	MONTH([date]) AS SalesMonth,
	covid_flag,
	SUM(units_sold) AS TotalUnitsSold,
	SUM(CAST(units_sold AS DECIMAL(19, 4 )) * CAST(unit_price AS DECIMAL(19, 4 ))) AS EstimatedRevenue
FROM dbo.pharmacy_sales_cleaned
WHERE [date] IS NOT NULL
	AND covid_flag IS NOT NULL
	AND units_sold > 0
	AND unit_price > 0 
GROUP BY YEAR([date]),
		MONTH([date]),
		covid_flag
ORDER BY SalesYear, SalesMonth, covid_flag;
	--> Sales patterns varied accross the covid status groups over the years 