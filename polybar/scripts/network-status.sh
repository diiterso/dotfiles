#!/bin/bash

WIFI="wlp5s0f3u1"
ETH="enp5s0f4u1"

wifi_state=$(nmcli -t -f DEVICE,STATE device status |
    awk -F: -v dev="$WIFI" '$1 == dev {print $2}')

eth_state=$(nmcli -t -f DEVICE,STATE device status |
    awk -F: -v dev="$ETH" '$1 == dev {print $2}')

if [[ "$eth_state" == connected ]]; then
    echo "󰈀 LAN"

elif [[ "$wifi_state" == connected ]]; then
    signal=$(nmcli -t -f IN-USE,SIGNAL device wifi |
        awk -F: '$1 == "*" {print $2; exit}')

    echo "󰤨 WiFi ${signal:-?}%"

else
    echo "󰖪 Disconnected"
fi
