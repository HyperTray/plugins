#!/bin/bash
set -euo pipefail
[[ "$HT_SHORTCUT" != -* ]] || { echo 'Rename the shortcut without a leading dash.' >&2; exit 1; }
/usr/bin/shortcuts run "$HT_SHORTCUT" </dev/null >/dev/null
echo 'status: Shortcut finished'
