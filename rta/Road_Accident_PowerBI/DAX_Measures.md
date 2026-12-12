# DAX Measures for Road Accident Dashboard

### 1. Basic Counts
**Total Accidents**
`Total Accidents = COUNTROWS('clean_accidents')`

**Slight Injury Accidents**
`Slight Injury Accidents = CALCULATE([Total Accidents], 'clean_accidents'[Accident_severity] = "Slight Injury")`

**Serious Injury Accidents**
`Serious Injury Accidents = CALCULATE([Total Accidents], 'clean_accidents'[Accident_severity] = "Serious Injury")`

**Fatal Injury Accidents**
`Fatal Injury Accidents = CALCULATE([Total Accidents], 'clean_accidents'[Accident_severity] = "Fatal injury")`

### 2. Derived Metrics
**Serious and Fatal Accidents**
`Serious and Fatal Accidents = [Serious Injury Accidents] + [Fatal Injury Accidents]`

**Serious and Fatal Accident Percentage**
`Serious and Fatal Accident Percentage = DIVIDE([Serious and Fatal Accidents], [Total Accidents], 0)`
