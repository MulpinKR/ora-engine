#!/bin/bash

# Bluetooth status function
bluetooth_status() {
    if ! command -v bluetoothctl &>/dev/null; then
        echo "BT: N/A"
        return
    fi

    powered=$(bluetoothctl show 2>/dev/null | grep "Powered:" | awk '{print $2}')
    if [ "$powered" != "yes" ]; then
        echo "BT: off"
        return
    fi

    connected=$(bluetoothctl info 2>/dev/null | grep "Connected:" | head -1 | awk '{print $2}')
    if [ "$connected" = "yes" ]; then
        device=$(bluetoothctl info 2>/dev/null | grep "Name:" | head -1 | cut -d' ' -f2-)
        echo "BT: ${device:-on}"
    else
        echo "BT: on"
    fi
}

# Bluetooth module JSON object (without on_click)
bluetooth_module() {
    bt_info=$(bluetooth_status)
    # Escape double quotes within bt_info for JSON
    bt_info_escaped=$(printf %s "$bt_info" | sed 's/"/\\"/g')
    echo "{\"full_text\":\"$bt_info_escaped\"}"
}

# Counter for lines to skip initial i3status output
line_num=0

i3status -c ~/.config/i3/i3status.conf | while IFS= read -r line; do
    line_num=$((line_num + 1))

    if [ "$line_num" -eq 1 ]; then
        # First line: {"version":1}
        echo "$line"
    elif [ "$line_num" -eq 2 ]; then
        # Second line: [
        echo "$line"
    else
        # All subsequent lines are JSON arrays (e.g., "[{"name":"mod1"},..." or ",[{"name":"mod1"},...")
        # Remove leading comma if present, then parse with jq
        json_array="$line"
        if [[ "$json_array" == ","* ]]; then
            json_array="${json_array:1}"
        fi

        # Generate Bluetooth module JSON
        bt_json=$(bluetooth_module)

        # Insert Bluetooth module before volume (index 7 if 0-indexed)
        # jq filter: .[:7] + [json_parse($bt_json)] + .[7:]
        modified_json=$(echo "$json_array" | jq --argjson bt_obj "$bt_json" '.[:7] + [$bt_obj] + .[7:]')

        # Prepend comma if original line had one
        if [[ "$line" == ","* ]]; then
            echo ","$modified_json
        else
            echo "$modified_json"
        fi
    fi
done
