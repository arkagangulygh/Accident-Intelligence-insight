Explore accident patterns across different time periods and days.

Examine the relationship between weather and road conditions and accident severity.

Analyse accident patterns based on vehicle type and driving experience.

Present key information through an interactive Power BI dashboard.

Tools & Technologies

Tool

Purpose

Python

Data cleaning and preparation

Pandas

Data manipulation and analysis

Jupyter Notebook

Exploratory data analysis

SQLite

Database storage and querying

SQL

Data exploration and analytical queries

Power BI

Interactive dashboard development

DAX

Dashboard measures and KPIs

Project Workflow

1. Data Cleaning & Preparation

Python and Pandas were used to prepare the dataset for analysis.

The preparation process included:

Handling missing values.

Removing duplicate records.

Standardising categorical values where required.

Preparing the dataset for SQL analysis and Power BI visualisation.

2. SQL Analysis

SQLite was used to perform analytical queries on the accident dataset.

The SQL analysis covers:

Overall accident distribution.

Accident patterns by time period and day classification.

Accident causes and collision types.

Accident severity across weather and road conditions.

Severity patterns across driving experience.

Ranking the most frequently occurring categories.

The queries use SQL techniques such as aggregations, Common Table Expressions (CTEs), and window functions.

3. Power BI Dashboard

An interactive, single-page Power BI dashboard was developed to present the analysis.

Dashboard Preview



The dashboard includes:

KPI Cards: Total accidents, slight injuries, serious injuries, and fatal accidents.

Accidents by Time Period: Distribution of accidents across different time periods.

Severity Distribution: Breakdown of accidents by severity.

Top Accident Causes: Most frequently reported accident causes.

Accidents by Driving Experience: Distribution across driving experience categories.

Interactive Slicers: Filters for accident severity, weather conditions, time period, and day classification.

The dashboard also includes a clear-all-filters option to reset the selected filters.

Dataset

The project uses a road traffic accident dataset from Addis Ababa, Ethiopia.

The dataset contains information about:

Driver demographics and driving experience.

Vehicle types and movements.

Road surface and weather conditions.

Accident locations and collision types.

Reported causes of accidents.

Accident severity and casualty-related information.

Note: The analysis is based on the fields available in the dataset. It does not include geographic coordinates or information such as the exact number of vehicles involved.

Repository Structure

Road-Accident-Analysis/
│
├── rta/
│   └── image/
│       └── rtadashboardimg.png
│
├── notebooks/
│   └── 01_data_cleaning.ipynb
│
├── sql/
│   ├── 01_Data_Exploration.sql
│   ├── 02_Accident_Patterns.sql
│   └── 03_Severity_Analysis.sql
│
├── database/
│   └── accidents.db
│
├── powerbi/
│   ├── accident_dashboard.pbix
│   ├── DAX_measures.md
│   └── Dashboardanddocumentation.md
│
└── README.md

Folder and file names in this structure should match the actual repository.

Key Takeaway

This project demonstrates the use of Python, SQL, and Power BI to transform raw road accident data into an interactive analytical dashboard. It focuses on identifying patterns, exploring contributing factors, and communicating findings through data visualisation.

Project Type: Data Analytics
Domain: Road Safety & Transportation
Tools: Python, Pandas, SQLite, SQL, Power BI, DAX
