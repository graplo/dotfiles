#!/bin/bash
if makoctl mode | grep -qx 'do-not-disturb'; then
  echo '{"text": "󰂛", "class": "dnd", "tooltip": "No molestar: activado"}'
else
  echo '{"text": "", "class": "normal", "tooltip": "Notificaciones activas"}'
fi
