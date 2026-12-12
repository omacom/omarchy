# Core Linux-on-Android (GKI kernel) system defaults: disable PrivateUsers in
# services that fail under Android GKI userns restrictions, bind seatd to VT1,
# and install Android module depmod and polkit defaults.
if omarchy-hw-aarch64-android; then
  src="$OMARCHY_PATH/default/android/core"
  while IFS= read -r -d '' file; do
    rel=${file#"$src/"}
    mode=$(stat -c '%a' "$file")
    install -D -o 0 -g 0 -m "$mode" "$file" "/$rel"
  done < <(find "$src" -type f -print0 | sort -z)
fi
