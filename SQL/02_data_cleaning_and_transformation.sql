/*Phase 1 - b. Data Cleaning and Transformation
------------------------------------------------

1. Create a working copy of the table for editing
2. Handle missing values
3. Handle blank text values
4. Handle duplicate records
5. Standardise text values
6. Validate numerical values
7. Validate date information
8. Check and standardise COVID status
9. Final Checks
*/

---1---
SELECT * 
INTO dbo.pharmacy_sales_cleaned
FROM dbo.pharmacy_sales;

	--> Table duplicated for modification purposes

SELECT(
	SELECT COUNT(*)
	FROM dbo.pharmacy_sales) AS RawRecords,
	(
	SELECT COUNT(*)
	FROM dbo.pharmacy_sales_cleaned) AS CleanedRcords;

		--> Counted the records for each table to ensure they match to begin with

---2---
	--> No missing values were found during inspection, no action taken.

---3---
	--> No blank text values found during inspection, no action taken.

---4---
WITH DuplicateCheck AS
(
	SELECT *, ROW_NUMBER() OVER (
		PARTITION BY medicine, category, units_sold, unit_price, country, region, age_group, stock_level, date, year, month, day, covid_flag
		ORDER BY (SELECT NULL)
		) AS RowNumber
	FROM dbo.pharmacy_sales_cleaned
)
DELETE FROM DuplicateCheck
WHERE RowNumber > 1;

	-->Duplicates found in the initial check of the data were deleted from the copy.

---5---
SELECT DISTINCT medicine
FROM dbo.pharmacy_sales_cleaned
ORDER BY medicine;

SELECT DISTINCT category
FROM dbo.pharmacy_sales_cleaned
ORDER BY category;

SELECT DISTINCT country
FROM dbo.pharmacy_sales_cleaned
ORDER BY country;

SELECT DISTINCT region
FROM dbo.pharmacy_sales_cleaned
ORDER BY region;
	--> Inspected existing values

UPDATE dbo.pharmacy_sales_cleaned
SET 
	medicine = UPPER(LTRIM(RTRIM(medicine))),
	category  = UPPER(LTRIM(RTRIM(category))),
	country  = UPPER(LTRIM(RTRIM(country))),
	region  = UPPER(LTRIM(RTRIM(region))),
	age_group  = UPPER(LTRIM(RTRIM(age_group))),
	covid_flag  = UPPER(LTRIM(RTRIM(covid_flag)));

	--> standardise the formatting of the entries

---6---
SELECT *
FROM dbo.pharmacy_sales_cleaned
WHERE units_sold < 0
	OR unit_price < 0
	OR stock_level < 0;
	--> no entries returned with invalid values 

SELECT *
FROM dbo.pharmacy_sales_cleaned
WHERE units_sold = 0
	OR unit_price = 0;
	--> no zero values returned

SELECT *
FROM dbo.pharmacy_sales_cleaned
WHERE units_sold > 100000
	OR unit_price > 100000
	OR stock_level > 100000;
	---> no unuaually high values found

---7---
	--> earlier inspection returned that the dates matched with the individual entries
 ALTER TABLE 
 dbo.pharmacy_sales_cleaned
 DROP COLUMN year, month, day;
	--> the redundant columns that depict the year, month and day separately have been removed

---8---
SELECT covid_flag ,COUNT(*) AS RecordCount
FROM dbo.pharmacy_sales_cleaned
GROUP BY covid_flag
ORDER BY RecordCount DESC;
	--> entries for covid flags are binary and only 2 exist for "yes" or "no"


---9---
SELECT 
	COUNT(*) AS TotalRecords,
	COUNT(medicine) AS MedicineRecords,
	COUNT(category) AS CategoryRecords,
	COUNT(units_sold) AS UnitsSoldRecords,
	COUNT(unit_price) AS UnitPriceRecords,
	COUNT(date) AS DateRecords
FROM dbo.pharmacy_sales_cleaned;
	--> All records are equal in number

SELECT medicine, category, units_sold, unit_price, country, region, age_group, stock_level, date, covid_flag, 
		COUNT(*) AS DuplicateCount
FROM dbo.pharmacy_sales_cleaned
GROUP BY medicine, category, units_sold, unit_price, country, region, age_group, stock_level, date, covid_flag
HAVING COUNT(*) > 1;
	--> Results indicate there are no remaining duplicates

SELECT 
	'Raw' AS Dataset,
	COUNT(*) AS TotalRecords
FROM dbo.pharmacy_sales

UNION ALL 

SELECT 
	'Cleaned',
	COUNT(*)
FROM dbo.pharmacy_sales_cleaned;
	--> changes were made to the cleaned data reflecting a change in the record count

