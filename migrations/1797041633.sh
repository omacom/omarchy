echo "Install the Capitaine cursor theme"

# The base package list seeds capitaine-cursors on fresh installs. Without it
# here, an existing install selects a cursor theme that is not installed.
omarchy-pkg-present capitaine-cursors || omarchy-pkg-add capitaine-cursors
