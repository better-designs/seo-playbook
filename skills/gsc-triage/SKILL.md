---
name: gsc-triage
description: Read the latest Search Console flags and pick the one page most worth fixing today. Use at the start of a run or when traffic moves.
---

1. Run `seo search-console latest` (28 days, by page and query, with flags).
2. Skip pages changed in the last 30 days (see `edits.tsv`) and pages with an open PR.
3. Pick in this order, preferring pages with sign-ups:
   - `falling_page`, after checking status.search.google.com for an update on those dates;
   - two of our pages on one query with neither in the top 5 (merge them);
   - `almost_there` (position 4 to 15) with 100+ impressions;
   - `no_clicks` with many impressions, unless a top-5 position with near-zero click rate on templated queries points to bots;
   - a query of 8+ words with 100+ impressions and no clicks, on a page that ranks.
4. Say which page, which flag, its clicks, impressions and position, and why it beat the others.
