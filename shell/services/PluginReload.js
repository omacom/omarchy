// Running `omarchy plugin update`s, by pid, each holding every plugin reload
// until it ends. A pid that was probed and is gone, or a hold older than ten
// minutes, is dropped, so an update that was killed cannot hold forever.
var updateHoldLimit = 600000

function liveUpdateHolds(holds, probed, alive, now) {
  var live = ({})
  for (var pid in holds) {
    if (probed.indexOf(pid) !== -1 && alive.indexOf(pid) === -1) continue
    if (now - holds[pid] < updateHoldLimit) live[pid] = holds[pid]
  }
  return live
}

if (typeof module !== "undefined") {
  module.exports = {
    updateHoldLimit: updateHoldLimit,
    liveUpdateHolds: liveUpdateHolds
  }
}
