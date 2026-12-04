---
name: competitor-teardown
description: Find the few pages that bring a competitor most of its search traffic, and the cheap keywords it wins that you have no page for. Use once a week on one competitor in rotation.
---

1. `seo keywords gap --competitor <domain> --minimum-monthly-volume 100 --maximum-cost-usd 0.1`.
2. Drop rows that contain the competitor's brand.
3. Group the rest by `competitorUrl`. Sum search volume and count keywords per page.
4. Report the top pages: share of volume, keyword count, top keyword, and page type (landing page, guide, template, tool). Say that shares are by search volume, not traffic.
5. Add up to three keywords to `gap-queue.tsv` as `new` rows: relevant to your buyers, difficulty under 30, competitor in the top 20, no page of ours.

Example: one AI app builder had 94% of its non-brand gap volume on two landing pages, and three guides with difficulty 4 to 29 that we had no page for.
