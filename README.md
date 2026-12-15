# SQL Emissions Analytics

A small SQL project that tracks CO2 emissions of companies across their facilities and analyzes the data with SQL.

## Tables
- `companies`: company name, sector, country
- `facilities`: facility locations, linked to a company
- `emissions`: monthly CO2 (tonnes) per facility and scope (1, 2, 3)

## Files
- `schema.sql`: table definitions and index
- `data.sql`: sample data
- `queries.sql`: analysis queries

## What the queries do
1. Total emissions per company (JOIN, GROUP BY)
2. Average emissions per sector above a threshold (HAVING)
3. Month-over-month change per facility (LAG window function)
4. Facility ranking within each company (RANK)
5. Facilities above the overall average (CTE + subquery)
6. `company_emission_summary` view for reporting

## How to run
Run `schema.sql`, then `data.sql`, then `queries.sql` in any SQL database (MySQL, PostgreSQL, SQLite).
