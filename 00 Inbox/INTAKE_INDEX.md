# INTAKE_INDEX — Inbox ledger

> `00 Inbox/` is not a temporary trash can. It is a **triage queue**. Even after items move on, Git history and the originals remain.

| Received | Item | Status | Original path | Digest/destination | Owner | Notes |
|---|---|---|---|---|---|---|
| YYYY-MM-DD | [item name] | untriaged | `_raw/...` | - | [id] | - |

## Statuses

- `untriaged`: not yet sorted
- `classified`: moved to a `01–07` folder with `git mv`; the row records the final location
- `hold`: parked; the reason and next review date go in Notes
- `archived`: no longer active context, kept in `90 Archive/`

## Principles

1. When material arrives, put the original in `00 Inbox/_raw/` first and add a row here.
2. File by moving with `git mv` — never by deleting. Record rules: `_system/RULES.md`; the four steps: `AGENTS.md` → "Inbox processing".
3. An empty active list in `00 Inbox/` means **processing is done** — not that material disappeared.
