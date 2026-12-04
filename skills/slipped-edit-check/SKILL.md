---
name: slipped-edit-check
description: Check every past edit at 7, 14 and 30 days against its baseline and find the ones that hurt. Use at the start of every run.
---

For each row in `edits.tsv` whose edit is 7, 14 or 30 days old with that checkpoint empty:

1. Read the page's clicks, impressions and position from `seo search-console latest`.
2. Compare with the row's baseline. Write `kept`, `watch` or `slipped` into the checkpoint column.
3. `slipped` means clicks and position both got worse and the site as a whole did not drop.
4. For the first slipped page: read its PR diff, revert the harmful part or rework it, and ship that as the run's page. Its 30-day lock ends.
