---
name: seo-run
description: Run one full SEO pass on the site by hand: read the data, pick one page, write or refresh it, score it, ship it and log it. Use when you want the main lane once, outside cron.
---

Run `prompts/main-lane.md` once, end to end, in this repo's state folder.

1. Read the memory files first: `reports.md`, `edits.tsv`, `gap-queue.tsv`, `style.md`.
2. Follow the prompt's pick order. Ship exactly one page.
3. Before you finish, add the `edits.tsv` row and the report.

Never ask a question. When nothing qualifies, write the reason in the report and stop.
