-- Zepto Festive Demand Forecasting
-- Baseline Forecast using Seasonal Index

CREATE TABLE IF NOT EXISTS baseline_forecast AS
SELECT
  cs.sku_id,
  s.sku_name,
  s.category,
  AVG(CASE WHEN cs.season='Regular' THEN cs.uncensored_demand END) AS avg_regular_demand,
  AVG(CASE WHEN cs.season='Festive' THEN cs.uncensored_demand END) AS avg_festive_demand,
  AVG(CASE WHEN cs.season='Regular' THEN cs.uncensored_demand END) *
  (SELECT AVG(CASE WHEN season='Festive' THEN avg_demand END) / AVG(CASE WHEN season='Regular' THEN avg_demand END)
   FROM seasonal_index si WHERE si.category = s.category) AS forecast_festive
FROM clean_sales cs
JOIN skus s ON s.sku_id = cs.sku_id
WHERE cs.uncensored_demand IS NOT NULL
GROUP BY cs.sku_id, s.sku_name, s.category;
