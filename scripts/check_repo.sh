#!/bin/sh
set -eu

required_files='
AGENT.md
AGENTS.md
README.md
config/example.env
docs/DEVICE_INVENTORY.md
docs/MAINTAINER_GUIDE.md
docs/RECOVERY.md
docs/TEST_PLAN.md
docs/USER_GUIDE_LERA.md
scripts/inspect_mounted_kindle.sh
'

missing=0

for path in $required_files; do
  if [ ! -f "$path" ]; then
    printf 'Missing required file: %s\n' "$path" >&2
    missing=1
  fi
done

if [ "$missing" -ne 0 ]; then
  exit 1
fi

printf '%s\n' 'Repository structure check passed.'
