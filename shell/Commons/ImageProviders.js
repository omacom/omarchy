// Quickshell's icon and tray providers call QIcon, whose theme cache
// is shared with the GUI thread, so keep these loads on that thread.
function loadsOffThread(url) {
  return !/^image:\/\/(?:[^/?#]*@)?(?:icon|qspixmap)(?=[:/?#]|$)/i.test(String(url || ""))
}

if (typeof module !== "undefined") {
  module.exports = { loadsOffThread: loadsOffThread }
}
