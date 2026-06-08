#!/bin/sh
set -eu

if [ "$#" -ne 1 ]; then
  printf 'Usage: %s /path/to/mounted-kindle\n' "$0" >&2
  exit 2
fi

mount_path=$1

if [ ! -d "$mount_path" ]; then
  printf 'Not a directory: %s\n' "$mount_path" >&2
  exit 1
fi

printf 'Mounted path: %s\n' "$mount_path"
printf '\nStorage:\n'
df -h "$mount_path"

printf '\nKnown paths:\n'
for relative_path in \
  documents \
  extensions \
  extensions/KUAL \
  extensions/koreader \
  koreader \
  mrpackages
do
  if [ -e "$mount_path/$relative_path" ]; then
    printf 'present  %s\n' "$relative_path"
  else
    printf 'missing  %s\n' "$relative_path"
  fi
done

printf '\nTop-level entries:\n'
for entry in "$mount_path"/* "$mount_path"/.[!.]* "$mount_path"/..?*; do
  if [ -e "$entry" ]; then
    printf '%s\n' "$entry"
  fi
done

printf '\nThis inspection did not modify the mounted Kindle.\n'
