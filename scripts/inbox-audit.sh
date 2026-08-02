#!/usr/bin/env bash
# Read-only. Flags Inbox neglect and a stale CURRENT_STATE. Never modifies anything.
# Thresholds: INBOX_MAX_AGE_DAYS (default 7), STATE_MAX_AGE_DAYS (default 14).
# Documented in _system/GOVERNANCE.md → "Branch lifecycle and the weekly audit".
set -euo pipefail

inbox_max_days="${INBOX_MAX_AGE_DAYS:-7}"
state_max_days="${STATE_MAX_AGE_DAYS:-14}"
now="$(date +%s)"
warned=0

printf '## Inbox hygiene\n\n'

# The template itself (and fresh instances) stay quiet until kickoff is done.
if head -5 "_system/KICKOFF_INTERVIEW.md" | grep -q 'Status: pending'; then
  printf 'Kickoff interview still pending — hygiene checks stay silent until the project starts.\n'
  exit 0
fi

# Tracked files in 00 Inbox/ other than the permanent skeleton.
# Age comes from git history, not filesystem mtimes (CI checkouts reset those).
while IFS= read -r -d '' f; do
  case "$f" in
    "00 Inbox/README.md"|"00 Inbox/INTAKE_INDEX.md"|"00 Inbox/_raw/.gitkeep") continue ;;
  esac
  last="$(git log -1 --format=%ct -- "$f")"
  age=$(( (now - last) / 86400 ))
  if [ "$age" -ge "$inbox_max_days" ]; then
    printf -- '- ⚠️ `%s` has sat in the Inbox for %s days (limit %s). The four steps: `AGENTS.md` → "Inbox processing".\n' "$f" "$age" "$inbox_max_days"
    warned=1
  fi
done < <(git ls-files -z '00 Inbox/')

# CURRENT_STATE staleness — only nag if the repo itself kept moving.
state_ts="$(git log -1 --format=%ct -- '_system/CURRENT_STATE.md')"
repo_ts="$(git log -1 --format=%ct)"
state_age=$(( (now - state_ts) / 86400 ))
if [ "$state_age" -ge "$state_max_days" ] && [ "$repo_ts" -gt "$state_ts" ]; then
  printf -- '- ⚠️ `_system/CURRENT_STATE.md` last updated %s days ago while the repo kept moving (limit %s).\n' "$state_age" "$state_max_days"
  warned=1
fi

[ "$warned" -eq 0 ] && printf 'Inbox empty and CURRENT_STATE fresh — nothing to report.\n'
exit 0
