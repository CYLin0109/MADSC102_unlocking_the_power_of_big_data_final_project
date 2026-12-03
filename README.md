# Global Cybersecurity Threats Analysis (2015–2024)

MADSC102 – Unlocking the Power of Big Data | Final Exam | EU Business School

## Project Goal

Find which cyber attacks cost the most, which industries are attacked most often, and which defense mechanisms solve incidents fastest.

## Data Source

- **Dataset:** [Global Cybersecurity Threats 2015–2024](https://www.kaggle.com/datasets/atharvasoundankar/global-cybersecurity-threats-2015-2024) (Kaggle)
- **Size:** about 3,000 rows, 10 columns (one row = one incident)
- **Note:** This is an educational dataset. The numbers are not real official statistics. The focus of this project is the data workflow and analysis method.

## Platform

**Databricks**


## Workflow

```
CSV (Kaggle)
   ↓  upload
Unity Catalog Volume
   ↓  PySpark cleaning
Delta table (main.cyber.incidents)
   ↓
SQL queries + Notebook analysis
   ↓
AI/BI Dashboard
```

**Cleaning steps**

1. Rename columns to snake_case (Delta tables do not allow spaces or brackets in column names)
2. Set correct data types (int, double, long)
3. Trim spaces in text columns
4. Check and remove null values and duplicate rows
5. Remove invalid values (negative numbers, years outside 2015–2024)
6. Add a new column: `loss_per_user_usd`

## Key Findings


### Q1: Which attack types cause the highest financial loss?
DDoS has the highest total loss (27,630.92 million USD) and the highest average loss per incident (52.04 million USD).
### Q2:How do losses change year over year? 
Total loss was highest in 2017 (16,261.68 million USD). The biggest change was +20.0% in 2020, after a drop of -10.8% in 2019. From 2021 to 2023 losses stayed almost flat.
### Q3:Which industries are attacked most?
IT has the most incidents (478) and the most affected users (about 250 million), with an average resolution time of 36.2 hours.
### Q4:Which defense mechanism resolves incidents fastest?
Firewall has the shortest average resolution time (35.7 hours). VPN is the slowest (36.9 hours).

## Bonus: Machine Learning

A linear regression model (PySpark MLlib) predicts `financial_loss_musd` from attack type, industry, attack source, vulnerability type, defense mechanism, affected users and resolution time.

- RMSE: 29.48
- R²: -0.022

The model cannot predict financial loss from these features. This matches the small differences found in Q1–Q4: in this dataset, the features have almost no relationship with the loss.

## Dashboard

![Dashboard overview](dashboard/dashboard_overview.pdf)

Link (author permission required) : https://dbc-9cdd0685-a79e.cloud.databricks.com/dashboardsv3/01f1ef1ee3f61b549d88c80c1996a091/published?o=7474658682364577

## Repository Structure

```
├── README.md
├── cyber_threats_analysis.ipynb   # PySpark notebook: ingestion, cleaning, exploration, analysis
├── analytical_queries.sql         # SQL queries Q1–Q4
└── dashboard_overview.pdf
```

## Author

Cheng-Yi Lin – Master in Business Analytics & Data Science, EU Business School
