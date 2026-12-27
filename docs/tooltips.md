# Tooltips

Omarchy uses one tooltip surface for its bar popup, `PanelToolTip`, `HoverCard`, and Qt Quick Controls `ToolTip` (`shell/styles/Omarchy/ToolTip.qml`). The surface follows the current tooltip palette, theme border specification and shadow, configured font and scale. Text wraps at a bounded width. Short opacity transitions use `Style.duration`, so disabling compositor animations also disables tooltip motion.

## Ordinary hints

Existing `Button.tooltipText`, `PanelToolTip`, and Qt Controls `ToolTip.text` consumers keep their APIs. Plain hints do not take keyboard focus and treat their text as plain text. Other controls retain the Fusion style.

```qml
Button {
  text: "Refresh"
  tooltipText: "Refresh the current view"
}
```

## Interactive content

Use `HoverCard` only when a hint needs controls. Its content is loaded when shown and destroyed when closed. Moving from the source into the card keeps it open; leaving both closes it after a short grace period. Hover does not take focus, and clicking a control in the card does not hold it open once the pointer leaves; keyboard use inside it does. Call `openForKeyboard()` from a keyboard action to enter the card, whether or not hovering already opened it, use Tab between controls, and Escape to close. Qt Popup manages focus restoration, including clicks on another control.

```qml
Button {
  id: source
  text: "Details"
  focusable: true
  Keys.onReturnPressed: details.openForKeyboard()
  // Omarchy's Button emits hovered(bool) as a signal; a HoverHandler gives
  // the card a property to follow.
  HoverHandler { id: sourceHover }
  HoverCard {
    id: details
    parent: source
    sourceHovered: sourceHover.hovered
    content: Component {
      Button { text: "Open details"; focusable: true; onClicked: openDetails() }
    }
  }
}
```

No rich card, extra window, timer, or content tree is created for an ordinary hint. The card's delay timers run only around an interaction; the preference reader uses a file-change signal.

## Appearance preferences

The optional `${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/tooltips.json` file applies to the bar popup, `PanelToolTip`, `HoverCard`, and Qt Quick Controls `ToolTip` in the shell. Missing settings inherit the theme:

```json
{"shape":"theme","borderMode":"theme","borderColor":"#ffffff"}
```

`shape` accepts `theme`, `square`, or `rounded`. `borderMode` accepts `theme`, `transparent`, or `custom`; custom colors must be `#RRGGBB`. Overrides preserve the theme's border widths. Theme mode preserves gradients and follows subsequent theme changes. Invalid updates retain the last valid appearance; deleting the file restores defaults. Writers should replace the JSON file atomically. These settings never rewrite a theme or Hyprland configuration.

## Launched and independent applications

`shell/shell.qml` declares the `RespectSystemStyle` pragma, and `omarchy-launch-shell` selects the Omarchy Qt Quick Controls style for the shell process with `QML_IMPORT_PATH`, `QT_QUICK_CONTROLS_STYLE`, and `QT_QUICK_CONTROLS_FALLBACK_STYLE`. The style needs Quickshell, so the launcher keeps the caller's values as `OMARCHY_CHILD_*` and `Util.childEnvPrefix()` restores or unsets them for applications launched through `Util.execDetached()` and `Util.execArgv()`.

Independent applications therefore keep their own tooltips. Quickshell forces the Fusion style on an entrypoint that does not declare `RespectSystemStyle`, so even another Quickshell application given the same environment is unaffected unless it opts in.

## Validation

`bash test/shell.d/tooltips-test.sh` covers native styling, wrapping, theme changes, lazy card lifetime, Qt input events, focus, cancellation, motion, atomic preference changes, the independent application boundary, and the environment launched applications inherit. An offscreen input test does not replace real Wayland/manual validation.
