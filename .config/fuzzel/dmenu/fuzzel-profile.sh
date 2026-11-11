
#!/usr/bin/env bash

# Iconos
performance_icon="󰓅 "
balanced_icon="󰾅 "
quiet_icon="󰾆 "

# Perfil actual
current_profile="$(powerprofilesctl get)"

# Menú
selection="$(printf '%s\n' \
    "$performance_icon Performance" \
    "$balanced_icon Balanced" \
    "$quiet_icon Power Saver" |
    fuzzel --dmenu  --width=20 -l 3 --prompt="Profile [$current_profile]: ")"

# Cancelar si se pulsa Escape
[[ -z "$selection" ]] && exit 0

# Seleccionar perfil
case "$selection" in
    "$performance_icon Performance")
        profile="performance"
        ;;
    "$balanced_icon Balanced")
        profile="balanced"
        ;;
    "$quiet_icon Power Saver")
        profile="power-saver"
        ;;
    *)
        exit 0
        ;;
esac

# Aplicar perfil y notificar
if powerprofilesctl set "$profile"; then
    notify-send \
        "⚡ Performance Mode" \
        "Perfil cambiado a: ${profile}" \
        --expire-time=2000
else
    notify-send -u critical \
        "Error" \
        "No se pudo cambiar el perfil de energía."
fi
