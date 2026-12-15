-- SQL Emissions Analytics: queries

-- Q1: Total emissions per company (JOIN + GROUP BY)
SELECT c.name, SUM(e.co2_tonnes) AS total_co2
FROM emissions e
JOIN facilities f ON e.facility_id = f.facility_id
JOIN companies c  ON f.company_id = c.company_id
GROUP BY c.name
ORDER BY total_co2 DESC;

-- Q2: Average emissions per sector, only sectors above 100 tonnes (HAVING)
SELECT c.sector, ROUND(AVG(e.co2_tonnes), 2) AS avg_co2
FROM emissions e
JOIN facilities f ON e.facility_id = f.facility_id
JOIN companies c  ON f.company_id = c.company_id
GROUP BY c.sector
HAVING AVG(e.co2_tonnes) > 100;

-- Q3: Month-over-month change per facility (LAG window function)
SELECT facility_id, year, month, co2_tonnes,
       co2_tonnes - LAG(co2_tonnes) OVER (
           PARTITION BY facility_id ORDER BY year, month
       ) AS change_from_prev_month
FROM emissions;

-- Q4: Rank facilities within each company (RANK window function)
SELECT c.name AS company, f.city, SUM(e.co2_tonnes) AS total,
       RANK() OVER (
           PARTITION BY c.company_id ORDER BY SUM(e.co2_tonnes) DESC
       ) AS rnk
FROM emissions e
JOIN facilities f ON e.facility_id = f.facility_id
JOIN companies c  ON f.company_id = c.company_id
GROUP BY c.company_id, c.name, f.city;

-- Q5: Facilities above the overall average (CTE + subquery)
WITH facility_totals AS (
    SELECT facility_id, SUM(co2_tonnes) AS total
    FROM emissions
    GROUP BY facility_id
)
SELECT f.city, ft.total
FROM facility_totals ft
JOIN facilities f ON f.facility_id = ft.facility_id
WHERE ft.total > (SELECT AVG(total) FROM facility_totals);

-- View: reusable summary for reporting
CREATE VIEW company_emission_summary AS
SELECT c.name, c.sector, e.year, e.scope, SUM(e.co2_tonnes) AS total_co2
FROM emissions e
JOIN facilities f ON e.facility_id = f.facility_id
JOIN companies c  ON f.company_id = c.company_id
GROUP BY c.name, c.sector, e.year, e.scope;

-- Check the view works
SELECT * FROM company_emission_summary;
