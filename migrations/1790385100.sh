echo "Repair a corrupt passwordless default keyring before session apps use it"

# Existing installs can already be stuck on a cleartext file poisoned by a
# multi-line secret, or on a password-protected default that autologin cannot
# unlock. Enable the early session repair and run it once now. The repair never
# removes keyring password protection on its own; when it finds a
# password-protected default it says so and asks the user to run
# 'omarchy-keyring-repair --reset'.
omarchy-keyring-repair

omarchy-keyring-repair --enable
