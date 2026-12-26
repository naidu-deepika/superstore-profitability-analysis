# E-Commerce Sales & Profitability Deep Dive

![Dashboard](dashboard.png)

## Problem
Where is profit being lost, and what discount limit would protect it?

## Data
[Superstore dataset (Kaggle)](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final): 2014–2017, 9,993 rows after removing 1 duplicate.
## Data cleaning
- Fixed US date formats
- Set correct data types
- Trimmed extra spaces
- Removed 1 duplicate row (9,994 → 9,993)

## Tools
Excel (Power Query, Pivot Tables, slicers) and MySQL

## Key findings
- Profit rose 89% from 2014 to 2017, but margin slipped in 2017
- Discount bands above 20% lost money
- Tables, Bookcases and Supplies are loss-making

## Recommendation
Cap standard discounts at 20% and review Tables and Bookcases pricing.

## Files
- `Superstore_Analysis.xlsx`: dashboard
- `superstore_analysis.sql`: SQL analysis
- `executive_summary.pdf`: 1-page summary

## Limitations
No returns data, so return rates were not analysed.
