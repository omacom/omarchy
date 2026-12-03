echo "Remove orphaned EOL .NET 2.1 packages left by legacy Apple Silicon installs"

# Legacy omarchy-aarch64 published dotnet-runtime-2.1 and dotnet-sdk-2.1 from
# AUR before Pinta moved to dotnet-core-bin (.NET 10). Re-check orphans on each
# step so dropping the SDK also clears the runtime once nothing requires it.
for pkg in dotnet-sdk-2.1 dotnet-runtime-2.1; do
  orphans=$(pacman -Qdtq 2>/dev/null || true)
  if grep -Fxq "$pkg" <<<"$orphans"; then
    omarchy-pkg-drop "$pkg" || true
  fi
done
