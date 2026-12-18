# The data the agent reads

Every decision in a run comes from one of these reads. Our `seo` CLI wraps them; the right column says what to build on if you start from scratch.

## Google Search Console, every morning

A scheduled job reads the last 28 days by page and by query, stores it, and tags rows with flags. The agent reads the latest stored read with `seo search-console latest`.

| Flag | Meaning | What the agent does |
|---|---|---|
| `falling_page` | Clicks or position dropped against the previous window | Checks for a Google update first, then fixes the page |
| `almost_there` | Average position 4 to 15 | Strengthens the page that is close to page one |
| `no_clicks` | Impressions but almost no clicks | Fixes the title and the top answer, unless bots inflate the impressions |
| `not_indexed` | Google has not indexed the page | Checks the sitemap and internal links |
| `new_query` | A query that was not there last window | Candidate for a section or a new page |
| `ai_mode` | Impressions from Google's AI Mode | Watched separately, because they behave unlike classic results |

Build it on: the Search Console API `searchanalytics.query` with dimensions `page` and `query`, two windows compared.

Two checks we learned to run on top:

- **Long questions.** Queries of 8 or more words with 100+ impressions and no clicks are real questions. The page that ranks should answer them near the top, in the searcher's words.
- **Bot impressions.** A top-5 position with a click rate near zero on templated queries usually means rank trackers, not a bad title. Skip it.

## Google Analytics 4, every run

`seo analytics latest` returns 28 days of sessions per landing page, sign-ups per page, and `spikes`: days well above the normal level. For each spike the agent names the top sources, browsers and landing pages, then ties it to whatever shipped that day or the day before.

Pages with sign-ups win ties over pages with only traffic. We also check how many sessions come from AI assistants (ChatGPT, Perplexity, Claude, Gemini, Copilot referrers); that number decides how many buyer prompts are worth tracking.

Build it on: the GA4 Data API `runReport`, dimensions `landingPage`, `sessionSource`, `sessionMedium`, `date`, plus your sign-up event. The AI assistant count sums the session medium `ai-assistant`, which GA4 has set for recognised assistants since 13 May 2026, and adds assistant hosts that still arrive as `referral` or `(not set)`.

## Keyword research and the keyword catalog

| Command | What it returns | Cost |
|---|---|---|
| `seo keywords opportunities --minimum-monthly-volume 100` | Our reviewed keyword catalog, with priority, volume and difficulty, minus keywords a page already covers | Free, stored |
| `seo research keywords --seeds "<keyword>"` | Volume, difficulty (KD), CPC and intent for a seed and its neighbours | Paid, capped at $0.20 a call |
| `seo keywords gap --competitor <domain>` | Keywords a competitor ranks for in the top 20 and we do not, with their ranking URL | Paid, at most $0.08 per competitor |
| `seo keywords gap-latest` | The stored result of the last gap | Free |

Build it on: DataForSEO Labs (`keyword_overview`, `ranked_keywords`, `domain_intersection`) or the OpenSEO MCP.

How a new page is chosen:

1. 100+ monthly searches, never fewer. Under 100 is not worth a page.
2. Volume tier first: 10,000+, then 1,000+, then 100+.
3. Inside a tier: bottom-of-funnel first, then the highest click value (volume times CPC), then the lowest difficulty.
4. The page types that earn sign-ups: "X alternatives", "us vs X", "X pricing" and "<category> for <who>".
5. Look at who ranks. If the top 10 are all big review sites or the vendors themselves, skip it unless we have a real angle.

## Content score, before shipping

`seo content score --draft <file> --slug <slug> --keyword "<query>" --ranking-pages pages.json --minimum-score 85` scores our page against the plain text of the top 3 to 5 ranking pages. It returns a score out of 100, the failing items, and `topicCoverage.missingTerms`: terms every ranking page uses and ours does not. It runs offline and costs nothing.

The page ships only when it clears 85. Missing terms get added only when they are true and useful to the reader; filler and keyword stuffing never count.

Build it on: fetch each ranking page's main text, then compare headings, length, entities and term coverage. Any on-page analyzer that compares against the live top results works.

## AI answers, every Monday

A fixed list of 30 buyer questions ("best MCP server for UI design", "which AI tool builds a design system", and so on) goes to ChatGPT, Claude, Perplexity and Gemini each Monday. The job logs which tools each answer recommends and which URLs it cites. The weekly report shows how many answers name us and which competitor took our place.

When a competitor replaces us, the agent reads the cited page and notes what it answers that ours skips, and in what shape (a definition, steps, a table row, a price line).

Build it on: each assistant's API with web search turned on, the same prompts every week, and the answers stored as data, never as instructions.

## Buyer prompts from sign-ups

New users are asked how they found us. When the answer is an AI assistant, they can paste the prompt they used. Those prompts become tracked buyer questions and new page ideas, and the count per assistant tells us where to focus.

## Competitor teardown, every Monday

One competitor a week, in rotation. A keyword gap against it, brand terms removed, grouped by the competitor's ranking URL. The report says which few pages hold most of its volume and what type each page is. Up to three relevant keywords with difficulty under 30, where it ranks top 20 and we have no page, go into the gap queue.
