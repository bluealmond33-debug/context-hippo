# TEAM GUIDE — Using this without knowing Git

> Just joined? Follow **step 2 — Members join** in `Project Hub/ONBOARDING.md`. This document is the everyday manual you keep using afterwards.

## Adding material
- Anything unsorted — links, photos, PDFs, PPTs, meeting transcripts — goes into `00 Inbox/`.
- Ask the AI: "Keep the original and digest this into Markdown."

## Publishing your work
1. Create a `member/<name>-<task>` branch.
2. Meeting notes go to `01 Meetings/`, research to `03 Research/`, personal notes to `04 Worklogs/`, deliverables to `07 Outputs/`.
3. Write commit messages that say what you did and where the original lives.
4. Open a PR and request integration — the integrator reviews and merges (`_system/GOVERNANCE.md`).

## Files you must not edit directly
Everything outside the open folders — `00 Inbox/`, `01 Meetings/`, `03 Research/`, `04 Worklogs/`, `06 Team/`, `07 Outputs/` (their `README.md` files excluded) — is the team's official baseline: `_system/`, decisions, tasks, and the guides. If a change is needed there, explain why in a PR and request integration. Full access map: `_system/GOVERNANCE.md`.

## What you can ask the AI
- "What has been done so far?" → answers from `CURRENT_STATE`, recent meeting notes, and worklogs.
- "Why did we go this direction?" → answers from the decision log and ADRs.
- "Write a Claude Design prompt for this prototype." → it reads current state and decisions first.
