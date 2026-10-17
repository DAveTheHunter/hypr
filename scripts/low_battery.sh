#!/bin/sh

while true; do
    bat_lvl=$(cat /sys/class/power_supply/BAT1/capacity)
    status=$(cat /sys/class/power_supply/BAT1/status)

    if ["$status" = "Discharging"] && [ "$bat_lvl" -le 15]; then
        notify-send -u critical "Battery Low" "Level is at ${bat_lvl}%!"


        sleep 200
    else
        sleep 60
    fi
done
