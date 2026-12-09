/*
Phase 4 - Geographic analysis
-----------------------------
1. Compare countries
2. Compare regions within countries
3. Calculate regional revenue shares
*/

---1---
SELECT country, 
	SUM(units_sold) AS TotalUnitsSold,
	SUM(CAST(units_sold AS DECIMAL(19, 4)) * CAST(unit_price AS DECIMAL (19, 4))) AS EstimatedRevenue,
	AVG(CAST(unit_price AS DECIMAL(19, 4))) AS AverageUnitPrice
FROM dbo.pharmacy_sales_cleaned
WHERE units_sold > 0
	AND unit_price > 0
GROUP BY country
ORDER BY EstimatedRevenue
DESC;

	--> the country to have contributed the most revenue was Brazil.

---2---
SELECT country,
	region,
	SUM(units_sold) AS TotalUnitsSold,
	SUM(CAST(units_sold AS DECIMAL(19, 4)) * CAST(unit_price AS DECIMAL(19, 4))) AS EstimatedRevenue
FROM dbo.pharmacy_sales_cleaned
WHERE units_sold > 0 
	AND unit_price > 0
GROUP BY country, region
ORDER BY country, EstimatedRevenue
DESC;
	--> This determined the reigion and country that contributed to the most sales

---3---
WITH RegionalRevenue AS (
	SELECT country,
		region,
		SUM(CAST(units_sold AS DECIMAL(19, 4)) * CAST(unit_price AS DECIMAL(19, 4))) AS Revenue
	FROM dbo.pharmacy_sales_cleaned
	WHERE units_sold > 0
		AND unit_price > 0
	GROUP BY country, region
)

SELECT country, 
	region,
	Revenue,
	CAST(100.0 * Revenue / NULLIF(SUM(Revenue) OVER (PARTITION BY region), 0) As DECIMAl(10, 2 )) AS PercentageOfCountryRevenue
FROM RegionalRevenue
ORDER BY region, Revenue
DESC;
	-->this diplays the percerntace of estimated revenue of each couuntry in their respective regions.