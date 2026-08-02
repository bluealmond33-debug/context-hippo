# AGENTS.md — Shared rules for humans and AI

## Start gate — kickoff interview
If the `Status:` line at the top of `_system/KICKOFF_INTERVIEW.md` says `pending`, propose the kickoff interview to the team lead before handling any other request, and run it by that file's rules. When finished, set the status to `done (YYYY-MM-DD)`. If the lead defers, don't push — remind once per new session.

## Working language
The template ships in English. The kickoff interview asks for the team's working language and records it in `_system/KICKOFF_INTERVIEW.md`. Hold all conversation and write all generated notes and summaries in that language; keep file names, folder structure, and status keywords (`pending` / `done`) in English.

## Read these first
1. `Project Hub/HOME.md`
2. This file (`AGENTS.md`)
3. `_system/CURRENT_STATE.md`
4. `_system/DECISION_LOG.md`
5. Documents in the folders directly relevant to the request

## Context management — Inbox first, AI organizes
- **Preferred flow: Inbox first.** Humans drop unsorted material into `00 Inbox/` and AI digests it into the numbered folders. Members may also record evidence directly in the open folders — `00 Inbox/`, `01 Meetings/`, `03 Research/`, `04 Worklogs/`, `06 Team/`, `07 Outputs/` (not their `README.md` files).
- Everything else — `_system/`, `02 Decisions/`, `05 Tasks/`, the guides, the folder structure itself — is curated by the integrator and AI under owner oversight. The access map, who counts as an owner, and the operating modes live in `_system/GOVERNANCE.md`.
- **AI confirms with the branch's human before pushing.** Especially after digesting new Inbox material: ask "I organized it — push?" and only then push.

## Inbox processing — all four steps, one commit
An item counts as "organized" only when ALL of the following are done. If any is missing, it is not organized:

1. **Digest** — a readable `.md` summary exists in the destination folder (01–07).
2. **Original moved** — the original is moved (not deleted) to the destination folder's `_raw/` (`_system/RULES.md`). It does not stay in `00 Inbox/_raw/`.
3. **Link** — the origin link at the top of the digest points to the **final location** (the destination folder's `_raw/`). No link may keep pointing into `00 Inbox`.
4. **Inbox emptied** — the item is removed from `00 Inbox`, and its `INTAKE_INDEX.md` row is set to `classified` with the final location. If it is a duplicate (original/digest already elsewhere), delete only the Inbox copy.

> ⚠️ **`00 Inbox` does not empty itself.** Moving and emptying is the organizer's job and happens **in the same commit** as the digest. If anything other than `README.md`, `INTAKE_INDEX.md`, and an empty `_raw/` remains in `00 Inbox` before commit, processing is not finished.

## Working rules
- Never invent unverified facts, decisions, or numbers. If unsure, leave it as an open item or question in `_system/CURRENT_STATE.md`.
- Never delete PDF/PPT/Word/recording originals. Keep originals in `_raw/` with the digest beside them (details: `_system/RULES.md`).
- Log your own work in `04 Worklogs/` before and after working.
- Member branches stay inside the open folders; the integrator changes everything else (`_system/GOVERNANCE.md`).
- Anything AI produces — text, code, summaries — ships with its sources and assumptions, left for a human to review.

## AI prototype work
When handing implementation to AI, have it read this repository first, then write or implement Claude Code / Claude Design prompts grounded in the current goal, decisions, and constraints.

## Priority
Direct human instructions > shared rules in this file > AI defaults
