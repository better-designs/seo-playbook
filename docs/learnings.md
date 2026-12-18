# What we learned, as rules

Each rule below is in the prompts. Most came from running the loop and watching what moved; some came from SEO people sharing what worked for them, which we tested against our own data before adopting.

## Picking work

- **Measure every edit.** Without the ledger, the loop kept "improving" pages it had just changed. Now a page is locked for 30 days after an edit, and an edit that slips at 7, 14 or 30 days is reworked or reverted first.
- **Floor of 100 monthly searches.** Pages for 0 to 10 searches a month never paid back. Big volume with low difficulty first: 10,000+, then 1,000+, then 100+.
- **Click value breaks ties.** Volume times CPC is what advertisers pay for those clicks, and a good proxy for buyer intent.
- **Signups beat traffic.** Between two pages with the same problem, fix the one that brings sign-ups.
- **Check Google before blaming the page.** A falling page during a core update is often the update. Note the dates and wait a full week after the rollout before comparing.
- **Two pages, one query.** When two of our pages share a query and neither is in the top 5, merge them.
- **Same meaning is the same page.** Check overlap by what the searcher wants, not by shared words. "Free figma alternatives" belongs on the figma alternatives page. Catching it before the page ships is cheaper than merging two pages after Search Console shows them splitting a query.
- **Long questions are a gift.** Queries of 8+ words with impressions and no clicks are questions we half answer. Answer them near the top.
- **Double down on what wins.** When one page family brings most clicks (for us, MCP install pages and "improve <tool> UI" guides), add one more page of that family for a tool with real demand.
- **Study one competitor a week.** A competitor's traffic usually sits on two or three pages. Their low-difficulty keywords where we have nothing are cheap wins.

## Writing

- **Title and top answer first.** When a page's biggest query and its title promise different things, fixing the title is often the whole job.
- **Information gain.** Read one forum thread and one video transcript on the query, and answer what the ranking pages skip. Use our own product data where it answers a question, and say how it was counted.
- **Facts from the vendor, today.** Never carry a price, version or limit from memory or from a competitor page. Show the date ("Prices checked November 2026").
- **Never invent a number.** If a source does not return it, write that.
- **Own the head term with a landing page, not a blog post.** Name the URL, title and H1 after what people type, and put the working product under the headline, then examples, steps, use cases and FAQs. One competitor's two pages like this bring most of its Google visits, while hundreds of its blog posts bring almost none.
- **No thin pages at scale.** Templated pages with a few dozen words and no unique answer bring nothing. Merge or improve a page with no clicks in 90 days; never copy it.
- **Prune what Google ignores.** Merge and redirect pages with zero impressions for 90 days or still not indexed after 60, so the crawl goes to pages that earn.
- **Link the money pages from everywhere.** New comparison and pricing pages get links from related guides on day one, and the best converting ones sit in the footer.
- **Correct what AI gets wrong about you.** Answers repeat stale facts for months. State the right fact plainly where answers look: the cited page, the pricing Markdown, llms.txt and the FAQ.
- **Keep a Markdown pricing page and llms.txt current.** Assistants that quote them get your prices right.
- **Named is not picked.** Count how often AI answers pick you first, not only how often they name you. A Google #1 can still be absent from every AI answer to the same question.
- **Check that AI crawlers get in.** Fetch your pages with each AI search bot's user agent. A CDN rule or a JavaScript-only page can hide a site that robots.txt allows. Confirm a block in the CDN logs, because some CDNs reject a copied user agent but admit the real bot.
- **Find where AI reads about your competitors.** Answers pick the tool that list articles, forum threads and review profiles name. Log the sources that leave you out, and fix stale facts on profiles you own.
- **Ask a coding agent, too.** If developers install your product, test whether an agent recommends it, then have it install the product from your docs alone in a clean project.
- **Build the tool when the results are tools.** When the top results are calculators, generators or templates, build a working widget in the page, not an article about one.
- **Cover the questions around a decision.** AI search runs several searches behind one question: use cases, pricing, integrations, limits, alternatives.
- **Shape passages for AI answers.** Read the passage an AI answer quotes and give ours the same shape, 40 to 60 words that stand alone, under the matching question heading.
- **Open with who, what and why.** The first two sentences say who the page is for, the problem it solves and why it is the better pick.
- **Structured data.** FAQPage, SoftwareApplication and dateModified kept current; ItemList on best-of and alternatives pages.
- **Cut low-trust claims.** Anything without a source or our own data goes.
- **Honest self-listing.** On best-of and alternatives pages, our product is one entry with who should pick something else, its real price and limits, and a "How we picked" section. Never first by default.
- **Score against who ranks, and stop at stuffing.** 85 or more against the top 3 to 5 pages, or it does not ship.

## Running it

- **One page per run, back to back.** Small, measurable changes beat big rewrites.
- **The agent merges its own PR** after CI and one round of bot review, through a merge tool that watches production and reverts on a regression.
- **Plain files as memory.** A report log, a ledger, a queue and a style guide are enough.
- **Track AI referrals before tracking hundreds of prompts.** If assistants send few visits, 30 buyer questions a week are plenty.
- **Ask new users how they found you.** If it was an AI assistant, ask for the prompt. Those prompts are the best keyword research there is.
