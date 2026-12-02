#!/usr/bin/env bash

# Array formateado: "Icono Nombre_Layout"
items=(
    "󰕴   tile"
    "󱒆   scroller"
    "󰍹   monocle"
    "󰕰   grid"
    "󱢯   deck"
    "󰕵   center_tile"
    "󱇘   vertical_tile"
    "󰕮   right_tile"
    "󰕏   vertical_scroller"
    "󰹬   vertical_grid"
    "󰛇   vertical_deck"
    "󰏖   dwindle"
    "󰕯   fair"
    "󰕴   vertical_fair"
)

# Renderizar en Fuzzel
# Agregamos -l 14 para desplegar las 14 lineas sin scroll
selection=$(printf "%s\n" "${items[@]}" | fuzzel --dmenu --width=20 -l 14 -p "Layout: ")

chosen=$(echo "$selection" | awk '{print $2}')

if [[ -n "$chosen" ]]; then
    mmsg dispatch setlayout,"$chosen"
fi
