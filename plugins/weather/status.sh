#!/bin/bash
set -euo pipefail
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
city=$(jq -rn --arg name "$HT_CITY" '$name|@uri')
curl -fsS --max-time 4 "https://wttr.in/$city?format=j1" | jq -ce '
  .current_condition[0] | .temp_C as $t | .weatherDesc[0].value as $sky |
  select(($t|tonumber) != null) |
  {text:($t+"°C"), menu:{text:$sky},
   icon:(if ($sky|test("sunny|clear";"i")) then "sun"
         elif ($sky|test("rain";"i")) then "cloud-rain"
         elif ($sky|test("snow";"i")) then "snowflake" else "cloud" end)}'
