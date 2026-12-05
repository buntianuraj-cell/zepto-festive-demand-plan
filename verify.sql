SELECT 'skus', COUNT(*) FROM skus
UNION ALL SELECT 'calendar_weeks', COUNT(*) FROM calendar_weeks
UNION ALL SELECT 'weekly_sales', COUNT(*) FROM weekly_sales
UNION ALL SELECT 'committed_orders', COUNT(*) FROM committed_orders;
SELECT season, COUNT(*) FROM calendar_weeks GROUP BY season;
SELECT sqlite_version();
