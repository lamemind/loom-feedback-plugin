#!/usr/bin/env bash
# SessionStart hook: prints the change request contract, and stdout becomes context of the session.
#
# The plugin is active only in a project with architecture/INDEX.md at its root: the change requests live in
# architecture/change-requests/, and without that index nobody governs the folder, so the hook prints nothing. The
# folder is fixed and is written in the contract itself.
#
# No set -e and always exit 0: a contract that does not arrive must not break the session.

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
contract="${here}/../contract.md"

root="${CLAUDE_PROJECT_DIR:-}"
[[ -n "$root" ]] || root="$(git rev-parse --show-toplevel 2>/dev/null)"
[[ -n "$root" ]] || root="$PWD"

[[ -f "${root}/architecture/INDEX.md" && -f "$contract" ]] && cat "$contract"
exit 0
