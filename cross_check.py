import sqlite3
from statistics import mean

con = sqlite3.connect('zepto_festive.db')
cur = con.cursor()

print(f"{'Category':<22} {'Regular Avg':<12} {'Festive Avg':<12} {'Uplift %':<10}")
print("-"*60)

cats = cur.execute("SELECT DISTINCT category FROM skus").fetchall()

for (cat,) in cats:
    base = [r[0] for r in cur.execute("""
        SELECT w.units_sold FROM weekly_sales w
        JOIN skus s ON w.sku_id=s.sku_id
        JOIN calendar_weeks c ON w.week_no=c.week_no
        WHERE s.category=? AND c.season='Regular' AND w.stockout_days=0
    """, (cat,))]
    fest = [r[0] for r in cur.execute("""
        SELECT w.units_sold FROM weekly_sales w
        JOIN skus s ON w.sku_id=s.sku_id
        JOIN calendar_weeks c ON w.week_no=c.week_no
        WHERE s.category=? AND c.season='Festive' AND w.stockout_days=0
    """, (cat,))]

    if base and fest:
        b, f = mean(base), mean(fest)
        print(f"{cat:<22} {b:<12.1f} {f:<12.1f} {(f/b-1)*100:<10.1f}%")
    else:
        print(f"{cat:<22} NO CLEAN DATA base={len(base)} fest={len(fest)}")
