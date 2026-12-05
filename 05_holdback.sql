-- 05_holdback.sql
-- Hold-back check: baseline weeks 73-84 (clean only) vs actual weeks 85-88
-- Expected gaps: Dry -3.37, Pooja -2.77, Snacks -1.15, Sweets +2.12
WITH base AS (
  SELECT sku_id, AVG(units_sold) AS b
  FROM weekly_sales
  WHERE week_no BETWEEN 73 AND 84 AND stockout_days = 0
  GROUP BY sku_id
),
actual AS (
  SELECT sku_id, AVG(units_sold) AS a
  FROM weekly_sales
  WHERE week_no BETWEEN 85 AND 88
  GROUP BY sku_id
)
SELECT s.category, COUNT(*) AS n_skus,
ROUND(AVG((a.a - b.b) * 100.0 / b.b), 2) AS avg_gap_pct
FROM base b
JOIN actual a ON b.sku_id = a.sku_id
JOIN skus s ON b.sku_id = s.sku_id
GROUP BY s.category;
