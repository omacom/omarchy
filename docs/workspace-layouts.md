# Workspace layouts

Omarchy supports the `dwindle`, `floating`, and `scrolling` workspace layouts. Set `OMARCHY_WORKSPACE_LAYOUTS` in `~/.config/uwsm/env.d/` to a comma-separated subset to limit the choices for that login session. For example, `export OMARCHY_WORKSPACE_LAYOUTS=scrolling` leaves scrolling as the only layout; `export OMARCHY_WORKSPACE_LAYOUTS=dwindle,scrolling` keeps both tiled layouts.

The order in the value controls the cycle order for Super + L and Super + Alt + L. The default installation leaves the variable unset, so all three layouts remain available. Restart the session after changing the value. Saved choices for disabled layouts are ignored while the option is disabled and work again when it is re-enabled.
