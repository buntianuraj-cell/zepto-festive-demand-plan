# Decision Memo — Zepto Festive Demand Plan

## Headline
5 of 8 Focus SKUs are Top-up needed against planned demand, needing ~2117 extra units in total to reach full-cover level.

## Context
We decide whether committed weekly units are safe for festive weeks 89-92. Committed units vs planned units: total planned 33656 vs committed 33170. Festive stock-out incidence was 22.5% vs 6.01% in regular weeks, so raw festive sales understate true demand, cause unknown.

## Insight
Risk is concentrated in Sweets & Mithai and Pooja & Decor. Covered: SKU 20, 6 and 10. Top-up needed: SKU 19 (cover probability ~0.26), 17 (~0.47), 1, 13 and 11. Hold-back check: actual vs baseline gap was -3.37% Dry Fruits & Gifting, -2.77% Pooja & Decor, -1.15% Snacks & Beverages, +2.12% Sweets & Mithai, so the method is close. No Focus SKU is marked Review for shape_flag, so the bell-curve assumption behind NORM.DIST is not questioned by mean-median gap.

## Recommendation
- Top up the 5 Top-up-needed SKUs by their topup_units before week 89 — Owner: Category Leads — Due: Before week 89
- Prioritise SKU 19 and 17 first, lowest cover probability — Owner: Category Leads — Due: Before week 89
- Re-check committed vs planned weekly during weeks 89-92 — Owner: Planning Analyst — Due: Weekly in weeks 89-92

## Limitations
- Baseline uses only clean weeks 77-88; if recent demand shifted, baseline will be stale, cause unknown.
- Planned_sd assumes variability scales with category_uplift and demand is bell-shaped; real festive demand may be spikier.
- Data cannot show why stock-outs happened, supplier delays vs demand surge, cause unknown.
- Committed quantities are taken as fixed; supplier fulfilment risk is not modelled.
