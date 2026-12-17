#!/usr/bin/env bash
# Commit message lint: Conventional Commits, plus a story footer when
# this repo names story prefixes.
#
# Two rules, in order:
#   1. the header is Conventional Commits:
#        <type>(<scope>)?: <description>
#      types: feat fix docs style refactor perf test build ci chore revert
#   2. if STORY_PREFIXES is non-empty, the message carries a footer
#      citing the story it serves:
#        Story: <PREFIX>-NNN
#        Story: <PREFIX>-NNN, <PREFIX>-NNN   (multiple, comma-separated)
#
# A repo instantiates the story rule by setting STORY_PREFIXES below
# (comma-separated). The template itself leaves it empty: template
# commits follow Conventional Commits only.
#
# Called by .githooks/commit-msg. The escape hatch is --no-verify --
# using it is a recorded exemption in RULEBOOK.md, not a convenience.

set -uo pipefail

# the pinned runtime: re-exec under the profile's bash and put its
# tools on PATH (tools/lib.sh; sourced by scripts, never by a shell)
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

STORY_PREFIXES=""

MSG_FILE="${1:-}"
[ -f "$MSG_FILE" ] || exit 0

# merge commits and reverts carry their own record; squash-composed
# messages keep the footer of the commits they fold
if grep -qE '^# This is a merge|^# reverting' "$MSG_FILE" 2>/dev/null; then
    exit 0
fi

header=$(head -n1 "$MSG_FILE")

# 1. Conventional Commits.
if ! printf '%s' "$header" | grep -qE \
    '^(feat|fix|docs|style|refactor|perf|test|build|ci|chore|revert)(\([^)]+\))?!?: .+'; then
    cat >&2 <<'EOF'
commit rejected: header is not Conventional Commits

    <type>(<scope>)?: <description>

types: feat fix docs style refactor perf test build ci chore revert
EOF
    exit 1
fi

# 2. The story footer (only when this repo uses story prefixes).
if [ -n "$STORY_PREFIXES" ]; then
    _prefix_re=$(printf '%s' "$STORY_PREFIXES" | tr ',' '|')
    if ! grep -qE "^Story: (${_prefix_re})-[0-9]+(, (${_prefix_re})-[0-9]+)*$" "$MSG_FILE"; then
        cat >&2 <<EOF
commit rejected: no story footer

Every commit cites the story it serves:

    Story: <PREFIX>-NNN

Allowed prefixes: ${STORY_PREFIXES}
The stories live in plans/stories/ (see plans/README.md).
EOF
        exit 1
    fi
fi

exit 0
