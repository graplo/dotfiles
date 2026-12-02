#!/bin/sh
# Uso: popup.sh <nombre> <comando...>
name="$1"; shift

# Si este popup ya está abierto, ciérralo y sal
if pgrep -f -- "foot --app-id=popup-$name " >/dev/null; then
    pkill -f -- "foot --app-id=popup-$name "
    exit 0
fi

# Cierra cualquier otro popup abierto
pkill -f -- "foot --app-id=popup-"

exec foot --app-id="popup-$name" --title="$name" -e "$@"
