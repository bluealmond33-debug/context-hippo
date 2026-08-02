# Context Hippo 🦛

<p align="center">
  <img src="assets/context-hippo-hero.png" alt="Context Hippo mark — a black hippo with its mouth wide open" width="380" />
</p>

<p align="center"><b>English</b> · <a href="README.ko.md">한국어</a></p>

A GitHub + AI team context template. It takes your team's scattered chats, meetings, links, and documents and **digests them into shared context** that humans and AI read together. Everything is plain Markdown — open it in any editor, including Obsidian.

Context Hippo is not a service that processes everything automatically. Instead, it defines where raw material goes, what gets digested into Markdown, and what becomes official decisions and current state. Humans and AI read the same rules and work from the same project context.

## 10-minute quickstart

1. Click **Use this template**, make your team repository **private**, and clone it.
2. Open the folder in an AI coding tool like **Claude Code** or **Codex**. The start gate in `AGENTS.md` proposes the **kickoff interview** by itself — it asks your team's working language, then fills the official docs for you. Answer the required questions; anything you skip becomes an open question, not a blocker.
3. Drop one file into `00 Inbox/` — a meeting transcript, a PDF, a link dump — and say: *"Process the inbox."*
4. The AI digests it into the numbered folders, keeps the original in `_raw/`, and asks before pushing. Merge the PR — your first shared context is on `main`.

No AI at hand? Follow `Project Hub/ONBOARDING.md` and fill the bracketed placeholders yourself. Context Hippo also works as a plain Obsidian vault — but its biggest wins come from an AI reading and organizing the context alongside you.

## How it works

1. **Capture** — anything unsorted (transcripts, links, files, notes) lands in `00 Inbox/`; originals are kept in `_raw/`.
2. **Digest** — a human or AI turns it into a readable Markdown note in the right folder, always pointing back to the original.
3. **Decide** — confirmed choices go to `02 Decisions/` and `_system/DECISION_LOG.md`; work in progress and blockers to `_system/CURRENT_STATE.md`.
4. **Reuse** — the next person or AI starts at `Project Hub/HOME.md` and picks up the goal, decisions, and next actions in minutes.

## Team setup

- **Keep the team repository private.** Contact handles, meeting notes, and unconfirmed ideas accumulate here; go public only after the project ends and sensitive content has been scrubbed.
- Follow `Project Hub/ONBOARDING.md`: the lead prepares the repo and runs the kickoff interview, members join via onboarding PRs, and the first meeting locks in the team agreements.
- Members work on `member/<name>-<task>` branches; the integrator reviews PRs and merges to `main`. Who may change what: `_system/GOVERNANCE.md`.

## Structure

```text
AGENTS.md            # Shared rules for AI and humans + kickoff start gate
CLAUDE.md            # Entry point for Claude Code (imports AGENTS.md)
Project Hub/         # HOME.md dashboard, repo map, ONBOARDING and TEAM-GUIDE
_system/             # Current state, decisions, team, glossary, rules — the official baseline
00 Inbox/            # Unsorted raw material and the intake ledger
01 Meetings/         # Meeting notes
02 Decisions/        # Confirmed ADRs/decisions
03 Research/         # Research and Markdown digests of PDF/PPT/Word files
04 Worklogs/         # Personal work logs
05 Tasks/            # Official to-dos
06 Team/             # Per-member responsibilities and AI prompts
07 Outputs/          # Deliverables: plans, demos, presentations
90 Archive/          # Closed work
99 Templates/        # Forms for meetings, decisions, research
```

## Ask your AI like this

```text
Read this repository and pick up the current project context.
Reading order: Project Hub/HOME.md → AGENTS.md → _system/CURRENT_STATE.md →
_system/DECISION_LOG.md → the evidence documents relevant to my request.

For new material, keep the original and digest it into Markdown.
For anything confirmed, propose updates to the decision log and current state.
For anything undecided, don't guess — leave it as a question.
```

## NotebookLM briefings

Context Hippo does not sync to NotebookLM automatically. It helps you build a reviewed **handoff package** a human uploads — one source with the current decisions and changes, ready-to-copy prompts included. Guide: [`06 Team/NOTEBOOKLM-HANDOFF.md`](06%20Team/NOTEBOOKLM-HANDOFF.md) · Template: [`99 Templates/notebooklm-handoff.md`](99%20Templates/notebooklm-handoff.md).

## Originals stay next to their digests

PDF/PPT/Word files and recordings live in each folder's `_raw/`, with the extracted Markdown right beside them and a `> Origin:` first line. Details: `_system/RULES.md`.

## Governance

The template starts in **single-writer mode**: CI gives signals; reviews and required checks are opt-in for team mode. The access map — which folders members may change directly, and what stays integrator-only — and both modes live in `_system/GOVERNANCE.md`.

## Contributing

Using the template for your team? You never need [CONTRIBUTING.md](CONTRIBUTING.md). Improving the template itself? Start there.

## License

[MIT](LICENSE)
