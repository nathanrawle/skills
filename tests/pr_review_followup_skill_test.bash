#!/usr/bin/env bash

skill_fixture() {
  local skill_root="$TEST_TMPDIR/skill"
  mkdir -p "$skill_root/scripts" "$TEST_TMPDIR/bin"
  cp "$REPO_ROOT/skills/ccr-followup-session/scripts/pr-review-state.sh" \
    "$skill_root/scripts/"
  printf '%s\n' "$skill_root"
}

test_pr_review_state_reports_only_compact_current_head_state() {
  local skill_root output bot_login cutoff
  skill_root="$(skill_fixture)"
  cat >"$TEST_TMPDIR/bin/gh" <<'EOF'
#!/usr/bin/env bash
printf '%s\n' "$*" >>"$TRACE"
case "$*" in
  'pr view 17 '*) printf 'abc123\tfalse\tOPEN\thttps://example.test/pull/17\n' ;;
  *'issues/comments/99/reactions'*) printf 'eyes\n' ;;
  *'pulls/17/reviews'*)
    jq -r "${!#}" <<JSON
[
  {"user":{"login":"$EXPECTED_BOT"},"commit_id":"abc123","submitted_at":"2026-09-27T10:01:00Z","state":"COMMENTED","html_url":"https://example.test/review/1"},
  {"user":{"login":"${EXPECTED_BOT}[bot]"},"commit_id":"abc123","submitted_at":"2026-09-27T10:02:00Z","state":"APPROVED","html_url":"https://example.test/review/2"},
  {"user":{"login":"${EXPECTED_BOT}-other"},"commit_id":"abc123","submitted_at":"2026-09-27T10:03:00Z","state":"COMMENTED","html_url":"https://example.test/review/wrong-author"},
  {"user":{"login":"$EXPECTED_BOT"},"commit_id":"abc123","submitted_at":"2026-09-27T09:59:00Z","state":"COMMENTED","html_url":"https://example.test/review/stale"},
  {"user":{"login":"${EXPECTED_BOT}[bot]"},"commit_id":"old456","submitted_at":"2026-09-27T10:04:00Z","state":"COMMENTED","html_url":"https://example.test/review/wrong-head"}
]
JSON
    ;;
  *'issues/17/comments?since='*)
    jq -r "${!#}" <<JSON
[
  {"id": 70, "user": {"login": "$EXPECTED_BOT"}, "created_at": "2026-09-27T09:59:59Z", "updated_at": "2026-09-27T10:01:00Z", "html_url": "https://example.test/comment/70"},
  {"id": 71, "user": {"login": "$EXPECTED_BOT"}, "created_at": "2026-09-27T10:00:00Z", "html_url": "https://example.test/comment/71"},
  {"id": 72, "user": {"login": "$EXPECTED_BOT[bot]"}, "created_at": "2026-09-27T10:02:00Z", "html_url": "https://example.test/comment/72"},
  {"id": 73, "user": {"login": "other-reviewer"}, "created_at": "2026-09-27T10:02:00Z", "html_url": "https://example.test/comment/73"}
]
JSON
    ;;
  *) printf 'unexpected gh invocation: %s\n' "$*" >&2; exit 1 ;;
esac
EOF
  chmod +x "$TEST_TMPDIR/bin/gh"
  for bot_login in chatgpt-codex-connector 'chatgpt-codex-connector[bot]' custom-reviewer; do
    case "$bot_login" in
      chatgpt-codex-connector) cutoff=2026-09-27T10:00:00Z ;;
      'chatgpt-codex-connector[bot]') cutoff=2026-09-27T09:59:59.5Z ;;
      custom-reviewer) cutoff=2026-09-27T04:30:00-05:30 ;;
    esac
    output="$(TRACE="$TEST_TMPDIR/trace" EXPECTED_BOT="${bot_login%\[bot\]}" \
      PATH="$TEST_TMPDIR/bin:$PATH" \
      "$skill_root/scripts/pr-review-state.sh" --pr 17 --bot "$bot_login" \
      --since "$cutoff" --reaction-target comment --comment-id 99)"
    assert_eq $'pr\t17
head\tabc123
draft\tfalse
state\tOPEN
url\thttps://example.test/pull/17
target\tcomment
comment-id\t99
reaction\teyes
review\tCOMMENTED\tabc123\t2026-09-27T10:01:00Z\thttps://example.test/review/1
review\tAPPROVED\tabc123\t2026-09-27T10:02:00Z\thttps://example.test/review/2
comment\t71\t2026-09-27T10:00:00Z\thttps://example.test/comment/71
comment\t72\t2026-09-27T10:02:00Z\thttps://example.test/comment/72' \
      "$output"
  done
  grep -q 'issues/comments/99/reactions' "$TEST_TMPDIR/trace" || fail 'comment reaction target not queried'
  grep -q 'issues/17/comments?since=2026-09-27T10:00:00Z' "$TEST_TMPDIR/trace" ||
    fail 'comments were not bounded by request time'
}

test_pr_review_state_rejects_malformed_bot_logins() {
  local skill_root bot_login status
  skill_root="$(skill_fixture)"
  for bot_login in '[bot]' 'reviewer[bot][bot]' 'reviewer[other]' 'reviewer[bot]extra'; do
    status=0
    "$skill_root/scripts/pr-review-state.sh" --pr 17 --bot "$bot_login" \
      --since 2026-09-27T10:00:00Z --reaction-target pr \
      >"$TEST_TMPDIR/output" 2>&1 || status=$?
    assert_eq 2 "$status" "malformed bot login accepted: $bot_login"
  done
}

test_pr_review_state_rejects_invalid_reaction_target() {
  local skill_root
  skill_root="$(skill_fixture)"
  if "$skill_root/scripts/pr-review-state.sh" --pr 17 --bot chatgpt-codex-connector \
    --since 2026-09-27T10:00:00Z --reaction-target comment; then
    fail 'missing comment ID accepted'
  fi
}

test_pr_review_state_queries_pr_body_for_automatic_reviews() {
  local skill_root output
  skill_root="$(skill_fixture)"
  cat >"$TEST_TMPDIR/bin/gh" <<'EOF'
#!/usr/bin/env bash
printf '%s\n' "$*" >>"$TRACE"
case "$*" in
  'pr view 17 '*) printf 'abc123\tfalse\tOPEN\thttps://example.test/pull/17\n' ;;
  *'issues/17/reactions'*|*'pulls/17/reviews'*|*'issues/17/comments?since='*) ;;
  *) printf 'unexpected gh invocation: %s\n' "$*" >&2; exit 1 ;;
esac
EOF
  chmod +x "$TEST_TMPDIR/bin/gh"
  output="$(TRACE="$TEST_TMPDIR/trace" PATH="$TEST_TMPDIR/bin:$PATH" \
    "$skill_root/scripts/pr-review-state.sh" --pr 17 --bot chatgpt-codex-connector \
    --since 2026-09-27T10:00:00Z --reaction-target pr)"
  assert_eq $'pr\t17\nhead\tabc123\ndraft\tfalse\nstate\tOPEN\nurl\thttps://example.test/pull/17\ntarget\tpr' "$output"
  grep -q 'issues/17/reactions' "$TEST_TMPDIR/trace" || fail 'PR reaction target not queried'
}

test_pr_review_state_compares_rfc3339_instants() {
  local skill_root cutoff output expected
  skill_root="$(skill_fixture)"
  cat >"$TEST_TMPDIR/bin/gh" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
case "$*" in
  'pr view 17 '*) printf 'abc123\tfalse\tOPEN\thttps://example.test/pull/17\n' ;;
  *'issues/17/reactions'*) jq -r "${!#}" <<'JSON'
[
  {"user":{"login":"reviewer[bot]"},"created_at":"2026-09-27T09:00:00.09Z","content":"confused"},
  {"user":{"login":"reviewer[bot]"},"created_at":"2026-09-27T09:00:00.100Z","content":"eyes"},
  {"user":{"login":"reviewer"},"created_at":"2026-09-27T04:30:00.101-04:30","content":"+1"}
]
JSON
    ;;
  *'pulls/17/reviews'*) jq -r "${!#}" <<'JSON'
[
  {"user":{"login":"reviewer"},"commit_id":"abc123","submitted_at":"2026-09-27T10:00:00.09+01:00","state":"COMMENTED","html_url":"https://example.test/review/1"},
  {"user":{"login":"reviewer[bot]"},"commit_id":"abc123","submitted_at":"2026-09-27T09:00:00.1Z","state":"APPROVED","html_url":"https://example.test/review/2"},
  {"user":{"login":"reviewer[bot]"},"commit_id":"abc123","submitted_at":"2026-09-27T09:02:00Z","state":"COMMENTED","html_url":"https://example.test/review/3"},
  {"user":{"login":"reviewer[bot]"},"commit_id":"abc123","submitted_at":null,"state":"PENDING","html_url":"https://example.test/review/4"}
]
JSON
    ;;
  *'issues/17/comments?since='*)
    [[ "$3" != *+* ]] || { printf 'unescaped offset in comments URL\n' >&2; exit 1; }
    ;;
  *) printf 'unexpected gh invocation: %s\n' "$*" >&2; exit 1 ;;
esac
EOF
  chmod +x "$TEST_TMPDIR/bin/gh"
  expected=$'pr\t17\nhead\tabc123\ndraft\tfalse\nstate\tOPEN\nurl\thttps://example.test/pull/17\ntarget\tpr\nreaction\teyes\nreaction\t+1\nreview\tAPPROVED\tabc123\t2026-09-27T09:00:00.1Z\thttps://example.test/review/2\nreview\tCOMMENTED\tabc123\t2026-09-27T09:02:00Z\thttps://example.test/review/3'
  for cutoff in 2026-09-27T09:00:00.1Z 2026-09-27T10:00:00.100+01:00 \
    2026-09-27T04:30:00.1-04:30 2026-09-28T00:00:00.1+15:00; do
    output="$(PATH="$TEST_TMPDIR/bin:$PATH" \
      "$skill_root/scripts/pr-review-state.sh" --pr 17 --bot reviewer \
      --since "$cutoff" --reaction-target pr)"
    assert_eq "$expected" "$output" "cutoff $cutoff"
  done

  output="$(PATH="$TEST_TMPDIR/bin:$PATH" \
    "$skill_root/scripts/pr-review-state.sh" --pr 17 --bot reviewer \
    --since 2026-09-27T09:02:00Z --reaction-target pr)"
  expected=$'pr\t17\nhead\tabc123\ndraft\tfalse\nstate\tOPEN\nurl\thttps://example.test/pull/17\ntarget\tpr\nreview\tCOMMENTED\tabc123\t2026-09-27T09:02:00Z\thttps://example.test/review/3'
  assert_eq "$expected" "$output" 'inclusive whole-second UTC cutoff'
}

test_pr_review_state_reports_rest_reaction_values() {
  local skill_root output reaction
  skill_root="$(skill_fixture)"
  cat >"$TEST_TMPDIR/bin/gh" <<'EOF'
#!/usr/bin/env bash
case "$*" in
  'pr view 17 '*) printf 'abc123\tfalse\tOPEN\thttps://example.test/pull/17\n' ;;
  *'issues/17/reactions'*) jq -r "${!#}" "$REACTIONS" ;;
  *'pulls/17/reviews'*|*'issues/17/comments?since='*) ;;
  *) printf 'unexpected gh invocation: %s\n' "$*" >&2; exit 1 ;;
esac
EOF
  chmod +x "$TEST_TMPDIR/bin/gh"
  for reaction in eyes +1; do
    cat >"$TEST_TMPDIR/reactions.json" <<EOF
[
  {"id": 1, "user": {"login": "chatgpt-codex-connector[bot]", "type": "Bot"},
   "content": "$reaction", "created_at": "2026-09-27T10:01:00Z"},
  {"id": 2, "user": {"login": "someone-else", "type": "User"},
   "content": "heart", "created_at": "2026-09-27T10:01:00Z"}
]
EOF
    output="$(REACTIONS="$TEST_TMPDIR/reactions.json" PATH="$TEST_TMPDIR/bin:$PATH" \
      "$skill_root/scripts/pr-review-state.sh" --pr 17 --bot chatgpt-codex-connector \
      --since 2026-09-27T10:00:00Z --reaction-target pr)"
    assert_eq $'pr\t17\nhead\tabc123\ndraft\tfalse\nstate\tOPEN\nurl\thttps://example.test/pull/17\ntarget\tpr\nreaction\t'"$reaction" \
      "$output"
  done
}

test_case 'pr review skill: compact state follows the tracked request' test_pr_review_state_reports_only_compact_current_head_state
test_case 'pr review skill: malformed bot logins are rejected' test_pr_review_state_rejects_malformed_bot_logins
test_case 'pr review skill: tracked comments require an ID' test_pr_review_state_rejects_invalid_reaction_target
test_case 'pr review skill: automatic reviews track the PR body' test_pr_review_state_queries_pr_body_for_automatic_reviews
test_case 'pr review skill: REST reaction values pass through' test_pr_review_state_reports_rest_reaction_values
test_case 'pr review skill: equivalent RFC3339 cutoffs return the same events' test_pr_review_state_compares_rfc3339_instants
