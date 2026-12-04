---
name: content-score
description: Score a page against the plain text of the pages that rank for its query, and ship only at 85 or more. Use before every ship.
---

1. Save the main text of the top 3 to 5 ranking pages as a JSON array of `{ url, text }`, outside git.
2. Score before the edit (skip for a new page) and after:
   `seo content score --draft <file> --slug <slug> --keyword "<query>" --ranking-pages pages.json --minimum-score 85`
3. Fix every critical and important item in `failing`.
4. Add the terms in `topicCoverage.missingTerms` that are true and useful to the reader. Skip filler.
5. Ship only when `clearsBar` is true. If the page cannot reach 85 without stuffing, do not ship it: report what blocks it and pick the next page.

Our best guides score in the 90s against their top results.
