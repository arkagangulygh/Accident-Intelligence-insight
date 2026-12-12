# Road Accident Analysis Dashboard Documentation

## Project Objective
Analyze road traffic accidents in Addis Ababa (2017-2020) to identify patterns in severity, environmental factors, and accident causes.

## Data Source
- Dataset: `clean_accidents.csv` (Kaggle RTA Dataset)
- Total Records: 6,435

## Dashboard Design
- **Theme:** Dark mode (#111827)
- **Visuals:** 
    1. Accident Distribution by Time Period (Horizontal Bar)
    2. Accident Severity Distribution (Donut)
    3. Most Common Accident Causes (Horizontal Bar)
    4. Severity by Weather (Stacked Bar)
    5. Severity by Road Surface (Stacked Bar)
    6. Severity by Driver Age (Stacked Column)

## Manual Setup Steps (Power BI Desktop)
1. **Open PBI Desktop:** Load `clean_accidents.csv` using Get Data > Text/CSV.
2. **Apply Theme:** Go to View > Browse for themes > Select `Road_Accident_Theme.json`.
3. **Measures:** Import/copy the DAX measures provided in `DAX_Measures.md`.
4. **Layout:**
    - Use a 16:9 canvas.
    - Set the canvas background to #111827.
    - Add the KPI cards and the six visuals defined in the report architecture.
5. **Filters:** Add slicers for Accident Severity, Weather Conditions, Time Period, and Day Classification.
6. **Formatting:** Ensure consistent coloring (Blue: Slight, Orange: Serious, Red: Fatal).
