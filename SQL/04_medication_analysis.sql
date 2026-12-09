/*Phase 3 - Product and Category analysis
---------------------------------------
1. Rank mendications by estimated revenue
2. Rank medications by quantity
3. Compare performance by categoty
4. Calculate each medication's percentage contribution to revenue
5. Identify medications with large month-to-month changes
*/

---1---
SELECT medicine,
	SUM(units_sold) AS TotalUnitsSold,
	SUM(
		CAST(units_sold AS DECIMAL(19, 4)) * CAST(unit_price AS DECIMAL(19, 4))
		) AS EstimatedRevenue
FROM dbo.pharmacy_sales_cleaned
WHERE units_sold > 0
	AND unit_price > 0
GROUP BY medicine
ORDER BY EstimatedRevenue DESC;
	--> the estimated revenue from each medication over the whole period, the top 3 being pain killers, antibiotics and cough medicine

---2---
SELECT medicine, 
	SUM(units_sold) AS TotalUnitsSold
FROM dbo.pharmacy_sales_cleaned
WHERE units_sold > 0
GROUP BY medicine
ORDER BY TotalUnitsSold DESC;
	--> the total units sold reflect that the item most sold over the 6 years was Azithromycin

---3---
SELECT  category, 
	COUNT_BIG(*) AS RecordCount,
	COUNT(DISTINCT medicine) AS UniqueMedications,
	SUM(units_sold) AS TotalUnitsSold,
	SUM(
		CAST(units_sold AS DECIMAL(19, 4)) * CAST(unit_price AS DECIMAL(19, 4))
		) AS EstimatedRevenue,
	AVG(CAST(unit_price AS DECIMAL(19, 4))) AS AverageUnitPrice
FROM dbo.pharmacy_sales_cleaned
WHERE units_sold > 0
	AND unit_price > 0
GROUP BY category
ORDER BY EstimatedRevenue DESC;
	--> based on the data there were at least 2 disrrinct medications per category with antipyretics having the most revenue generated over the 6 year period.

---4---
WITH MedicationRevenue AS (
	SELECT medicine, SUM(CAST(units_sold AS DECIMAL(19, 4)) * CAST(unit_price AS DECIMAL(19, 4))) AS Revenue
	FROM dbo.pharmacy_sales_cleaned
	WHERE units_sold > 0
		AND unit_price > 0
	GROUP BY medicine
	)
SELECT medicine, Revenue, CAST(100.0 * Revenue/ NULLIF(SUM(Revenue) OVER (), 0) AS DECIMAL(10, 2)) AS RevenuePercentage
FROM MedicationRevenue
ORDER BY Revenue 
DESC;
	--> using a CTE to create a temporary table displaying the revenue made from the sales of each medication
	--> the percentage of total sales that add to the revenue per medication is displayed the most aany medication contributed was 10.11% which was paracentamol

---5---
WITH MonthlyMedicationSales AS (
	SELECT 
		medicine, 
		DATEFROMPARTS(YEAR([date]), MONTH([date]), 1) AS SalesMonth,
		SUM(CAST(units_sold as DECIMAL(19, 4)) * CAST(unit_price AS DECIMAL(19, 4))) AS Revenue
	FROM dbo.pharmacy_sales_cleaned
	WHERE [date] IS NOT NULL
		AND units_sold > 0
		AND unit_price > 0
	GROUP BY 
		medicine, 
		DATEFROMPARTS(YEAR([date]), MONTH([date]), 1)), 
		PreviousMonth AS (
			SELECT 
				medicine,
				SalesMonth,
				Revenue,
				LAG(Revenue) OVER (
					PARTITION BY medicine
					ORDER BY SalesMonth) AS PreviousMonthRevenue
			FROM MonthlyMedicationSales
		)
SELECT medicine, 
		SalesMonth, 
		Revenue - PreviousMonthRevenue AS RevenueChange,
		CAST(100.0 * (Revenue - PreviousMonthRevenue) / NULLIF(PreviousMonthRevenue, 0) AS DECIMAL(10, 2)) AS RevenueChangePercentage
	FROM PreviousMonth
	ORDER BY medicine, SalesMonth
	--> medication with large Month-to_month changes identified theough a CTE with a subqueiry within. 
	--> main queiry then returns the the monthly changes by medication




			