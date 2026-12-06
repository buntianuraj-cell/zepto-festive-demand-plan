# Zepto Festive Demand Plan — Memo

**To:** Zepto Category & Supply Planning Team
**From:** Anuraj Sharma
**Subject:** Festive Demand Plan (4-Week Festive Window)
**Source:** `zepto_festive.db` — `weekly_sales`, `skus`, `calendar_weeks`

## 1. What we did

1. Built a clean baseline from **clean weeks 77–88** (`stockout_days = 0`).
2. Measured festive uplift as **Festive (weeks 37–40) / Pre-Festive (weeks 25–36)**, averaged by category.
3. Festive Weekly Demand = Baseline × Category Uplift.
4. 4-Week Demand = Festive Weekly × 4.
5. Recommended Order = 4-Week Demand + **20% Safety Stock**.

All numbers are in `festive_demand_plan.xlsx` (Sheet 1: Demand Plan, Sheet 2: Assumptions & Method).

## 2. Key findings

| Finding | Value |
| --- | --- |
| Sweets & Mithai uplift | ~2.40× |
| Dry Fruits & Gifting uplift | ~2.07× |
| Snacks & Namkeen uplift | ~1.89× |
| Beverages uplift | ~1.80× |
| Chocolates & Confectionery uplift | ~1.37× |
| Festive stock-out incidence | 22.5% |
| Regular stock-out incidence | 6.01% |

- Festive demand is **not uniform** — Sweets & Mithai more than doubles, while Chocolates rises only ~37%.
- Stock-outs spike in festive weeks (22.5% vs 6.01%). Planning on raw festive averages without cleaning stock-outs would **understate true demand**, because censored weeks look like low demand.
- Baseline from clean weeks 77–88 was cross-checked Python vs SQL — **ALL CHECKS PASSED** (`python_check_output.txt`).

## 3. Recommendation

- Order per `Recommended Order Qty` in the Excel plan — do **not** order on last-year festive sales alone.
- **Front-load Sweets & Mithai and Dry Fruits & Gifting** — highest uplift, highest stock-out risk.
- Keep the 20% safety stock for the festive window. If a category shows repeated stock-outs in week 1 of festive, re-order early — do not wait for the full 4-week cycle.
- After festive, re-baseline: do not carry the festive uplift into Regular weeks.

## 4. Risks & limits

- Uplift is category-level (SKU-level festive history is noisy). Top SKUs should be reviewed individually.
- Baseline assumes weeks 77–88 are representative Regular demand.
- Safety stock is a flat 20% rule — a next step is SKU-level safety stock from demand volatility (σ) and lead time.
- SKU 21 has no sales rows and is excluded from the plan.

## 5. Files

- `festive_demand_plan.xlsx` — final plan
- `python_check_output.txt` — Python vs SQL cross-check
- `generate_data.py`, `cleaning.py`, `cross_check.py`, `queries.sql`, `schema.sql` — reproducible pipeline
