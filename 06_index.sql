-- 06_index.sql
-- Before: EXPLAIN shows SCAN weekly_sales
-- After: EXPLAIN shows SEARCH using index
-- sku_id suits an index because queries filter/join on it repeatedly.
EXPLAIN QUERY PLAN SELECT * FROM weekly_sales WHERE sku_id = 13;
CREATE INDEX idx_ws_sku ON weekly_sales(sku_id);
EXPLAIN QUERY PLAN SELECT * FROM weekly_sales WHERE sku_id = 13;
