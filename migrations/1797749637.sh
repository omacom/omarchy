echo "Match LocalSend's running window to its launcher"

# The packaged localsend.desktop ships no StartupWMClass, so the dock cannot
# match the window's app id org.localsend.localsend_app. The launcher setup
# flow now shadows it with a managed user copy carrying the class on every
# setup, fresh installs included, so this migration only runs that flow.
omarchy-refresh-applications
