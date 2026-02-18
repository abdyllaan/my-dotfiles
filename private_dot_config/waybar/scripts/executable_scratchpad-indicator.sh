#!/usr/bin/env bash

# Ambil semua window di scratchpad
COUNT=$(swaymsg -t get_tree | jq '
  recurse(.nodes[], .floating_nodes[])
  | select(.scratchpad_state != null and .scratchpad_state != "none")
  | .id
' | wc -l)

if [ "$COUNT" -gt 0 ]; then
  echo "{\"text\":\"󰆍 $COUNT\",\"tooltip\":\"$COUNT window di scratchpad\"}"
else
  echo "{\"text\":\"󰆍\",\"tooltip\":\"Scratchpad kosong\"}"
fi
