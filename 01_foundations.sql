-- Zepto Festive Demand Forecasting
-- 01: Foundations - Clean Sales with Uncensored Demand

CREATE TABLE IF NOT EXISTS clean_sales AS
SELECT
  sku_id,
  sale_date,
  season,
  units_sold,
  stock_available,
  CASE
    WHEN stock_available = 0 THEN units_sold * 1.25
    WHEN units_sold >= stock_available THEN units_sold * 1.15
    ELSE units_sold
  END AS uncensored_demand,
  CASE
    WHEN units_sold >= stock_available THEN 1 ELSE 0
  END AS is_stockout
FROM raw_sales
WHERE units_sold IS NOT NULL
  AND sale_date IS NOT NULL;

CREATE TABLE IF NOT EXISTS seasonal_index AS
SELECT
  category,
  season,
  AVG(uncensored_demand) AS avg_demand,
  AVG(uncensored_demand) / NULLIF(
    (SELECT AVG(uncensored_demand) FROM clean_sales WHERE season='Regular'), 0) AS seasonal_index
FROM clean_sales cs
JOIN skus s ON s.sku_id = cs.sku_id
GROUP BY category, season;
