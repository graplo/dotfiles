#!/bin/bash
# Uso: brightness.sh ID_MONITOR   (los ids salen de: brightctrl list --fast)
id="$1"
val=$(brightctrl get "$id" --fast 2>/dev/null)
[[ "$val" =~ ^[0-9]+$ ]] || exit 0

icons=('󰃚' '󰃛' '󰃜' '󰃝' '󰃞' '󰃟' '󰃠')
idx=$(( val * 6 / 100 ))
echo "{\"text\": \"${icons[$idx]}\", \"tooltip\": \"Brillo: ${val}%\"}"
