/*
Phase 5 - Age range analysis
----------------------------
1. Compare sales across age groups 
2. Investigate age-range preferences by medication category

*/

---1---
SELECT age_group,
	COUNT_BIG(*) AS RecordCount,
	SUM(units_sold) AS TotalUnitsSold,
	SUM(CAST(units_sold AS DECIMAL(19, 4)) * CAST(unit_price AS DECIMAL(19, 4))) AS EstimatedRevenue,
	AVG(CAST(unit_price AS DECIMAL(19, 4))) AS AverageUnitPrice
FROM dbo.pharmacy_sales_cleaned
WHERE age_group IS NOT NULL
	AND units_sold > 0
	AND unit_price > 0 
GROUP BY age_group
ORDER BY EstimatedRevenue
DESC;
	--> most of the eatimated revenue was from putchases made by people aged 46-65 with a total of 35369 records and a estimated revenue of 8 390 696 751 ove the 6 years

---2---
SELECT age_group,
	category,
	SUM(units_sold) AS TotalUnitsSold,
	SUM(CAST(units_sold AS DECIMAL(19, 4)) * CAST(unit_price AS DECIMAL(19, 4))) AS EstimatedRevenue
FROM dbo.pharmacy_sales_cleaned
WHERE age_group IS NOT NULL 
	AND units_sold > 0
	AND unit_price > 0
GROUP BY age_group, category
ORDER BY age_group, EstimatedRevenue
DESC;
	--> this determines the prefered medication according to each age group during the 6 years

	