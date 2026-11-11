#!/usr/bin/env sh
# Dependencias: fuzzel, libqalculate (qalc), wl-clipboard (wl-copy)

LAST=""

while true; do
    [ -z "$LAST" ] && SPACE=" " || SPACE=""

    NEXT="$(fuzzel -l 0 --dmenu -p "${LAST}${SPACE}")"

    # Salir con Escape
    [ -z "$NEXT" ] && exit 0

    # Calcular
    RESULT="$(qalc -t "$LAST$NEXT" 2>/dev/null)" || continue

    # Evitar resultados vacíos
    [ -z "$RESULT" ] && continue

    LAST="$RESULT"

    # Copiar automáticamente al portapapeles
    printf '%s' "$LAST" | wl-copy
done
