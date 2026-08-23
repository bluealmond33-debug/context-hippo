# Contributing to Context Hippo

Thanks for wanting to improve Context Hippo! 🦛

> 🇰🇷 **한국어 요약:** 이 문서는 **Context Hippo 템플릿 자체를 개선**하려는 분을 위한 안내입니다. 그냥 팀 프로젝트에 쓰려는 분은 `README.md`의 "시작하기"만 보면 됩니다. 제안은 **이슈**로, 수정은 **fork 후 Pull Request**로 보내 주세요. 무엇을 보내든 **관리자가 검토하고 직접 merge해야만** 반영됩니다 — 자동으로 반영되는 일은 없습니다.

## Two different audiences

There are two ways to interact with this project, and this file is only about the second one:

1. **Using the template** — you want to run a project with it. You don't need this file. Click **Use this template**, make your repo **private**, and follow `README.md` → "Getting started". Changes you make in *your* repo never affect this one.
2. **Improving the template itself** — you want to fix, extend, or refine Context Hippo for everyone. That's what the rest of this document covers.

## How changes get in

**Nothing you send changes this repository automatically.** Contributions flow through review:

1. **Fork** this repository to your own account.
2. Make your change on a branch in *your* fork.
3. Open a **Pull Request** back to this repository.
4. A maintainer reviews it and, if it fits, clicks **Merge**. Until then nothing changes here.

So every contribution is opt-in on the maintainer's side. If you're unsure whether an idea will be accepted, **open an Issue first** to discuss it before writing code.

## What makes a good contribution

- **Keep it template-generic.** This repo ships to strangers. Don't commit real team content, meeting notes, names, contacts, secrets, or anything project-specific. Placeholders like `[project name]` and `{{OWNER_HANDLE}}` are intentional — leave them as placeholders.
- **Respect the bilingual pairing.** The English files are canonical. If you change `README.md`, update `README.ko.md` to match (and likewise for any `*.ko.md` counterpart). If you can only do one language, say so in the PR and a maintainer can help with the other.
- **Don't break the folder contract.** The numbered folders (`00`–`99`), `_system/`, and the "humans upload into `00 Inbox/` only" rule are the core idea. If your change touches that model, explain the reasoning in the PR.
- **Keep empty folders alive.** Git doesn't track empty directories. Every folder that must survive "Use this template" carries a `README.md` or `.gitkeep` — keep it that way.
- **Small, focused PRs.** One idea per PR is much easier to review and merge than a large mixed change.

## Reporting bugs or suggesting ideas

Open an **Issue** describing:

- What you expected vs. what happened (for bugs), or what you'd like and why (for ideas).
- Where in the template it applies (which file/folder).
- Screenshots if it's about the GitHub UI, CI checks, or rendering.

## Questions

If something is unclear, open an Issue with the `question` label. There are no dumb questions — if you were confused, a future user probably will be too, and that's useful signal for improving the docs.

By contributing, you agree that your contributions are licensed under the repository's [MIT License](LICENSE).
