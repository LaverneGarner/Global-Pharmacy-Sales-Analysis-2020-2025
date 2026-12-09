# **Global Pharmacy Sales Analysis**





## Project Overview



This project involves an end-to-end analysis of global pharmacy sales data to identify sales trends, medication performance, geographical differences, and patterns across different age groups.



This project simulates a business scenario in which a Data Analyst is tasked with evaluating pharmacy sales performance and presenting findings that could support business decision making.



The analysis uses SWL Server, Microsoft Excel, and Power BI to demonstrate data validation, data cleaning, exploratory analysis, reporting, and data visualisation.





## Business Objectives



The main objectives of this project are:



* Evaluate overall pharmacy sales performance.
* Identify high-performing medications and product categories.
* Analyse sales distribution across countries and regions.
* Explore sales patterns across different age groups.
* Examine recorded stock levels alongside medication sales.
* Compare sales patterns across recorded COVID Status groups.
* Present findings through and interactive Power BI dashboard.





## Tools and Technologies



|**Tool**|**Purpose**|
|-|-|
|SQL Server|Data exploration, validation, cleaning, and analysis.|
|Microsoft Excel|Data validation, supplementary analysis, and reporting.|
|Power BI|Data modelling, DAX measures, and interactive dashboards.|
|GitHub|Project version control and portfolio presentations.|





## Project Structure



* SQL/ - SQL scrips used for data quality checks, cleaning, analysis, and validations.
* Excel/ - Excel workbook containing supplementary validation and analysis.
* PowerBI/ - Power BI dashboard and supporting screenshots.
* Documentation/ - Data dictionary.
* README.md - Project overview and documentation.



## Data Source and Description



Dataset: Global Pharmacy Sales



Source: https://www.kaggle.com/datasets/annemark/global-pharmacy-sales-dataset-20202025



Date Coverage: 2020 - 2025



The dataset contains information relating to:



* Medication Names and Categories
* Units Sold and Unit Price
* Age Ranges
* Countries and Regions
* Recorded Stock Levels
* Expiry Dates
* Dates and Associated Date Components
* COVID Flags



The original dataset was examined to understand its structure, identify data quality issues, and establish the requirements for cleaning and analysis.



## Data Preparation and Cleaning



SQL Server was used to inspect and prepare the dataset before analysis.



The data preparation process included:

* Examining the total number of records and available columns.
* Identifying missing and blank values.
* Investigating duplicate records.
* Checking for invalid or unusual sales quantities and prices,
* Validating date information.
* Checking consistency between date, year, month, and day fields.
* Reviewing distinct values in categorical columns.
* Preparing a cleaned dataset for analysis.
* Performing validation checks after cleaning.



## Analysis Performed



The analysis was divided into several areas:



1. #### Overall Sales Performance

   * Total units sold
   * Estimated revenue
   * Average unit price
   * Annual and monthly sales trends
2. #### Medication and Category Performance

   * Medication revenue rankings
   * Medication unit sales rankings
   * Category performance
   * Revenue contribution analysis
   * Monthly medication performance
3. #### Geographical Analysis

   * Sales performance by country
   * Sales performance by region
   * Country contribution to regional revenue
4. #### Age-Group analysis

   * Sales distribution across age groups
   * Medication category performance across age groups
5. #### Stock Analysis

   * Recorded stock levels by medication
   * Comparison of recorded stock levels and units sold
6. #### COVID Flags Analysis

   * Sales comparisons across recorded COVID status groups
   * Category performance by COVID status
   * Monthly sales comparisons



## Power BI Dashboard



\##  Power BI Dashboard



\### Executive Overview

!\[Executive Overview] (Power%20BI/Executive%20Overview.png)



\### Medication Performance

!\[Medication Performance] (Power%20BI/ Medication%20Performance.png)



\### Geographical \& Demographical Analysis

!\[Geographical \& Demographical Analysis] (Power%20BI/ Geographical%20\&%20Demographical%20Analysis.png)



\### Stock \& COVID Analysis

!\[Stock \& COVID Analysis] (Power%20BI/ Stock%20\&%20COVID%20Analysis.png)



The Power BI report presents the analysis through interactive visualisations.



The report includes:

* Executive Overview
* Medication Performance
* Geographical and Demographic Analysis
* Stock and COVID Analysis



Dashboard screenshots are available in the PowerBI/ folder.



## Limitations



The analysis is subject to the limitations of the available dataset.



These include the absence of medication acquisition costs, unique customer identifiers, detailed inventory movement, supplier information, and specific currency as all results assume the same value of currency.



Revenue is estimated using units sold, multiplied by unit price. profitability and inventory turnover can not be reliably established using the available fields alone.



COVID status/ flags comparisons are descriptive and do not establish causations.





## Project Documentation



Supporting documentation is available in the Documentation/ folder:



* Data Dictionary



## Disclaimer



This is an independent portfolio project created for learning and demonstration purposes. The analysis is based in the available dataset and should not be interpreted as actual business performance or operational decisions. 

























