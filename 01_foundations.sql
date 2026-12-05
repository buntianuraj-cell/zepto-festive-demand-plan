-- 01_foundations.sql
CREATE TABLE IF NOT EXISTS clean_sales AS
SELECT
  ws.week_no,
  cw.season,
  ws.sku_id,
  ws.units_sold,
  ws.stockout_days,
  CASE
    WHEN ws.stockout_days >= 7 THEN NULL
    ELSE ws.units_sold * 7.0 / (7 - ws.stockout_days)
  END AS uncensored_demand
FROM weekly_sales ws
JOIN calendar_weeks cw ON cw.week_no = ws.week_no;

CREATE TABLE IF NOT EXISTS seasonal_index AS
SELECT
  s.category,
  cw.season,
  AVG(cs.uncensored_demand) AS avg_demand
FROM clean_sales cs
JOIN skus s ON s.sku_id = cs.sku_id
JOIN calendar_weeks cw ON cw.week_no = cs.week_no
WHERE cs.uncensored_demand IS NOT NULL
GROUP BY s.category, cw.season;
