#!/usr/bin/env bash
# The repo's own lint gate -- the local mirror of what CI checks, run
# on the working tree before any commit.
#
# Read-only; exit code is 1 if any check FAILED.
#
# Every check below caught or would have caught a real defect in a
# repo using this template: bash -n (parse errors before runtime),
# JSON validity (config files that parse is the floor), ASCII (the
# standing agent-content rule), the grep-c trap scan (grep exits 1 on
# zero matches; counts in error-exit contexts carry || true), and the
# rulebook check (an enforced rule with no enforcer is a bug, and a
# check that finds nothing fails).
#
# Stack-specific checks (type checkers, unit tests, formatters) do
# not belong here -- they belong in devenv tasks named by CI, added per
# project.
#
# Usage:
#   tools/lint.sh

set -uo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

cd "$REPO_ROOT"

FAIL_COUNT=0

fail() {
    printf '    [FAIL]  %s\n' "$*"
    FAIL_COUNT=$((FAIL_COUNT + 1))
}

ok() {
    printf '    [OK]    %s\n' "$*"
}

# 1. Shell syntax: every tool and every hook.
step "shell syntax (bash -n)"
_bad=0
while IFS= read -r f; do
    bash -n "$f" 2>/dev/null || { fail "bash -n: $f"; _bad=1; }
done < <(ls tools/*.sh .githooks/* 2>/dev/null)
[ $_bad -eq 0 ] && ok "all shell files parse"

# 2. JSON validity: every tracked .json.
step "json validity"
_bad=0
while IFS= read -r f; do
    python3 -m json.tool "$f" >/dev/null 2>&1 || { fail "json: $f"; _bad=1; }
done < <(git ls-files '*.json')
[ $_bad -eq 0 ] && ok "all tracked json valid"

# 3. ASCII: tracked text files. Vendored content with a legitimate
#    non-ASCII case gets a path exemption here -- by path, never by
#    blanket exception.
step "ascii (agent-written content)"
_bad=0
while IFS= read -r f; do
    case "$f" in
    # add vendored non-ASCII exemptions here, one case per line, with
    # a reason comment
    *) ;;
    esac
    if LC_ALL=C grep -qP '[^\x00-\x7F]' "$f" 2>/dev/null; then
        fail "non-ascii: $f"
        _bad=1
    fi
done < <(git ls-files | grep -E '\.(sh|md|json|toml|yml|yaml|txt|conf|cfg|ini)$')
[ $_bad -eq 0 ] && ok "agent-written content is ascii-clean"

# 4. The grep-c trap: grep exits 1 on zero matches, so any `grep -c`
#    inside a command substitution or an assignment must carry
#    `|| true` or the enclosing script dies on the empty case.
step "grep-c trap scan"
_bad=0
while IFS= read -r line; do
    f=$(printf '%s' "$line" | cut -d: -f1)
    n=$(printf '%s' "$line" | cut -d: -f2)
    content=$(sed -n "${n}p" "$f")
    case "$content" in
    *'|| true'*|*'|| {*'*) continue ;;
    *)
        # keep the message and the counter update on separate lines --
        # together they match the scan below and it flags its own
        # diagnostic
        fail "grep -c without or-true: $f:$n -- $content"
        _bad=1
        ;;
    esac
done < <(grep -rn 'grep -c' tools/ .githooks/ 2>/dev/null | grep -E '\$\(|=[^=]' | grep -v '|| true')
[ $_bad -eq 0 ] && ok "no unguarded grep -c in error-exit contexts"

# 5. The rulebook: every enforced rule has an enforcer and a live
#    proof, and the table is never empty.
step "rulebook"
if tools/rulebook.sh check; then
    :
else
    fail "rulebook check"
fi

# Verdict.
step "verdict"
if [ "$FAIL_COUNT" -gt 0 ]; then
    printf 'LINT: FAILURES ABOVE (%s)\n' "$FAIL_COUNT"
    exit 1
fi
printf 'LINT: all green\n'
