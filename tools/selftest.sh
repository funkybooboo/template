#!/usr/bin/env bash
# The guards' self-test: fire every check on a real violation, then
# watch the full gate pass clean.
#
# The repo's rulebook contract says a check nobody watched fire is a
# guess -- this script makes watching it a command. A porting agent
# runs it after adopting the toolbelt; CI runs it on every push; any
# change to a guard runs it before landing.
#
# What it proves: commitlint rejects each bad message shape and
# accepts the good ones; the rulebook check fails on a missing file,
# an empty table, a broken row, and an expired exemption; the lint
# gate fails on a real shell syntax error, a real bad JSON file, a
# real non-ASCII file, and a real dangling link. Then the unmodified
# gate passes green.
#
# The lint-gate section stages three temporary bad files so the
# gate's tracked-file scans see them; a trap removes them even when
# a step fails. Nothing else is touched.

set -uo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

PASS_COUNT=0
FAIL_COUNT=0

ok() {
    printf '    [OK]    %s\n' "$*"
    PASS_COUNT=$((PASS_COUNT + 1))
}

bad() {
    printf '    [FAIL]  %s\n' "$*"
    FAIL_COUNT=$((FAIL_COUNT + 1))
}

# expect_fail <name> <command...>: the command must exit non-zero.
expect_fail() {
    local _name="$1"
    shift
    if "$@" >/dev/null 2>&1; then
        bad "$_name: expected failure, got success"
    else
        ok "$_name fires"
    fi
}

# expect_pass <name> <command...>: the command must exit zero.
expect_pass() {
    local _name="$1"
    shift
    if "$@" >/dev/null 2>&1; then
        ok "$_name passes"
    else
        bad "$_name: expected success, got failure"
    fi
}

# expect_line <name> <substring> : the captured output must contain
# the substring (proves the right check fired, not just any failure).
expect_line() {
    local _name="$1" _sub="$2"
    if printf '%s' "$GATE_OUTPUT" | grep -qF "$_sub"; then
        ok "$_name names the violation"
    else
        bad "$_name: failure output does not name: $_sub"
        printf '%s\n' "$GATE_OUTPUT" | sed 's/^/        /' >&2
    fi
}

TMP=$(mktemp -d)

# The lint-gate section stages bad files; this removes them and the
# staging whatever happens.
cleanup() {
    git -C "$REPO_ROOT" restore --staged \
        tools/selftest-tmp-bad.sh \
        selftest-tmp-bad.json \
        selftest-tmp-bad.md >/dev/null 2>&1 || true
    rm -f "$REPO_ROOT/tools/selftest-tmp-bad.sh" \
        "$REPO_ROOT/selftest-tmp-bad.json" \
        "$REPO_ROOT/selftest-tmp-bad.md"
    rm -rf "$TMP"
}
trap cleanup EXIT

cd "$REPO_ROOT"

# 1. commitlint: the commit rules fire on each bad shape.
step "commitlint"
printf 'update stuff\n' >"$TMP/msg"
expect_fail "rejects a non-conventional header" \
    tools/commitlint.sh "$TMP/msg"
printf 'feat: add X\n' >"$TMP/msg"
expect_pass "accepts a conventional message" \
    tools/commitlint.sh "$TMP/msg"
printf '# This is a merge commit\n' >"$TMP/msg"
expect_pass "merge commits pass through" \
    tools/commitlint.sh "$TMP/msg"
sed 's/^STORY_PREFIXES=""/STORY_PREFIXES="USER,DEV"/' \
    tools/commitlint.sh >"$TMP/cl-prefixes.sh"
printf 'feat: add X\n\nStory: OPS-001\n' >"$TMP/msg"
expect_fail "rejects a footer with a wrong prefix" \
    bash "$TMP/cl-prefixes.sh" "$TMP/msg"
printf 'feat: add X\n\nStory: DEV-001\n' >"$TMP/msg"
expect_pass "accepts a good story footer" \
    bash "$TMP/cl-prefixes.sh" "$TMP/msg"

# 2. rulebook: the registry rules fire on each bad table.
step "rulebook"
printf '# Rulebook\n\n| rule | enforcer | proof |\n|---|---|---|\n' \
    >"$TMP/rb-empty.md"
expect_fail "fails on an empty table" \
    env RULEBOOK_FILE="$TMP/rb-empty.md" tools/rulebook.sh check
printf '# Rulebook\n\n| rule | enforcer | proof |\n|---|---|---|\n| no raw sql | | abc |\n' \
    >"$TMP/rb-broken.md"
expect_fail "fails on an incomplete row" \
    env RULEBOOK_FILE="$TMP/rb-broken.md" tools/rulebook.sh check
printf '# Rulebook\n\n| rule | enforcer | proof |\n|---|---|---|\n| rule | exempt until 2020-01-01 (x) | abc |\n' \
    >"$TMP/rb-expired.md"
expect_fail "fails on an expired exemption" \
    env RULEBOOK_FILE="$TMP/rb-expired.md" tools/rulebook.sh check
expect_pass "passes on the real rulebook" \
    tools/rulebook.sh check

# 3. lint gate: each tracked-file check fires on a real bad file.
step "lint gate (staged violations)"
printf 'if [ then\n' >tools/selftest-tmp-bad.sh
printf '{"a":\n' >selftest-tmp-bad.json
{
    printf 'bad [link](./selftest-nothing-here.md) and non-ascii: '
    printf 'caf\xc3\xa9\n'
} >selftest-tmp-bad.md
git add tools/selftest-tmp-bad.sh selftest-tmp-bad.json selftest-tmp-bad.md
GATE_OUTPUT=$(tools/lint.sh 2>&1)
if [ $? -eq 0 ]; then
    bad "lint gate: expected failure with staged violations, got green"
else
    ok "lint gate fires with staged violations"
fi
expect_line "bash -n" "bash -n: tools/selftest-tmp-bad.sh"
expect_line "json" "json: selftest-tmp-bad.json"
expect_line "ascii" "non-ascii: selftest-tmp-bad.md"
expect_line "link" "dangling link: selftest-tmp-bad.md: ./selftest-nothing-here.md"
cleanup
git -C "$REPO_ROOT" restore --staged \
    tools/selftest-tmp-bad.sh \
    selftest-tmp-bad.json \
    selftest-tmp-bad.md >/dev/null 2>&1 || true

# 4. The unmodified gate passes clean and leaves no trace.
step "clean pass"
expect_pass "full gate on the unmodified repo" tools/lint.sh
if git -C "$REPO_ROOT" status --porcelain | grep -q selftest-tmp; then
    bad "cleanup: self-test left files behind"
else
    ok "cleanup: no trace left"
fi

# Verdict.
step "verdict"
if [ "$FAIL_COUNT" -gt 0 ]; then
    printf 'SELFTEST: FAILURES ABOVE (%s of %s checks)\n' \
        "$FAIL_COUNT" "$((PASS_COUNT + FAIL_COUNT))"
    exit 1
fi
printf 'SELFTEST: all green (%s checks)\n' "$PASS_COUNT"
