# SQL Practice

A compact, execution-focused SQL practice project using realistic mock data, designed to demonstrate medium-to-advanced analytical SQL skills across engines such as Impala, Spark SQL, DuckDB, and Postgres.

This repository emphasizes join intent, validation discipline, and analytical reasoning.

---

## Dataset Overview

The project uses a star-like analytical model.

Tables:
- users.csv — user dimension (signup date, country)
- products.csv — product dimension (category, price)
- orders.csv — fact table capturing purchases over time

Relationship:
users (1) → orders ← (1) products

---

## Queries Covered

All queries live in practice_queries.sql.

1. Revenue by Category  
   Multi-table joins with aggregation and ordering.

2. Top Users by Lifetime Spend  
   Ranking users using grouped aggregates.

3. Inactive Users (Anti-Join)  
   Identifies users with no recent activity using existence-based filtering.

These patterns mirror real analytics and data engineering workloads.

---

## Expected Outputs

Reference outputs are included to validate correctness:

- expected_output_revenue_by_category.csv
- expected_output_top_users.csv

This enforces sanity checks and prevents silent join errors.

---

## How to Run

1. Load the CSV files into your SQL engine of choice.
2. Execute queries from practice_queries.sql.
3. Compare results against expected_output_*.csv.

---

## Skills Demonstrated

- Fact vs dimension modeling
- Join selection (inner, anti)
- Aggregate validation
- Engine-agnostic SQL design
- Analytical query structuring

---

## Extensions

Optional next steps:
- Add window functions (cohorts, rolling metrics)
- Monthly revenue comparisons using FULL OUTER JOIN
- Engine-specific execution notes (Impala vs Spark)

---

