#!/bin/bash
set -eu
dir="$(dirname "$0")/session"
/bin/rm -f "$dir"/pending-* "$dir/end"
echo 'status: Timer cleared'
