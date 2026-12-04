# How it works

## The loop

Cron starts a run every 10 minutes. A lock file makes sure only one run of each lane is alive, so in practice the next run starts a few minutes after the last one ends. A run that hangs is killed after 3 hours.

```
*/10 * * * *   scripts/run.sh            # main lane
5-59/10 * * * * scripts/run-variants.sh  # gap lane, 5 minutes later
```

Each script pulls the latest prompt, then runs:

```
flock -n run.lock timeout 3h claude -p "$(cat prompts/main-lane.md)" --model <model> --dangerously-skip-permissions
```

The server is a small Linux VPS with 4 GB of memory. Two lanes plus a few interactive sessions fit, but a full local typecheck does not, so CI runs on GitHub.

## One run, step by step

1. **Read the data.** Search Console flags for the last 28 days, Google Analytics for the same window, the ledger and the last reports.
2. **Pick one page**, in a fixed order:
   1. an earlier edit that slipped at its 7, 14 or 30 day check;
   2. a page that is falling (after checking Google's Search Status Dashboard for an update on those dates);
   3. two of our pages splitting one query, which get merged;
   4. a page at positions 4 to 15 with 100+ impressions;
   5. a page with many impressions and no clicks;
   6. a long question (8+ words) people search and we half answer;
   7. otherwise a new page from the gap queue, the keyword catalog or the competitor keyword gap.
3. **Write.** Check today's facts on vendor pages, read the house style and the top 3 results, add what they lack, and score the page against them.
4. **Ship.** A branch and a pull request, CI on GitHub, one round of bot review fixes, then a merge through a tool that watches production and reverts on a regression.
5. **Log.** A ledger row with the baseline, and a short report.

## Memory

The agent starts every run with no memory. Four plain files give it one:

| File | What it holds | Who writes it |
|---|---|---|
| `reports.md` | One short report per run, newest last | Every run |
| `edits.tsv` | Page, PR, target query, baseline clicks, impressions and position, then results at 7, 14, 30 days | Every run that ships; the checkpoint columns later |
| `gap-queue.tsv` | Keywords to place: status, kind (new page or variant), volume, difficulty, cluster, target page, PR | Both lanes, behind `flock gap-queue.lock` |
| `style.md` | The house style, written once from our best pages | The first run that needs it |

A page changed in the last 30 days is locked while its edit is measured. The lock ends early if the page slips.

## Two lanes, one queue

The main lane takes new-page rows from the queue first. The gap lane takes variant rows: a keyword that belongs on a page we already have, added as a question heading, a section or an FAQ entry. A row stuck in "doing" for more than 4 hours counts as free again. When a variant has no page that fits, the gap lane turns it into a new-page row for the main lane.

## Guard rails

- Never ask a question; ship or skip with a reason in the report.
- Protect the three pages with the most clicks: change them only when they fall, and never change their URL.
- Skip any page with an open PR or an edit in the last 3 days.
- Paid keyword calls carry a cost cap per call.
- Never invent a number. When a source does not return it, the page says so.
- Never query the production database directly.

## When things break

| Symptom | Cause we hit | Fix |
|---|---|---|
| Every run ends in seconds with a limit message | The login hit its weekly usage limit | Switch the scripts to a login with room; unset any old token in the script |
| `claude: No such file or directory` | A failed auto-update removed the binary from the path cron uses | Put the real install path first in the script's `PATH` |
| PRs open but never merge | The merge job on another machine skipped PRs whose worktree lives on this server | The run merges its own PR after checks pass |
| A good change got reverted | The post-merge watch's DNS probe timed out from the server | Re-land it; make the probe retry |
| The daily Slack post stopped | The bot was not a member of the new channel | Fall back to the webhook when the bot cannot reach its channel |
