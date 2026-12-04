# SEO playbook: an agent that does SEO all day

This is how Better Design runs SEO for better-design.com with Claude Code on one small server. Two agent loops run back to back, all day. Each run picks one page, improves it or writes a new one, checks the work against the pages that rank, ships it as a pull request, and logs the result. A week later the loop checks whether the change helped, and reverts it when it did not.

Copy the prompts, skills and scripts here, point them at your own site and data, and adjust the rules to your product.

## What runs

| Part | What it does | Where |
|---|---|---|
| Main lane | One page per run: fix a slipping edit, a falling page, a page close to page one, or write a new bottom-of-funnel page | `prompts/main-lane.md` |
| Gap lane | One keyword per run: adds a missing keyword from the keyword catalog to the page that should own it | `prompts/gap-lane.md` |
| Ledger | Every shipped edit with its baseline, then its result at 7, 14 and 30 days | `templates/edits.tsv` |
| Gap queue | The keywords still to place, shared by both lanes behind a lock | `templates/gap-queue.tsv` |
| House style | How our best pages are written, taken from the three pages with the most clicks | `templates/style.md` |
| Daily data | Search Console flags, Google Analytics spikes, keyword research, AI answer checks | `docs/data.md` |
| Reports | A daily, weekly and monthly post in Slack | `docs/reporting.md` |

## Read in this order

1. `docs/how-it-works.md`: the loop, the schedule, the locks and the memory files.
2. `docs/data.md`: every data source the agent reads and what it does with each one.
3. `prompts/main-lane.md` and `prompts/gap-lane.md`: the two prompts, word for word, with our names swapped for placeholders.
4. `skills/`: the same work split into Claude Code skills you can run by hand.
5. `docs/learnings.md`: the rules we added over time, and why.

## The ideas that matter most

- **One change per run, measured.** Each run ships exactly one page. Every edit goes into a ledger with its clicks, impressions and position before the change. The loop checks it at 7, 14 and 30 days and reverts the part that hurt.
- **Bottom of the funnel first.** New pages go after people choosing a tool: "X alternatives", "X vs Y", "X pricing", "best X for Y". Every new page needs 100+ monthly searches. Big volume with low difficulty beats a small easy keyword.
- **Score against who ranks.** Before shipping, the page is scored against the plain text of the top 3 to 5 ranking pages. It ships only at 85 out of 100 or more, without keyword stuffing.
- **Add what the top results lack.** A Reddit thread, a video transcript or our own product data, never a rewrite of page one.
- **Facts from the source, today.** Every price, version and limit comes from the vendor's own page on the day of writing, with the date it was checked.
- **Honest self-listing.** On a "best X" page we list our own product as one entry, with who should pick something else, and never first by default.

## What you need

- Claude Code, run headless with `claude -p`.
- A Google Search Console property and a service account that can read it.
- Google Analytics 4 with the Data API, for traffic spikes and sign-ups per page.
- DataForSEO (or the OpenSEO MCP) for keyword volume, difficulty, the keyword gap and SERPs. We pay per call, capped per run.
- A repo your site builds from, and a merge path the agent can use after CI passes.

Our own SEO tool (the `seo` CLI in these prompts) wraps those APIs and stores results. It is not in this repo. `docs/data.md` says what each command returns, so you can build the same reads on the APIs above.

## License

MIT. No keys, tokens or account IDs are in this repo. Bring your own.
