-- 04_plan.sql
-- (a) Plan table - baseline weeks 77-88, clean weeks only (stockout_days=0)
-- uplift = festive 37-40 / pre-festive 25-36, clean weeks only
WITH pre AS (
  SELECT sku_id, AVG(units_sold) AS pre_avg
  FROM weekly_sales WHERE week_no BETWEEN 25 AND 36 AND stockout_days = 0
  GROUP BY sku_id
),
fes AS (
  SELECT sku_id, AVG(units_sold) AS fes_avg
  FROM weekly_sales WHERE week_no BETWEEN 37 AND 40 AND stockout_days = 0
  GROUP BY sku_id
),
upl AS (
  SELECT pre.sku_id, fes.fes_avg / pre.pre_avg AS sku_uplift
  FROM pre JOIN fes ON pre.sku_id = fes.sku_id
),
cat_upl AS (
  SELECT s.category, AVG(u.sku_uplift) AS category_uplift
  FROM upl u JOIN skus s ON u.sku_id = s.sku_id
  GROUP BY s.category
),
base AS (
  SELECT sku_id, COUNT(*) AS clean_weeks, AVG(units_sold) AS baseline_units
  FROM weekly_sales WHERE week_no BETWEEN 77 AND 88 AND stockout_days = 0
  GROUP BY sku_id
)
SELECT b.sku_id, s.sku_name, s.category, b.clean_weeks,
ROUND(b.baseline_units, 2) AS baseline_units,
ROUND(c.category_uplift, 4) AS category_uplift,
ROUND(b.baseline_units * c.category_uplift, 0) AS planned_weekly_units,
co.committed_weekly_units
FROM base b
JOIN skus s ON b.sku_id = s.sku_id
JOIN cat_upl c ON s.category = c.category
JOIN committed_orders co ON b.sku_id = co.sku_id
ORDER BY b.sku_id;

-- (b) focus_weeks.csv - clean rows of 8 Focus SKUs weeks 77-88
-- Focus List: 20,6,17,13,10,11,19,1
SELECT ws.week_no, ws.sku_id, s.sku_name, s.category, ws.units_sold
FROM weekly_sales ws
JOIN skus s ON ws.sku_id = s.sku_id
WHERE ws.sku_id IN (20,6,17,13,10,11,19,1)
AND ws.week_no BETWEEN 77 AND 88 AND ws.stockout_days = 0
ORDER BY ws.sku_id, ws.week_no;

-- (c) All-weeks uplift - NO stockout filter
-- Comment: All-weeks uplifts are lower than clean-week uplifts because
-- stockouts cap recorded sales in festive weeks, understating true demand.
WITH pre AS (
  SELECT sku_id, AVG(units_sold) AS a FROM weekly_sales
  WHERE week_no BETWEEN 25 AND 36 GROUP BY sku_id
),
fes AS (
  SELECT sku_id, AVG(units_sold) AS a FROM weekly_sales
  WHERE week_no BETWEEN 37 AND 40 GROUP BY sku_id
)
SELECT s.category, ROUND(AVG(fes.a / pre.a), 4) AS category_uplift_all_weeks
FROM skus s JOIN pre ON s.sku_id = pre.sku_id JOIN fes ON s.sku_id = fes.sku_id
GROUP BY s.category;
