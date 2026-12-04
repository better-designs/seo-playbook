# Reporting

Three posts reach Slack without anyone asking. Each opens with a state emoji and the answer in bold, then short lines.

| Post | When | What it shows |
|---|---|---|
| Daily | Every day after the morning Search Console read | Clicks, impressions and sign-ups, each with its change in brackets and a green or red dot; then a linked list of the pages shipped the day before |
| Weekly | Monday morning | The week's clicks and position against the week before, the pages that moved most, and how many AI answers name us |
| Monthly | The 3rd of each month | The month against the month before, the best new pages, and what the loop will focus on |

Each run also appends a short report to `reports.md`: the page, what changed, the content score before and after, the PR and its state, and what moved for pages changed 7 or more days ago.

## Setup notes

- Post through a Slack bot that is a member of the channel, with an incoming webhook as the fallback. When the bot cannot reach its channel, the post goes through the webhook instead of failing in silence.
- Log every send with its status, so a failed post shows up in the log and not only as a missing message.
