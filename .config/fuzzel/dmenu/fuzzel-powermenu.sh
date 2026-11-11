#!/usr/bin/env bash

confirm() {
    local action="$1"

    local answer
    answer="$(printf '%s\n' " Sí" " No" |
        fuzzel --dmenu --lines=2 --width=20 \
        --prompt="¿${action}? ")"

    [[ "$answer" == " Sí" ]]
}

SELECTION="$(printf '%s\n' \
    "󰌾 Lock" \
    "󰒲 Suspend" \
    "󰍃 Log out" \
    "󰜉 Reboot" \
    " Reboot to UEFI" \
    "󰐥 Shutdown" |
    fuzzel --dmenu --lines=6 --width=20 --prompt="Power: ")"

case "$SELECTION" in
    "󰌾 Lock")
        confirm "Bloquear la pantalla" && stasis trigger lockscreen
        ;;
    "󰒲 Suspend")
        confirm "Suspender el equipo" && systemctl suspend
        ;;
    "󰍃 Log out")
        confirm "Cerrar la sesión" && mmsg dispatch quit
        ;;
    "󰜉 Reboot")
        confirm "Reiniciar el equipo" && systemctl reboot
        ;;
    " Reboot to UEFI")
        confirm "Reiniciar en UEFI" && systemctl reboot --firmware-setup
        ;;
    "󰐥 Shutdown")
        confirm "Apagar el equipo" && systemctl poweroff
        ;;
esac
