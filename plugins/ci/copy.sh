#!/bin/bash
set -eo pipefail
export PATH="/opt/homebrew/bin:/usr/local/bin:${PATH:-/usr/bin:/bin}"
export GH_PROMPT_DISABLED=1
url=$(gh run list -R "$HT_REPO" -w "$HT_WORKFLOW" --limit 1 --json url --jq '.[0].url // empty')
if [[ -z "$url" ]]; then
    echo 'status: No runs found'
    exit 0
fi
printf '%s' "$url" | /usr/bin/pbcopy
echo 'status: Link copied to clipboard'
