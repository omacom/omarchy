echo "Add Russian names to Omarchy's installed launchers"

for launcher in omarchy-browser omarchy-terminal omarchy-launch-editor omarchy-agent "Activity Monitor"; do
  shipped="$OMARCHY_PATH/applications/$launcher.desktop"
  installed="$HOME/.local/share/applications/$launcher.desktop"
  [[ -f $shipped && -f $installed && ! -L $installed && -w $installed ]] || continue

  english=$(sed -n '/^Name=/{p;q;}' "$shipped")
  russian=$(sed -n '/^Name\[ru\]=/{p;q;}' "$shipped")
  [[ -n $english && -n $russian ]] || continue

  # Desktop actions have names of their own. Only update the main group.
  line=$(awk -v english="$english" '
    { sub(/\r$/, "") }
    /^\[/ { main = ($0 == "[Desktop Entry]") }
    main && /^[[:blank:]]*Name\[ru\][[:blank:]]*=/ { localized = 1 }
    main && $0 == english { line = NR }
    END { if (line && !localized) print line }
  ' "$installed")
  [[ -n $line ]] || continue

  russian=${russian//\\/\\\\}
  russian=${russian//&/\\&}
  russian=${russian//|/\\|}
  sed -i "${line}s|\r\?$|&\n$russian&|" "$installed"
done
