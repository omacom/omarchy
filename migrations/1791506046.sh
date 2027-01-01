echo "Remove the leftover Voxtype install invitation"

hook="$HOME/.config/omarchy/hooks/post-update.d/install-voxtype.hook"
[[ -f $hook && ! -L $hook ]] || exit 0

# An edited hook can still have the invitation title. Match the copies from 3.8, 4.0.0 and 4.0.1–4.0.6.
case $(sha256sum <"$hook") in
  c10220bbdbb5e0c21a7531f5564262e938f045da1cbc4cd93c4ade0754760416* | \
    3c39b21c04cd917bda55248ab89d21c3b3e4b284fe4b772d171e9b870fdba0f5* | \
    2e20b0aa831f2dacc0e4c575a38e2340ffe71aebebc831b54095d643375e9a24*)
    rm -f "$hook"
    ;;
esac
