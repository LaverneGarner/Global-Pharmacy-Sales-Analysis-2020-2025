/*
Phase 6 - Stock-Level analysis
-------------------------------
1. Summarise stock levels by medication
2. Identify low recorded stock observations
3. Compare recorded stock with units sold
*/

---1---
SELECT medicine,
	AVG(CAST(stock_level AS DECIMAL(19, 2))) AS AverageRecordedStock,
	MIN(stock_level) AS MinimimunRecordedStock,
	MAX(stock_level) AS MaximumRecordedStock,
	SUM(units_sold) AS TotalUnitsSold
FROM pharmacy_sales_cleaned
WHERE medicine IS NOT NULL 
GROUP BY medicine
ORDER BY AverageRecordedStock;
	--> the medications that have the 3 lowest average recorded stock levels are paracetamol, metformin and ibuprofen

---2---
SELECT * 
FROM dbo.pharmacy_sales_cleaned
WHERE stock_level >0
ORDER BY stock_level;
	--> as this remains specific to each record, the stock could have changed at any time after the record was processed.
	--> the record with the lowest stock level throughtout the whole 6 years was 1.

---3---
SELECT medicine,
	SUM(units_sold) AS TotalunitsSold,
	AVG(CAST(stock_level AS DECIMAL(19, 2))) AS AverageRecordedStock
FROM dbo.pharmacy_sales_cleaned
WHERE medicine IS NOT NULL
	AND units_sold > 0
	AND stock_level IS NOT NULL
GROUP BY medicine
ORDER BY TotalUnitsSold
DESC;
	--> the medication that combines high recorded sales volume with comparatively low agerage stock levels 