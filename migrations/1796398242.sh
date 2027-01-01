echo "Remove the Nautilus extensions Omarchy used to install"

# Leave user-edited extensions and unrelated files in place.
extensions_dir="${XDG_DATA_HOME:-$HOME/.local/share}/nautilus-python/extensions"

remove_omarchy_extension() {
  local name="$1" file actual_hash expected
  shift
  file="$extensions_dir/$name"
  [[ -f $file ]] || return 0
  actual_hash="$(sha256sum -- "$file" | cut -d' ' -f1)"
  for expected in "$@"; do
    if [[ $actual_hash == "$expected" ]]; then
      rm -- "$file"
      return 0
    fi
  done
}

remove_omarchy_extension localsend.py c5b2ddaf1bb5ae6fa3b21da8ae13215877db504effe6d088db3b1618bb47205a
remove_omarchy_extension transcode.py   4f4428a741325d9c776f3c28884c8a21e96bcd52c65949b16dca21ea1d5ae819   b2c334ce360e9a5ff86a42017f783dc634f216aab3312c54d3fe78370fa1ccdb
