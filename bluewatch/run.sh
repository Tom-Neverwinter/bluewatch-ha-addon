#!/bin/sh
set -e
OPTS=/data/options.json
ADAPTER=$(jq -r .adapter "$OPTS")

# Pin both scanners to the dedicated UB500; unset they fall back to hci0, HA's own adapter.
export BLUEWATCH_ADAPTER="$ADAPTER"
export BLUEWATCH_CLASSIC_ADAPTER="$ADAPTER"
export BLUEWATCH_TIMEZONE="${TZ:-}"  # Supervisor passes HA's timezone as TZ
export BLUEWATCH_DATA_DIR=/data
export BLUEWATCH_PORT=8642
# Bluetooth only: no LAN mDNS sweep, no sub-GHz radio.
export BLUEWATCH_MDNS=0
export BLUEWATCH_RTL433=0
export PYTHONUNBUFFERED=1

exec python -m bluewatch.daemon
