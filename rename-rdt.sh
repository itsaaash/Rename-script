#!/usr/bin/env bash

ROOT="/downloads"

find "$ROOT" -mindepth 1 -maxdepth 2 -type d | while read -r DIR; do
    BASENAME=$(basename "$DIR")

    # Match RDT hash folders
    if [[ "$BASENAME" =~ ^[a-f0-9]{40}$ ]]; then

        FILE=$(find "$DIR" -type f \
            \( -iname "*.mkv" -o -iname "*.mp4" -o -iname "*.avi" \) \
            | head -n1)

        [ -z "$FILE" ] && continue

        NAME=$(basename "$FILE")

        # TV show
        if [[ "$NAME" =~ ^(.+)[[:space:]]-[[:space:]]S[0-9]+E[0-9]+ ]]; then
            TITLE="${BASH_REMATCH[1]}"

        # Movie
        elif [[ "$NAME" =~ ^(.+)[[:space:]]\(([0-9]{4})\) ]]; then
            TITLE="${BASH_REMATCH[1]} (${BASH_REMATCH[2]})"

        else
            TITLE="${NAME%%.*}"
        fi

        TITLE=$(echo "$TITLE" | sed 's/[\/:*?"<>|]//g')

        echo "Renaming:"
        echo "  $BASENAME"
        echo "  -> $TITLE"

        mv "$DIR" "$(dirname "$DIR")/$TITLE"
    fi
done