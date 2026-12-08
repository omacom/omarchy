echo "Re-point pre-4.6 monitor identities in the per-monitor workspace state file"

# The 4.6 identity change (#18753) left every 4.5-era block held by a
# name-based identity no monitor matches - eDP-1, DP-2, FALLBACK - so each
# monitor took a fresh block at first boot and workspace numbers moved: the
# bar showed duplicate numbered pills, and state pinned to absolute workspace
# ids landed on the wrong block. The repair rewrites each legacy identity to
# the connected monitor's description, block included, and leaves lines whose
# monitor is not connected for the runtime reclaim.
#
# Exits 75 while hyprctl is unreachable (no graphical session yet), so the
# migration stays pending and runs from the login-time migrator instead.
omarchy-hyprland-monitor-workspaces-repair-identities
