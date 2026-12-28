#!/bin/bash
set -euo pipefail
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
export LC_ALL=C
price=$(curl -fsS --max-time 4 https://api.coinbase.com/v2/prices/BTC-USD/spot |
  jq -er '.data.amount | tonumber | . / 1000')
printf '{"text":"$%.1fk","icon":"bitcoin"}\n' "$price"
