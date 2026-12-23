#!/usr/bin/env bash
# Check NVIDIA GPU runtime status without waking it up

BRIDGE_STATUS="/sys/bus/pci/devices/0000:00:01.0/power/runtime_status"
BRIDGE_STATE="/sys/bus/pci/devices/0000:00:01.0/power_state"
DEV_DIR="/sys/bus/pci/devices/0000:01:00.0"
DEV_STATUS="$DEV_DIR/power/runtime_status"

# Determine if the GPU is sleeping (D3cold / suspended / unpowered)
is_suspended=0

if [ -f "$BRIDGE_STATUS" ] && [ "$(cat "$BRIDGE_STATUS" 2>/dev/null)" = "suspended" ]; then
    is_suspended=1
elif [ -f "$BRIDGE_STATE" ] && [ "$(cat "$BRIDGE_STATE" 2>/dev/null)" = "D3cold" ]; then
    is_suspended=1
elif [ ! -d "$DEV_DIR" ]; then
    is_suspended=1
elif [ -f "$DEV_STATUS" ] && [ "$(cat "$DEV_STATUS" 2>/dev/null)" = "suspended" ]; then
    is_suspended=1
fi

if [ "$is_suspended" -eq 1 ]; then
    # GPU is asleep in D3cold or suspended; do not call nvidia-smi
    echo '{"text": "󰢮 OFF", "tooltip": "NVIDIA GPU: Suspended (D3cold - 0W)", "class": "suspended"}'
    exit 0
fi

# GPU bridge is active; attempt to query nvidia-smi with a short timeout
val=$(timeout 1.5 nvidia-smi --query-gpu=utilization.gpu,temperature.gpu --format=csv,noheader,nounits 2>/dev/null || true)

# Only parse if output is valid numeric metrics (e.g., "15, 52")
if echo "$val" | grep -qE '^[0-9]+,\s*[0-9]+'; then
    echo "$val" | awk -F', ' '{printf "{\"text\": \"󰢮 %s%% %s°C\", \"tooltip\": \"NVIDIA GPU: Active (%s%%, %s°C)\", \"class\": \"active\"}\n", $1, $2, $1, $2}'
    exit 0
fi

# Fallback: if query failed or GPU is switching states, never display error text
echo '{"text": "󰢮 OFF", "tooltip": "NVIDIA GPU: Standby", "class": "suspended"}'
