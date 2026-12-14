#!/usr/bin/env bash
# Mechanical package check for the ICM research-to-report pilot.
# Usage: check-package.sh <task-slug>
# Verifies the expected files for a task exist across the stages.
# Exits 0 when the package is complete, 1 otherwise.
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TASK="${1:-}"
if [ -z "$TASK" ]; then
  echo "usage: check-package.sh <task-slug>" >&2
  exit 2
fi
fail=0
check() {
  if [ -e "$ROOT/$1" ]; then
    echo "OK   $1"
  else
    echo "MISS $1"
    fail=1
  fi
}
check "01-intake/$TASK/brief.md"
check "02-research/$TASK/sources.md"
check "03-draft/$TASK/report.md"
check "04-check/$TASK/checklist.md"
check "04-check/$TASK/contradiction-check.md"
# At least one real source file besides the index
if find "$ROOT/02-research/$TASK" -type f ! -name 'sources.md' 2>/dev/null | grep -q .; then
  echo "OK   02-research/$TASK/ contains source files"
else
  echo "MISS 02-research/$TASK/ contains no source files besides sources.md"
  fail=1
fi
if [ "$fail" -eq 0 ]; then
  echo "PACKAGE COMPLETE: $TASK"
else
  echo "PACKAGE INCOMPLETE: $TASK"
fi
exit "$fail"
