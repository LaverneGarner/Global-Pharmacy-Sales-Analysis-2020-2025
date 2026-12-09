/*Phase 1 - a. Data identification and quality checks
------------------------------------------------
1. Count the records
2. Check the date range 
3. Check the missing values in every column
4. Check for blank text values
5. Check for exact duplicate rows
6. Check unusual quantities and prices
7. Check the allowed values in categorical fields
8. Validate the year, month and day colums with the date
	Note: Date column exists separately from the year, month, day colums, might be redundant, check if they match
*/

---1.---
SELECT COUNT_BIG(*) AS TotalRecords
FROM dbo.pharmacy_sales;

	--> Total Records = 177990

---2.---
SELECT 
	MIN([date]) as EarliestDate,
	MAX([date]) as LatestDate,
	COUNT([date]) as RecordsWithDates,
	SUM(CASE WHEN [date] IS NULL THEN 1 ELSE 0 END) AS MissingDates
FROM dbo.pharmacy_sales;

	--> Ealiest date: 01-01-2020, LatestDate: 31-12-2025, Records With Dates: 177990, Missing Dates: 0

---3.---
SELECT 
	SUM(CASE WHEN medicine IS NULL THEN 1 ELSE 0 END) AS MissingMedication,
	SUM(CASE WHEN category IS NULL THEN 1 ELSE 0 END) AS MissingCategory,
	SUM(CASE WHEN units_sold IS NULL THEN 1 ELSE 0 END) AS MissingUnitsSold,
	SUM(CASE WHEN unit_price IS NULL THEN 1 ELSE 0 END) AS MissingUnitPrice,
	SUM(CASE WHEN country IS NULL THEN 1 ELSE 0 END) AS MissingCountry,
	SUM(CASE WHEN region IS NULL THEN 1 ELSE 0 END) AS MissingRegion,
	SUM(CASE WHEN age_group IS NULL THEN 1 ELSE 0 END) AS MissingAgeGroup,
	SUM(CASE WHEN stock_level IS NULL THEN 1 ELSE 0 END) AS MissingStockLevel,
	SUM(CASE WHEN [date] IS NULL THEN 1 ELSE 0 END) AS MissingDate,
	SUM(CASE WHEN [year] IS NULL THEN 1 ELSE 0 END) AS MissingYear,
	SUM(CASE WHEN [month] IS NULL THEN 1 ELSE 0 END) AS MissingMonth,
	SUM(CASE WHEN [day] IS NULL THEN 1 ELSE 0 END) AS MissingDay,
	SUM(CASE WHEN covid_flag IS NULL THEN 1 ELSE 0 END) AS MissingCovidFlag
FROM dbo.pharmacy_sales;

	--> No Missing Values from any of the Columns

---4.---
SELECT *
FROM dbo.pharmacy_sales
WHERE 
	NULLIF (LTRIM(RTRIM(medicine)), '') IS NULL
		OR NULLIF (LTRIM(RTRIM(medicine)), '') IS NULL
		OR NULLIF (LTRIM(RTRIM(category)), '') IS NULL
		OR NULLIF (LTRIM(RTRIM(country)), '') IS NULL
		OR NULLIF (LTRIM(RTRIM(region)), '') IS NULL
		OR NULLIF (LTRIM(RTRIM(age_group)), '') IS NULL;
	
	--> No entries with blank text values

---5.---
SELECT medicine, category, units_sold, unit_price, country, region, age_group, stock_level, [date], [year], [month], [day], covid_flag,
	COUNT(*) AS DuplicateCount 
FROM dbo.pharmacy_sales
GROUP BY medicine, category, units_sold, unit_price, country, region, age_group, stock_level, [date], [year], [month], [day], covid_flag
HAVING COUNT(*) > 1
ORDER BY [date] 
DESC;

	--> Entries for 2630 records have at least 1 duplicate 

---6.---
SELECT *
FROM dbo.pharmacy_sales
WHERE 
	units_sold <= 0
	OR unit_price <= 0
	OR stock_level < 0;

	--> There are no unusual quantites or prices

---7.---
SELECT category, COUNT_BIG(*) AS RecordCount, SUM(COUNT_BIG(*)) OVER() AS TotalEntries
FROM dbo.pharmacy_sales
GROUP BY category
ORDER BY RecordCount
DESC;

SELECT country, COUNT_BIG(*) AS RecordCount, SUM(COUNT_BIG(*)) OVER() AS TotalEntries
FROM dbo.pharmacy_sales
GROUP BY country
ORDER BY RecordCount
DESC;

SELECT medicine, COUNT_BIG(*) AS RecordCount, SUM(COUNT_BIG(*)) OVER() AS TotalEntries
FROM dbo.pharmacy_sales
GROUP BY medicine
ORDER BY RecordCount
DESC;

SELECT region, COUNT_BIG(*) AS RecordCount, SUM(COUNT_BIG(*)) OVER() AS TotalEntries
FROM dbo.pharmacy_sales
GROUP BY region
ORDER BY RecordCount
DESC;

SELECT age_group, COUNT_BIG(*) AS RecordCount, SUM(COUNT_BIG(*)) OVER() AS TotalEntries
FROM dbo.pharmacy_sales
GROUP BY age_group
ORDER BY RecordCount
DESC;

SELECT covid_flag, COUNT_BIG(*) AS RecordCount, SUM(COUNT_BIG(*)) OVER() AS TotalEntries
FROM dbo.pharmacy_sales
GROUP BY covid_flag
ORDER BY RecordCount
DESC;

	--> All records added together match the total entries made and no disallowed values were found

---8.---
SELECT *
FROM dbo.pharmacy_sales
WHERE [date] IS NOT NULL
	AND (
		[year] IS NULL
		OR [month] IS NULL
		OR [day] IS NULL
		OR [year] <> YEAR([date])
		OR [month] <> MONTH([date])
		OR [day] <> DAY([date])
		);
	--> Dates match with the year, month and day entries 