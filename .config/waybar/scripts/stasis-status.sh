#!/bin/sh

info="$(stasis info --json 2>/dev/null)"

manual_pause="$(printf '%s' "$info" | jq -r \
    'try (.tooltip | capture("Manual Pause: (?<value>yes|no)").value) catch "unknown"')"

case "$manual_pause" in
    yes)
        printf '{"text":"","tooltip":"Stasis: pausa manual activada","class":"paused"}\n'
        ;;
    no)
        printf '{"text":"","tooltip":"Stasis: pausa manual desactivada","class":"active"}\n'
        ;;
    *)
        printf '{"text":"?","tooltip":"No se pudo consultar Stasis","class":"unknown"}\n'
        ;;
esac
