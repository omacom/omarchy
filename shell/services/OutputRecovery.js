// Qt can expose both a nameless placeholder and Hyprland's FALLBACK output.
// Neither means the user has a display again.
function initialState() {
  return { seen: false, pending: false, connected: false }
}

function update(state, screens) {
  var connected = screens.some(function(screen) {
    return screen.name && screen.name !== "FALLBACK" && screen.width > 0 && screen.height > 0
  })
  return {
    seen: state.seen || connected,
    pending: state.pending || (state.seen && !connected),
    connected: connected
  }
}
