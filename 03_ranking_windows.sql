-- 03_ranking_windows.sql
-- (a) Focus List - top 2 per category by festive weeks 37-40
-- Must return 8 SKUs: 20,6,17,13,10,11,19,1
WITH totals AS (
  SELECT ws.sku_id, s.category, SUM(ws.units_sold) AS total_units
  FROM weekly_sales ws
  JOIN skus s ON ws.sku_id = s.sku_id
  WHERE ws.week_no BETWEEN 37 AND 40
  GROUP BY ws.sku_id, s.category
),
ranked AS (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY category ORDER BY total_units DESC) AS rnk
  FROM totals
)
SELECT sku_id, category, total_units
FROM ranked
WHERE rnk <= 2
ORDER BY category, rnk;

-- (b) Running total - Sweets & Mithai weeks 33-40, ends at 49937
SELECT ws.week_no, SUM(ws.units_sold) AS weekly_units,
SUM(SUM(ws.units_sold)) OVER (ORDER BY ws.week_no) AS running_units
FROM weekly_sales ws
JOIN skus s ON ws.sku_id = s.sku_id
WHERE s.category = 'Sweets & Mithai' AND ws.week_no BETWEEN 33 AND 40
GROUP BY ws.week_no
ORDER BY ws.week_no;
