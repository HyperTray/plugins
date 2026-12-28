#!/bin/bash
set -euo pipefail
zone=$HT_ZONE
[[ "$zone" =~ ^[A-Za-z0-9_+/-]+$ && -f "/usr/share/zoneinfo/$zone" ]] || { echo 'Choose a time zone such as Europe/Madrid.' >&2; exit 1; }
[[ "$HT_LABEL" =~ ^[A-Za-z0-9]{1,4}$ ]] || { echo 'Use 1–4 letters or digits.' >&2; exit 1; }
TZ="$zone" LC_ALL=C /bin/date '+{"icon":"clock","text":"%H:%M '"$HT_LABEL"'","menu":{"text":"'"$zone"' · %A, %d %b %Y at %H:%M %Z"}}'
