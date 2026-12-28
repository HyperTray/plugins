#!/bin/bash
set -euo pipefail
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
gws gmail users labels get --params '{"userId":"me","id":"INBOX"}' |
  jq -ce '{text:(.messagesUnread | numbers | tostring),icon:"mail-plus"}'
