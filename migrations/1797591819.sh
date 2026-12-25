echo "Remove Pinta and its .NET runtime"

omarchy-pkg-drop pinta

# Only drop .NET runtimes if nothing else on the system still requires them.
for pkg in dotnet-runtime dotnet-runtime-10.0; do
  if [[ $(pacman -Qq "$pkg" 2>/dev/null || true) == "$pkg" ]] &&
    pacman -Rs --print "$pkg" >/dev/null 2>&1; then
    omarchy-pkg-drop "$pkg"
  fi
done
