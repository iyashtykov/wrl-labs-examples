#!/usr/bin/env bash
# Builds dist/<lab>.zip for every lab folder of this repo (Codio: Add Assignment -> Import -> Zip File)
# and checks that every badge key a lab declares is in badges/*.json, since publishing fails otherwise.
set -euo pipefail
cd "$(dirname "$0")"
rm -rf dist && mkdir dist
shopt -s nullglob
files=(badges/*.json)
known=$( ((${#files[@]})) && cat "${files[@]}" | grep -o '"key": *"[^"]*"' | sed 's/.*"\([^"]*\)"$/\1/' | sort -u || true)
status=0
for scenario in */.guides/labs/*/scenario.yaml; do
  lab=${scenario%%/*}
  for key in $(sed -n '/^badges:/,/^[^ -]/p' "$scenario" | sed -n 's/^ *- *key: *//p'); do
    if ! grep -qx "$key" <<<"$known"; then
      echo "$lab: badge '$key' is not in badges/*.json" >&2
      status=1
    fi
  done
  (cd "$lab" && zip -qr "../dist/$lab.zip" . -x '.DS_Store')
  echo "dist/$lab.zip"
done
exit $status
