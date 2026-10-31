#!/usr/bin/env bash
# Part of the APK.audio project — http://APK.audio — made by Anthony Kuzub
# MIT Licence. Free, for everyone, for ever. Full text in LICENSE at the root.
#
# This folder's tile exists only because an OS display names it:
#   "launcher": "APK:Softapps/CAPTURE/CAPTURE.Extractor"
# Move or rename the folder and the tile silently disappears. This check makes
# that loud:   ./check.sh
# Exit 0 = exactly one OS display names this folder; 1 = none (or several);
# 2 = no OS tree around this checkout (a standalone clone) — nothing to check.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
os="$here/../../../OS"            # PODS/POD.THIN/OS in a monorepo checkout
want="APK:Softapps/CAPTURE/$(basename "$here")"
if [[ ! -d "$os" ]]; then
  echo "check.sh: no PODS/POD.THIN/OS beside this checkout — skipped" >&2; exit 2
fi
mapfile -t hits < <(grep -lF "\"launcher\": \"$want\"" "$os"/*/display.json 2>/dev/null || true)
if [[ ${#hits[@]} -eq 1 ]]; then
  echo "check.sh: PASS — ${hits[0]#$os/} names $want"; exit 0
fi
echo "check.sh: FAIL — ${#hits[@]} OS display(s) name \"launcher\": \"$want\" (want exactly 1)" >&2; exit 1
