#!/usr/bin/env bash

# Get player status
status=$(playerctl status 2>/dev/null)

if [[ "$status" == "Playing" ]]; then
    icon=" "
elif [[ "$status" == "Paused" ]]; then
    icon=" "
else
    exit 0
fi

# Get metadata
title=$(playerctl metadata title 2>/dev/null)
artist=$(playerctl metadata artist 2>/dev/null)

# Output
[[ -z "$title" ]] && title="-"
[[ -z "$artist" ]] && artist="-"

echo "{\"text\": \" $icon $title - $artist\"}"
