#!/usr/bin/env bash
# Check that an installed cask's app is notarized and signed by the team listed
# for it in signing-teams.txt.
# Usage: check-signing.sh CASK APP_PATH
set -euo pipefail

cask=$1
app=$2
root=$(cd "$(dirname "$0")/.." && pwd)

team=$(awk -v cask="${cask}" '$1 == cask { print $2 }' "${root}/signing-teams.txt")
if [[ -z "${team}" ]]
then
  echo "error: no Team ID for ${cask} in signing-teams.txt" >&2
  exit 1
fi

requirement="anchor apple generic and certificate leaf[subject.OU] = \"${team}\""
codesign --verify --deep --strict -R="${requirement}" "${app}"
# Ask Apple rather than look for a stapled ticket: some developers staple only
# the disk image, not the app inside it.
codesign --verify --strict -R="notarized" --check-notarization "${app}"
echo "${cask}: notarized and signed by ${team}"
