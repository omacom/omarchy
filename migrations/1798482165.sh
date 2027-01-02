echo "Install bubblewrap, which theme images and videos are now decoded inside"

# A bubblewrap-git build, or any package that provides bubblewrap, already
# satisfies the dependency; omarchy-pkg-add asks pacman for the exact package
# and pacman would decline its conflict under --noconfirm.
if ! pacman -T -- bubblewrap >/dev/null 2>&1; then
  omarchy-pkg-add bubblewrap
fi
