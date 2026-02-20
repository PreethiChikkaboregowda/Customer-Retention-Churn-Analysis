# 📊 Customer Retention & Churn Analysis using SQL

## Project Description
This project analyses customer churn behaviour for a telecom company using a dataset of 7,043 subscription records and 21 attributes. Using MySQL, the project covers end-to-end data cleaning, segmentation, and churn analysis to uncover why customers leave and which segments are at the highest risk. The goal is to identify key churn drivers and quantify the business impact of churn to support data-driven retention decisions.

---

## Dataset Overview

| Detail | Info |
|---|---|
| Source | Kaggle — Telco Customer Churn Dataset |
| Total Records | 7,043 |
| Total Columns | 21 |
| Target Column | Churn (Yes / No) |
| Key Columns | tenure, Contract, MonthlyCharges, TotalCharges, PaymentMethod, InternetService |

---

## Project Structure

| File | Description |
|---|---|
| `01_data_cleaning.sql` | Data type fixes, blank value handling, new derived columns, and standardization |
| `02_overview_and_demographic_analysis.sql` | Q1–Q8: Overall churn rate, tenure, demographics, contract, and payment method |
| `03_service_and_billing_analysis.sql` | Q9–Q15: Service usage, revenue loss, high-risk customers, and retention combinations |
| `04_advanced_analysis.sql` | Q16–Q22: CLV, revenue recovery, subqueries, CTEs, and window functions |

---

## Data Cleaning Steps

- Converted `TotalCharges` column from TEXT to DECIMAL after replacing 11 blank values with 0
- Added `SeniorCitizen_Label` column (Yes/No) to replace the original 0/1 integer encoding
- Added `Churn_Flag` column (1/0) to enable direct numeric calculations on churn
- Added `Tenure_Bucket` column to segment customers into 5 tenure groups for cohort analysis
- Standardized all service columns by replacing "No internet service" and "No phone service" with "No"
- Verified final dataset: 7,043 rows, no nulls, 5 tenure buckets, 1,869 churned customers

---

## Key Business Insights

- 📌 The overall churn rate is **26.54%** — meaning 1 in 4 customers have left the company
- 📌 Churned customers stayed for only **~18 months** on average, compared to **~38 months** for retained customers — the first 2 years are the highest risk window
- 📌 **Month-to-month** contract customers have the highest churn rate, while two-year contract customers are the most loyal
- 📌 **Senior citizens** churn at ~42% compared to ~24% for non-seniors, making them the most at-risk demographic
- 📌 **Fiber optic** internet users churn more than DSL or no-internet customers despite paying higher monthly charges
- 📌 Customers with **no online security and no tech support** have the highest churn rate among all service combinations
- 📌 **Electronic check** is the payment method most associated with churn, while automatic payment methods show much stronger retention
- 📌 A **5% reduction in churn** could recover a significant amount of monthly revenue, proving retention is more cost-effective than new customer acquisition

---

## SQL Concepts Used

- Aggregate Functions — `COUNT`, `SUM`, `AVG`, `ROUND`, `MIN`, `MAX`
- `GROUP BY`, `HAVING`, `ORDER BY`
- `CASE WHEN` for conditional logic and derived columns
- `FIELD()` for custom sort ordering
- Multi-condition filtering with `WHERE` and `AND`
- **Subqueries** — filtering groups above the overall average
- **CTEs** — `WITH` clause for identifying high-value churned customers
- **Window Functions** — `RANK() OVER (PARTITION BY)` and `AVG() OVER()`

---

## How to Run

1. Import the CSV file into MySQL as a table named `telco_customer_churn`
2. Run `01_data_cleaning.sql` first to prepare and clean the data
3. Run files `02`, `03`, and `04` in order for the full analysis

---

## Tools Used

- MySQL Workbench
- SQL (MySQL)

---

## Author

**Preethi Chikkaboregowda**
