
#!/usr/bin/env bash

thumbnail_dir="${XDG_CACHE_HOME:-$HOME/.cache}/cliphist/thumbnails"

cliphist_list=$(cliphist list -fields id,format,preview) || exit 1

if [[ -z "$cliphist_list" ]]; then
    fuzzel -d --prompt-only "Clipboard: empty" --lines=1
    rm -rf "$thumbnail_dir"
    exit 0
fi

mkdir -p "$thumbnail_dir"

# Generar el menú y las miniaturas
item=$(
    while IFS=$'\t' read -r id format preview; do
        [[ -n "$id" ]] || continue

        # Las entradas de texto pueden tener solo dos columnas.
        # En ese caso, el segundo campo es directamente la vista previa.
        if [[ -z "$preview" ]]; then
            preview="$format"
            format=""
        fi

        # Ignorar metadatos HTML internos.
        [[ "$preview" == "<meta http-equiv="* ]] && continue

        # Solo generar miniaturas para formatos de imagen reconocidos.
        if [[ "$preview" =~ (png|jpg|jpeg|bmp|gif|tif|tiff) ]]; then
            format="${BASH_REMATCH[1]}"
            thumbnail_file="${thumbnail_dir}/${id}.${format}"

            if [[ ! -s "$thumbnail_file" ]]; then
                if ! printf '%s\t%s\n' "$id" "$preview" | cliphist decode > "$thumbnail_file"; then
                    rm -f "$thumbnail_file"
                    printf '%s\t%s\n' "$id" "$preview"
                    continue
                fi
            fi

            printf '%s\t%s\0icon\x1f%s\n' \
                "$id" "$preview" "$thumbnail_file"
        else
        printf '%s\t%s\0icon\x1f%s\n' \
        "$id" "$preview" "$HOME/.config/fuzzel/Icons/edit-paste.svg"
        fi

    done <<< "$cliphist_list" |
        fuzzel -d \
            --width=60 \
            --line-height=28 \
            --placeholder "Search clipboard..." \
            --counter \
            --no-sort \
            --with-nth 2
)

exit_code=$?

# ALT+0: limpiar todo el historial
if [[ "$exit_code" -eq 19 ]]; then

    confirmation=$(
        printf 'No\nYes\n' |
            fuzzel -d --placeholder "Delete history?" --lines 2
    )

    if [[ "$confirmation" == "Yes" ]]; then
        cliphist wipe
        rm -rf "$thumbnail_dir"
    fi

# ALT+1: eliminar la entrada seleccionada
elif [[ "$exit_code" -eq 10 ]]; then

    if [[ -n "$item" ]]; then
        item_id="${item%%$'\t'*}"

        if [[ "$item_id" =~ ^[0-9]+$ ]]; then
            printf '%s\n' "$item" | cliphist delete
            find "$thumbnail_dir" -type f \
                -name "${item_id}.*" -delete
        fi
    fi

# Enter: copiar la entrada seleccionada
else

    if [[ -n "$item" ]]; then
        item_id="${item%%$'\t'*}"

        if [[ "$item_id" =~ ^[0-9]+$ ]]; then
            printf '%s\n' "$item" | cliphist decode | wl-copy
        fi
    fi

fi

# Eliminar miniaturas de elementos que ya no existen
if [[ -d "$thumbnail_dir" ]]; then
    cliphist_ids=$(cliphist list -fields id)

    while IFS= read -r -d '' thumbnail_file; do
        filename="${thumbnail_file##*/}"
        item_id="${filename%%.*}"

        if ! grep -Fxq -- "$item_id" <<< "$cliphist_ids"; then
            rm -f -- "$thumbnail_file"
        fi
    done < <(find "$thumbnail_dir" -type f -print0)
fi
