import sqlite3, csv, statistics
con = sqlite3.connect("zepto_festive.db")
con.row_factory = sqlite3.Row

def q(sql, params=()):
    return [dict(r) for r in con.execute(sql, params)]

def mean_of(rows, key):
    return statistics.mean([r[key] for r in rows])

def clean_values(sku_id, w0, w1):
    rows = q("SELECT units_sold FROM weekly_sales WHERE sku_id=? AND week_no BETWEEN ? AND ? AND stockout_days=0", (sku_id, w0, w1))
    return [r["units_sold"] for r in rows]

# 1. Baselines - weeks 77-88 clean only
print("=== BASELINES (77-88 clean) ===")
skus = q("SELECT sku_id, sku_name FROM skus ORDER BY sku_id")
for s in skus:
    vals = clean_values(s["sku_id"], 77, 88)
    if vals:
        print(s["sku_id"], s["sku_name"], f"n={len(vals)}", f"mean={statistics.mean(vals):.2f}")

# 2. Incidence
print("\n=== INCIDENCE ===")
for season in ["Festive", "Regular"]:
    total = q("SELECT COUNT(*) c FROM weekly_sales ws JOIN calendar_weeks cw ON ws.week_no=cw.week_no WHERE cw.season=?", (season,))[0]["c"]
    aff = q("SELECT COUNT(*) c FROM weekly_sales ws JOIN calendar_weeks cw ON ws.week_no=cw.week_no WHERE cw.season=? AND ws.stockout_days>0", (season,))[0]["c"]
    print(season, f"{aff}/{total} = {aff*100/total:.2f}%")

# 3. Uplifts clean vs all-weeks
print("\n=== UPLIFTS ===")
for cat in ["Sweets & Mithai", "Pooja & Decor", "Dry Fruits & Nuts", "Snacks & Beverages"]:
    cat_skus = q("SELECT sku_id FROM skus WHERE category=?", (cat,))
    clean_uplifts = []
    all_uplifts = []
    for s in cat_skus:
        pre_clean = clean_values(s["sku_id"], 25, 36)
        fes_clean = clean_values(s["sku_id"], 37, 40)
        if pre_clean and fes_clean:
            clean_uplifts.append(statistics.mean(fes_clean)/statistics.mean(pre_clean))
        pre_all = [r["units_sold"] for r in q("SELECT units_sold FROM weekly_sales WHERE sku_id=? AND week_no BETWEEN 25 AND 36", (s["sku_id"],))]
        fes_all = [r["units_sold"] for r in q("SELECT units_sold FROM weekly_sales WHERE sku_id=? AND week_no BETWEEN 37 AND 40", (s["sku_id"],))]
        if pre_all and fes_all:
            all_uplifts.append(statistics.mean(fes_all)/statistics.mean(pre_all))
    print(cat, f"clean={statistics.mean(clean_uplifts):.4f}", f"all={statistics.mean(all_uplifts):.4f}")

# 4. focus_weeks.csv
print("\n=== WRITING focus_weeks.csv ===")
focus = [20,6,17,13,10,11,19,1]
placeholders = ",".join("?"*len(focus))
rows = q(f"SELECT ws.week_no, ws.sku_id, s.sku_name, s.category, ws.units_sold FROM weekly_sales ws JOIN skus s ON ws.sku_id=s.sku_id WHERE ws.sku_id IN ({placeholders}) AND ws.week_no BETWEEN 77 AND 88 AND ws.stockout_days=0 ORDER BY ws.sku_id, ws.week_no", tuple(focus))
with open("focus_weeks.csv", "w", newline="") as f:
    w = csv.DictWriter(f, fieldnames=["week_no","sku_id","sku_name","category","units_sold"])
    w.writeheader()
    w.writerows(rows)
print(f"Wrote {len(rows)} rows to focus_weeks.csv")
print("DONE")
