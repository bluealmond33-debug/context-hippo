# NotebookLM Handoff — turn GitHub context into a team briefing you can query

> 한국어판: [NOTEBOOKLM-HANDOFF.ko.md](NOTEBOOKLM-HANDOFF.ko.md)

## What Context Hippo does and doesn't do

Context Hippo helps you distill your GitHub/Obsidian material into **one canonical source for NotebookLM**. It does not auto-connect a GitHub repository to NotebookLM or auto-upload changes.

The distinction matters. Uploading the whole repository — raw transcripts, stale drafts and all — blurs NotebookLM's answers and risks uploading something sensitive by mistake.

## The 3-minute workflow

1. Copy `99 Templates/notebooklm-handoff.md` (Korean teams: `notebooklm-handoff.ko.md`).
2. Save it as `07 Outputs/YYYY-MM-DD-notebooklm-handoff.md`.
3. Fill it from `_system/CURRENT_STATE.md`, `_system/DECISION_LOG.md`, and only the evidence directly tied to recent changes.
4. Record the baseline commit, what is included, and what you excluded.
5. Upload exactly one Markdown or PDF to NotebookLM — after it passes the pre-upload checklist.
6. Copy the prompt that matches your goal from the **"Ready-to-use NotebookLM questions"** section inside the document.

## How do I know which prompts exist?

Prompts are not hidden in a separate document. **Every handoff package ships with four purpose-built questions inside it.**

| You want | Pick this question in the package |
|---|---|
| This week's team announcement | `Team briefing` |
| A slide draft for a presentation | `Presentation slides` |
| Explaining the project to a new member | `Onboarding / Q&A` |
| A list of what's still undecided | `Decision review` |

Nobody has to memorize this guide before opening NotebookLM. Section 6 of the uploaded file is all they need — that is the most discoverable UX.

## Choosing safe sources

### Good to include
- Current state, confirmed ADRs, the latest team agreements
- Results actually verified in a deploy or demo
- A summary of recent changes with links to the originals

### Excluded by default
- Full originals from `*_raw/`, duplicate transcripts, abandoned drafts
- Tokens, keys, account details, personal data, customer data
- Outdated goals, unverified numbers, descriptions that could read as real integrations

## Recommended cadence

- **For slides:** a short package with only the recent decisions and the evidence the talk needs
- **For team Q&A:** a fuller package including background, decisions, and open items
- **When to refresh:** only when a significant decision, the demo status, or a release changes
- **Tracking:** record the baseline commit at the top of the package; the next package compares only changes after that commit

NotebookLM's generation limits and sharing permissions follow your NotebookLM account settings. A Context Hippo package makes the content easy to organize and review — it does not generate, upload, or share on NotebookLM's behalf.
