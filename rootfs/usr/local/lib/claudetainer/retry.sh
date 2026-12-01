#!/usr/bin/env bash
# Runs a command until it succeeds or the tries run out, then exits with the command's exit code.
# The image build wraps every apt-get update that reads packages.sury.org with it. That CDN serves a stale
# Packages.gz for up to an hour after the repository publishes, and apt then fails with "unexpected size".
set -euo pipefail

# ---- knobs ----
TRIES=4  # attempts before the script gives up
WAIT=300 # seconds between attempts

for ((i = 1; ; i++)); do
  status=0
  "$@" || status=$?
  ((status != 0)) || exit 0
  ((i < TRIES)) || exit "$status"
  printf 'retry: %s exited %d on try %d of %d, next try in %ds\n' "$1" "$status" "$i" "$TRIES" "$WAIT" >&2
  sleep "$WAIT"
done
