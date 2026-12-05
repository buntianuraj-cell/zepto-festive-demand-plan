-- 02_aggregation_joins.sql
-- (a) INNER JOIN + GROUP BY + HAVING
SELECT s.category, SUM(ws.units_sold) AS total_units, SUM(ws.stockout_days) AS total_stockout_days
FROM weekly_sales ws
JOIN skus s ON ws.sku_id = s.sku_id
GROUP BY s.category
HAVING SUM(ws.units_sold) > 300000
ORDER BY total_units DESC;

-- (b) LEFT JOIN - SKU with no history first
SELECT s.sku_id, s.sku_name, COUNT(ws.week_no) AS sku_weeks
FROM skus s
LEFT JOIN weekly_sales ws ON s.sku_id = ws.sku_id
GROUP BY s.sku_id
ORDER BY sku_weeks ASC;

-- (c) Stock-out incidence by season - 2 CTEs
WITH total AS (
  SELECT c.season, COUNT(*) AS total_weeks
  FROM weekly_sales ws
  JOIN calendar_weeks c ON ws.week_no = c.week_no
  GROUP BY c.season
),
aff AS (
  SELECT c.season, COUNT(*) AS affected
  FROM weekly_sales ws
  JOIN calendar_weeks c ON ws.week_no = c.week_no
  WHERE ws.stockout_days > 0
  GROUP BY c.season
)
SELECT t.season, t.total_weeks, a.affected,
ROUND(a.affected * 100.0 / t.total_weeks, 2) AS incidence_pct
FROM total t
JOIN aff a ON t.season = a.season;
