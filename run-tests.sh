#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
CRUSH_RUN="${CRUSH_RUN:-/workspace/bin/release/crush-run}"
CRUSH_TEST_SRC="${CRUSH_TEST_SRC:-$ROOT/../crush-test/src}"

CAPS="$("$CRUSH_RUN" caps "$ROOT/src/log.crush")"
if echo "$CAPS" | grep -qE "needs these grants to run:"; then
    echo "FAIL: log.crush must require zero capabilities"
    exit 1
fi
echo "OK: log.crush requires zero capabilities"
"$CRUSH_RUN" run -L "$ROOT/src" -L "$CRUSH_TEST_SRC" --max-steps 50000000 "$ROOT/tests/test_log.crush" < /dev/null
(cd "$ROOT" && /workspace/bin/release/crush-pkg check)
