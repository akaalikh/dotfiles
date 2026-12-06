#!/bin/bash

# Find the first WireGuard interface (removed the "up" filter)
ACTIVE_VPN=$(ip -br link show type wireguard 2>/dev/null | awk '{print $1}' | head -n 1)

if [ -n "$ACTIVE_VPN" ]; then
    # Pass the dynamic name into the tooltip
    echo '{"text": "󰌆", "class": "connected", "tooltip": "VPN: '"$ACTIVE_VPN"' (Connected)"}'
else
    echo '{"text": "", "class": "disconnected", "tooltip": "VPN: Disconnected"}'
fi
