---
name: keyword-pick
description: Choose the keyword for a new page by volume, intent, click value and difficulty. Use when no existing page needs work.
---

Sources, in order: `gap-queue.tsv` rows of kind `new`, then `seo keywords opportunities --minimum-monthly-volume 100`, then `seo keywords gap-latest --minimum-monthly-volume 100` (buy a fresh gap when it is over 7 days old).

Rules:
- 100+ monthly searches, never fewer.
- Tier first: 10,000+, then 1,000+, then 100+.
- Inside a tier: bottom-of-funnel first ("X alternatives", "X vs Y", "X pricing", "<category> for <who>", "best X for Y"), then the highest volume times CPC, then the lowest difficulty.
- It must serve your buyers. Skip off-topic tools even with big volume.
- No page that only repeats a template shipped in the last 7 days, unless the keyword has 1,000+ searches.
- A keyword that is a variant of an existing page becomes a section on that page, not a new page.
- Look at the top 10. If they are all big review sites or the vendors, take the next row unless you have a real angle.

Claim a queue row inside `flock gap-queue.lock` before you start, and mark it done with the PR number.
