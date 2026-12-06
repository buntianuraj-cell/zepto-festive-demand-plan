# AI-Assisted-Work Log

## Prompt Used

**Task:** Draft only the Context, Insight and Recommendation text for docs/decision_memo.md from the verified numbers table I paste, no recomputation.

**Context:** Zepto festive plan, weeks 89-92, 20 SKUs, 8 Focus SKUs. Verified numbers: category uplifts 2.4028 Sweets & Mithai, 2.0771 Dry Fruits & Gifting, 3.0651 Pooja & Decor, 1.4270 Snacks & Beverages; planned 33656 vs committed 33170; 3 Covered (20, 6, 10), 5 Top-up needed, total top-up ~2117; festive incidence 22.5% vs regular 6.01%; hold-back gaps -3.37%, -2.77%, -1.15%, +2.12%; no SKU marked Review.

**Constraints:** Use only pasted numbers. Name benchmark of every comparison, e.g. committed units vs planned units. Say "cause unknown" where cause is not in data. No hype words. First 4 memo sections <=250 words combined.

**Format:** Headline, Context, Insight, Recommendation, Limitations sections, Recommendation items starting with a verb with owner role and due date.

## First-Draft Problems Found and Prompt Fixes

1. **Problem:** First draft invented a cause for stock-outs ("supplier delays caused stock-outs").
   **Prompt fix:** Added "Say 'cause unknown' where cause is not in data. Use only pasted numbers."

2. **Problem:** First draft wrote vague comparison ("committed is lower") without benchmark and used hype word "massive shortfall".
   **Prompt fix:** Added "Name benchmark of every comparison, e.g. committed units vs planned units. No hype words."

## Validation Note

- **Title:** Zepto Festive Demand Plan — SQL, Python & Spreadsheet Stocking-Risk Review
- **Sources:** zepto_festive.db, sku_plan.csv, focus_weeks.csv, festive_demand_plan.xlsx, cross_check.py output
- **AI usage:** Meta AI in WhatsApp used only for drafting memo Context, Insight, Recommendation text from pasted verified numbers, and for debugging SQL/Python. No recomputation by AI.
- **Manual checks actually performed:** Ran all SQL files in Colab, ran python3 cross_check.py and confirmed ALL CHECKS PASSED, checked sku_plan.csv has 20 rows and focus_weeks.csv has 92 rows, checked Focus Stats shows Yes for all 8 SKUs, checked spreadsheet cover_probability for SKU 19 ~0.26, SKU 20 ~0.94, SKU 17 ~0.47, checked memo word count for first 4 sections.
- **Changes made:** Removed invented cause, replaced with "cause unknown". Replaced vague comparisons with "committed units vs planned units". Removed hype words. Rewrote Recommendation items to start with verbs with owner and due date.
- **Analysis limits:** Baseline uses only clean weeks 77-88; planned_sd assumes variability scales with category_uplift; demand assumed bell-shaped for NORM.DIST; data cannot show why stock-outs happened, cause unknown; supplier fulfilment risk not modelled.
