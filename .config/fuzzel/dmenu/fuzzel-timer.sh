#!/usr/bin/env sh

# Dependencias: fuzzel, libnotify, libpulse
# Sonido personalizado: ~/.config/notifications/alert.ogg

SOUND="$HOME/.config/notifications/alert.ogg"
TIME="$(fuzzel -p "Timer: " -d -l 0)"

# Salir si se cancela
[ -z "$TIME" ] && exit 0

# Iniciar temporizador
sleep "$TIME" &&
notify-send " Timer up!" &&
for i in 1 2 3; do
    paplay --volume=40000 "$SOUND"
done
