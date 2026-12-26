echo "Remove the leftover Voxtype install invitation"

# Only the hook as Omarchy 4.0 copied it, whose command no longer exists.
hook="$HOME/.config/omarchy/hooks/post-update.d/install-voxtype.hook"
if [[ -f $hook && ! -L $hook ]]; then
  case $(sha256sum <"$hook") in
  2e20b0aa831f2dacc0e4c575a38e2340ffe71aebebc831b54095d643375e9a24* | 3c39b21c04cd917bda55248ab89d21c3b3e4b284fe4b772d171e9b870fdba0f5*)
    rm "$hook"
    ;;
  esac
fi
