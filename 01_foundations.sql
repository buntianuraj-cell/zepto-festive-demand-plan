-- 01_foundations.sql
-- (a) WHERE - Pooja & Decor SKUs
SELECT * FROM skus WHERE category = 'Pooja & Decor';

-- (b) DISTINCT - list of categories
SELECT DISTINCT category FROM skus;

-- (c) ORDER BY + LIMIT - 3 highest-priced SKUs
SELECT * FROM skus ORDER BY unit_price_inr DESC LIMIT 3;

-- (d) IN - Sweets & Mithai or Pooja & Decor
SELECT * FROM skus WHERE category IN ('Sweets & Mithai', 'Pooja & Decor');

-- (e) BETWEEN - priced 100 to 300 INR inclusive
SELECT * FROM skus WHERE unit_price_inr BETWEEN 100 AND 300;

-- (f) LIKE with % - name contains Box
SELECT * FROM skus WHERE sku_name LIKE '%Box%';

-- (g) IS NULL - no confirmed lead_time_days, returns sku_id 21 only
SELECT * FROM skus WHERE lead_time_days IS NULL;

-- (h) Temporary column with alias and ROUND
SELECT sku_name, unit_price_inr, ROUND(unit_price_inr * 0.18, 2) AS tax_amount FROM skus;
