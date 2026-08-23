# Context Hippo 🦛

<p align="center">
  <img src="assets/context-hippo-hero.png" alt="입을 크게 벌린 검은 하마 — Context Hippo 마크" width="380" />
</p>

<p align="center"><a href="README.md">English</a> · <b>한국어</b></p>

GitHub + AI 팀 컨텍스트 템플릿입니다. 팀의 흩어진 대화·회의·링크·문서를 받아, 사람과 AI가 함께 읽는 **공유 맥락으로 소화합니다**. 모든 것이 순수 Markdown이라 어떤 에디터로도 열 수 있습니다 — Obsidian 포함.

Context Hippo는 자동으로 모든 자료를 처리하는 서비스가 아닙니다. 대신 원본을 어디에 넣고, 무엇을 Markdown으로 정리하며, 어떤 내용을 공식 결정과 현재 상태로 남길지 정합니다. 사람과 AI는 그 규칙을 함께 읽고 같은 프로젝트 맥락에서 작업합니다.

> 이 문서는 한국어 안내판입니다. 저장소의 기준 문서는 영어(`README.md` 및 각 폴더 문서)이며, 내용이 다르면 영어판이 우선합니다. 킥오프 인터뷰에서 작업 언어로 한국어를 선택하면 AI가 만드는 노트·요약은 모두 한국어로 작성됩니다.

## 10분 퀵스타트

1. **Use this template**을 눌러 팀 저장소를 **Private**으로 만들고 클론합니다.
2. 폴더를 **Claude Code**나 **Codex** 같은 AI 코딩 도구로 엽니다. `AGENTS.md`의 시작 게이트가 **킥오프 인터뷰**를 알아서 제안합니다 — 먼저 팀의 작업 언어를 묻고, 그다음 공식 문서를 대신 채워 줍니다. 필수 질문만 답하면 되고, 건너뛴 항목은 막힘이 아니라 열린 질문으로 남습니다.
3. 파일 하나를 `00 Inbox/`에 넣습니다 — 회의 전사, PDF, 링크 모음 무엇이든 — 그리고 말합니다: *"인박스 정리해줘."*
4. AI가 번호 폴더로 소화하고, 원본을 `_raw/`에 보관하고, 푸시 전에 물어봅니다. PR을 머지하면 — 첫 공유 맥락이 `main`에 올라갑니다.

AI가 없다면 `Project Hub/ONBOARDING.md`를 따라 대괄호 자리를 직접 채우세요. Obsidian 볼트로만 써도 되지만, 진짜 가치는 AI가 맥락을 함께 읽고 정리해 줄 때 나옵니다.

## 작동 방식

1. **Capture** — 아직 정리되지 않은 것(전사·링크·파일·메모)은 `00 Inbox/`로; 원본은 `_raw/`에 보관합니다.
2. **Digest** — 사람 또는 AI가 알맞은 폴더에 읽을 수 있는 Markdown 노트로 정리하고, 항상 원본 위치를 가리킵니다.
3. **Decide** — 확정된 선택은 `02 Decisions/`와 `_system/DECISION_LOG.md`에, 진행 중인 일과 막힌 일은 `_system/CURRENT_STATE.md`에 남깁니다.
4. **Reuse** — 다음 사람과 AI는 `Project Hub/HOME.md`부터 읽고, 몇 분 안에 목표·결정·다음 행동을 이어받습니다.

## 팀 설정

- **팀 저장소는 반드시 Private으로 운영하세요.** 연락처·회의록·확정 전 아이디어가 쌓이는 공간입니다. 공개는 프로젝트 종료 후 민감 정보를 정리한 뒤 결정하세요.
- `Project Hub/ONBOARDING.md` 순서대로: 팀장이 저장소를 준비하고 킥오프 인터뷰를 진행하고, 팀원들이 온보딩 PR로 합류하고, 첫 회의에서 팀 규범을 확정합니다.
- 팀원은 `member/<이름>-<작업>` 브랜치에서 작업하고, 통합 책임자가 PR을 검토해 `main`에 반영합니다. 누가 무엇을 바꿀 수 있는지: `_system/GOVERNANCE.md`.

## 구조

```text
AGENTS.md            # AI/사람 공통 작업 규칙 + 킥오프 시작 게이트
CLAUDE.md            # Claude Code용 진입점 (AGENTS.md를 임포트)
Project Hub/         # HOME.md 대시보드, 저장소 지도, ONBOARDING·TEAM-GUIDE
_system/             # 현재 상태·결정·팀·용어·규칙 — 공식 기준점
00 Inbox/            # 아직 정리하지 않은 원본과 접수 대장
01 Meetings/         # 회의록
02 Decisions/        # 확정된 ADR/결정
03 Research/         # 조사와 PDF/PPT/Word의 Markdown 정리본
04 Worklogs/         # 개인 작업 기록
05 Tasks/            # 공식 할 일
06 Team/             # 팀원별 담당과 AI 프롬프트
07 Outputs/          # 기획서·데모·발표 등 산출물
90 Archive/          # 종료된 작업
99 Templates/        # 회의록·결정·리서치 양식
```

## AI에게 이렇게 요청하세요

```text
이 저장소를 읽고 현재 프로젝트 맥락을 파악해줘.
읽는 순서는 Project Hub/HOME.md → AGENTS.md → _system/CURRENT_STATE.md →
_system/DECISION_LOG.md → 요청과 직접 관련 있는 근거 문서야.

새 자료는 원본을 보관한 채 Markdown으로 정리하고,
확정된 내용은 결정 로그와 현재 상태에 반영할 항목을 제안해줘.
결정되지 않은 내용은 추측하지 말고 질문으로 남겨줘.
```

## NotebookLM 브리핑

Context Hippo는 NotebookLM으로 자동 동기화하지 않습니다. 대신 사람이 검토 후 업로드하는 **Handoff 패키지**를 만들도록 돕습니다 — 현재 결정과 변경을 담은 소스 하나에, 바로 복사할 프롬프트까지 포함됩니다. 가이드: [`06 Team/NOTEBOOKLM-HANDOFF.md`](06%20Team/NOTEBOOKLM-HANDOFF.md) · 양식: [`99 Templates/notebooklm-handoff.md`](99%20Templates/notebooklm-handoff.md).

## 원본은 정리본 옆에 둡니다

PDF·PPT·Word 파일과 녹음은 각 폴더의 `_raw/`에 두고, 추출한 Markdown을 바로 옆에, 첫 줄에는 `> Origin:`으로 원본 경로를 적습니다. 자세한 규칙: `_system/RULES.md`.

## 거버넌스

이 템플릿은 **단독 작성자 모드**로 시작합니다: CI는 신호를 주고, review·required check는 팀 모드에서 선택적으로 켭니다. 접근 맵 — 팀원이 직접 바꿀 수 있는 폴더와 통합자 전용 영역 — 과 두 모드는 `_system/GOVERNANCE.md`에 있습니다.

## 기여하기

팀 프로젝트에 템플릿을 쓰는 중이라면 [CONTRIBUTING.md](CONTRIBUTING.md)는 필요 없습니다. 템플릿 자체를 개선하고 싶다면 거기서 시작하세요.

## License

[MIT](LICENSE)
