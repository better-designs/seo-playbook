---
name: ga4-spikes
description: Explain traffic spikes and pick pages by sign-ups using Google Analytics. Use every run alongside Search Console.
---

1. `seo analytics latest`: 28 days of sessions and sign-ups per landing page, plus `spikes`.
2. For each spike day: top sources, browsers and landing pages. Tie it to what shipped that day or the day before. Say so when nothing shipped.
3. Count AI assistant sessions and report the share. Since 13 May 2026 GA4 gives recognised assistants (ChatGPT, Gemini, Claude, Copilot, DeepSeek, Grok) the session medium `ai-assistant` and the channel AI Assistant. Sum that medium per source, then add assistant hosts that still arrive as `referral` or `(not set)`: Google's list is not public and a `utm_source` with no medium skips the channel. Never count AI traffic from the Referral channel alone. AI Overviews and AI Mode clicks stay in Organic Search, and app clicks with no referrer stay in Direct, so the total is a floor.
4. When choosing between pages with the same problem, pick the one with sign-ups.
