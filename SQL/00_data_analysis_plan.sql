/*
DATA ANALYSIS of data from Global Pharmacy Sales 2020-2025
POSITION: Data Anayst
ASSIGNMENT: Analyse historical pharmacy sales data to understand revenue performances, customer demand, product sales and differences between locations.
DELIVERABLES: Documented SQL and Excel analysis with interactive PowerBI dashboard with findings and recommendations.
				SQL files included: 00_data_analysis_plan.sql
									01_data_quality_checks.sql
									02_data_cleaning_and_transformation.sql
									03_sales_performances.sql
									04_medication_analysis.sql
									05_geographic_analysis.sql
									06_age_range_analysis.sql
									07_stock_analysis.sql
									08_covid_status_analysis.sql
									09_validations.sql
IMPORTANT NOTE: * There is no specified currency for each country. Calculations are done with assumption the overall currence has been calculated.
==========================================================

Phase 1 - Data Quality Inspection and Cleaning
------------------------------------------------ 
	a. Data identification and quality checks

1. Count the records
2. Check the date range 
3. Check the missing values in every column
4. Check for blank text values
5. Check for exact duplicate rows
6. Check unusual quantities and prices
7. Check the allowed values in categorical fields
8. Validate the year, month and day colums with the date

	b. Data Cleaning and Transformation

1. Create a working copy of the table for editing
2. Handle missing values
3. Handle blank text values
4. Handle duplicate records
5. Standardise text values
6. Validate numerical values
7. Validate date information
8. Check and standardise COVID status


Phase 2 - Establish the sales metrics
-------------------------------------
1. Calculate total units and estimated revenue
2. Count records and missing financial data
3. Analyse annual sales performance
4. Analyse monthly revenue trends

Phase 3 - Product and Category analysis
---------------------------------------
1. Rank mendications by estimated revenue
2. Rank medications by quantity
3. Compare performance by categoty
4. Calculate each medication's percentage contribution to revenue
5. Identify medications with large month-to-month changes

Phase 4 - Geographic analysis
-----------------------------
1. Compare countries
2. Compare regions within countries
3. Calculate regional revenue shares

Phase 5 - Age range analysis
----------------------------
1. Compare sales across age groups 
2. Investigate age-range preferences by medication category

Phase 6 - Stock-Level analysis
-------------------------------
1. Summarise stock levels by medication
2. Identify low recorded stock observations
3. Compare recorded stock with units sold

Phase 7 - COVID Status analysis
-------------------------------
1. Comoare sales by COVID status
2. Compare medication categories by COVID Status
3. Compare monthly sales accross COVID-status groups 

Phase 8 - FINAL Validation Before PowerBI
------------------------------------------
1. Check the totlal revenue calculation
2. Check the numbers of distinct medications, categories and locations
3. Check whether your data covers every month in the expected period
4. Add Queries to portfolio

*/