# GOVERNANCE — Who may change what, and how branches move

> Sister document: [RULES.md](RULES.md) — how records are made. The four Inbox steps live in `AGENTS.md` → "Inbox processing".

## 1. Access map — canonical

> This list is the single source. It is mirrored by `scripts/verify-protected-paths.sh` and `.github/workflows/guard-structure.yml` — **if you edit one, edit all three.**

- **Open to everyone** (member branches, and non-owner PRs into `main`): `00 Inbox/`, `01 Meetings/`, `03 Research/`, `04 Worklogs/`, `06 Team/`, `07 Outputs/` — everything inside **except each folder's `README.md`**.
- **Integrator-only: everything else.** That includes every root file (`README.md`, `README.ko.md`, `AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md`, `LICENSE`, dotfiles), `Project Hub/`, `_system/`, `02 Decisions/`, `05 Tasks/`, `90 Archive/`, `99 Templates/`, `.github/`, `scripts/`, `assets/`, and `.obsidian/` — and any new top-level file, automatically.

Deliberate consequences of drawing the line this way:

- `00 Inbox/INTAKE_INDEX.md` is open — members log their own intake.
- All of `06 Team/` is open, including guides that live there. PR review covers misuse; per-file exceptions are not worth their upkeep.
- The **preferred flow is still Inbox-first**: drop material in `00 Inbox/` and let AI digest it. The open folders exist so members can also record evidence directly — meeting notes, research, worklogs, outputs, their own profile.

## 2. Branches and PRs

| Kind | Name | Can do | Cannot do |
|---|---|---|---|
| Member work branch | `member/<name>-<task>` | anything in the open folders | change integrator-only paths |
| Integration branch | `integrate/<scope>-YYYY-MM-DD` | combine PRs, update integrator-only files, resolve conflicts | merge to main without the mode-appropriate verification |
| `main` | official baseline | receive reviewed PRs | direct work outside the agreed integration flow |

1. Members commit evidence and drafts on their work branches.
2. The PR states its scope, sources, and whether it conflicts with existing decisions.
3. The integrator reviews and asks questions where needed.
4. On `integrate/...`, update `CURRENT_STATE`, `DECISION_LOG`, ADRs, and official tasks together.
5. In team mode, the lead approves the final PR into `main`. In the default single-writer mode, the owner verifies the PR scope and CI before merging.

## 3. Operating mode — choose deliberately

The template starts in **single-writer mode**: PRs and CI are used for traceability and verification, but GitHub reviews and required status checks are not configured as hard merge gates. This is intentional: a sole owner cannot approve their own PR.

Before a fork or a transition to multiple writers, the owner must explicitly choose **team mode**. Team mode enables branch protection, Code Owners review, and required CI as described below. Do not describe those controls as active until they are actually configured in GitHub Settings.

## 4. Technical limits (know them precisely)

- **"Did AI or a human make this commit" cannot be distinguished.** Author/committer fields and `Co-Authored-By` trailers are forgeable plain text.
- Enforcement therefore works **by path + authenticated PR author** and, in team mode, approval. The PR author is GitHub-authenticated and cannot be forged.
- **Client-side hooks are not walls** — they don't come along with a clone and are bypassed with `--no-verify`. Real enforcement is server-side on GitHub only.

## 5. Enforcement

Two checks run on every PR into `main`, both mirroring the access map in §1:

- **`protected-paths`** (`scripts/verify-protected-paths.sh`) — *which files* are protected. Branch-based; `integrate/*` passes.
- **`guard-structure`** — *who* may land what on `main`. Author-based; owners pass. Integration-branch PRs are opened by an owner, so they pass both.

The three team-mode gates (server-side once enabled):

1. **Branch protection on `main`** — no direct pushes, PR required, ≥1 approval, "Require review from Code Owners" ON, and the `guard` and `protected-paths` checks marked **required**.
2. **CODEOWNERS** (`.github/CODEOWNERS`) — every path owned by the owner(s), so no main PR merges without owner approval. Replace `{{OWNER_HANDLE}}` with the real handle(s); a wrong handle silently disables the gate.
3. **guard-structure Action** (`.github/workflows/guard-structure.yml`) — if a main PR's author is not in the OWNERS list and the PR leaves the open folders of §1, the check **fails automatically**. It only becomes a wall once marked "required" in branch protection.

> **Plan caveat (measured in practice):** on the **free plan, branch protection on a *private* repository returns 403** ("Upgrade to GitHub Pro or make this repository public"). Your options:
>
> - **Public repository** → branch protection is free. But this template recommends running team repos private; going public means every sensitive detail must live in gitignored `*.local.md` files and the team accepts the exposure.
> - **Private repository + GitHub Pro** (paid) → the full enforcement below works.
> - **Private repository + free plan → CI signal mode (the default fallback):** both checks still run on every main PR and paint a red ❌ on violations. Merging isn't physically blocked, but ignoring a red check is a rule break the whole team can see — with attentive owners on a small team, that is real deterrence. In this mode CODEOWNERS only auto-requests review; it cannot require it.

```bash
# main protection: PR required + 1 approval + Code Owners review + required checks + no direct pushes
gh api -X PUT "repos/{{OWNER_HANDLE}}/{{REPO}}/branches/main/protection" \
  -H "Accept: application/vnd.github+json" \
  -f 'required_status_checks[strict]=true' \
  -f 'required_status_checks[checks][][context]=guard' \
  -f 'required_status_checks[checks][][context]=protected-paths' \
  -F 'enforce_admins=false' \
  -F 'required_pull_request_reviews[required_approving_review_count]=1' \
  -F 'required_pull_request_reviews[require_code_owner_reviews]=true' \
  -F 'restrictions=null'
# (Confirm both context names in the Checks tab after the Actions have run once.)
```

> ⚠️ **You cannot approve your own PR.** With a single owner, keep the default single-writer mode and self-verify PR scope and CI before merging. For team mode, use at least two owners who can approve each other; `enforce_admins=false` is an emergency bypass, not a routine workflow.

## 6. Branch lifecycle and the weekly audit

Work branches are not left unattended forever — but branches with unique commits are never auto-deleted or force-reset either. The order is always **audit → confirm with the owner → selectively integrate/archive → clean up**.

| State | Criteria | Next action |
|---|---|---|
| active | being worked on, or has an open PR | owner keeps working / updates the PR |
| review | unique commits ahead of `main`, no PR | within 7 days the owner picks: PR, archive, or drop |
| stale | no updates for 14+ days and behind main | the audit reports it; confirm with the owner |
| cleanable | 0 ahead of `main` | deletion candidate after checking external references |
| archived | review concluded keep-only | tag `archive/<original branch>`, then the branch may be deleted |

**Reusing a personal branch** — only after your PR has merged to main:

```bash
git fetch origin
git switch member/<name>-<task>
git status --short  # must be empty
git reset --hard origin/main
git push --force-with-lease origin member/<name>-<task>
```

Never run this while you have work not yet in a PR, and never force-push someone else's branch.

**The weekly audit** (`.github/workflows/branch-audit.yml`) posts a read-only report to the "Weekly audit report" issue: per-branch ahead/behind and staleness (14 days), plus **Inbox hygiene** — items sitting in `00 Inbox/` for 7+ days, and a `_system/CURRENT_STATE.md` that stopped moving while the repo didn't (14 days). Thresholds are env-overridable (`INBOX_MAX_AGE_DAYS`, `STATE_MAX_AGE_DAYS`). It never auto-deletes or auto-resets — automation that destroys unique work requires an explicit decision by the owner and the lead.

## 7. Reverting

Everything is reversible: `gh api -X DELETE "repos/{{OWNER_HANDLE}}/{{REPO}}/branches/main/protection"` lifts protection; deleting the CODEOWNERS/workflow files restores the previous state.
