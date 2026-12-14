import QtQuick
import Quickshell
import qs.Commons

ShellRoot {
  id: root

  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string fifoDir: Quickshell.env("OMARCHY_SUDO_TEST_DIR")
  property var failures: []
  property int checks: 0
  property var agent: null

  Item { id: host }

  function check(condition, message) {
    checks += 1
    if (!condition) failures.push(message)
  }

  // The card would take the real desktop's keyboard, so its window stays
  // hidden; the card's state is what's checked.
  function hideWindow(service) {
    var objects = service.data || []
    for (var i = 0; i < objects.length; i++) {
      if (objects[i].exclusionMode !== undefined) objects[i].visible = false
    }
  }

  function ask(fifo, armed) {
    return agent.queueSudo({ fifo: fifoDir + "/" + fifo, command: "sudo pacman -Syu", armed: armed, agent: "claude\tClaude\t0" })
  }

  function run() {
    var component = Qt.createComponent("file://" + rootPath + "/shell/plugins/polkit/PolkitAgent.qml", Component.PreferSynchronous)
    if (component.status !== Component.Ready) throw new Error(component.errorString())
    agent = component.createObject(host)
    if (!agent) throw new Error(component.errorString())
    hideWindow(agent)

    ask("typed", false)
    check(agent.dialogVisible && agent.sudoRequest !== null, "a sudo with no terminal takes the card")
    check(agent.labelProgram === "sudo pacman -Syu", "the card shows the command sudo runs")
    check(agent.authorizationLabel("") === I18n.t("polkit.sudoAgent").replace("%1", "Claude"), "the card names the agent asking")
    check(!agent.sudoArmed, "a sudo the key service isn't waiting for offers no key")
    check(faceKey() === "ignored", "the Copilot key does not answer an unarmed sudo")

    ask("cancelled", true)
    check(agent.sudoRequest.fifo.endsWith("/typed"), "a second sudo waits its turn")
    agent.dropSudo(fifoDir + "/nothing")
    check(agent.sudoQueue.length === 1, "dropping an unknown sudo leaves the queue alone")

    typeInto("hunter2")
    agent.submitResponse()
    check(agent.sudoRequest.fifo.endsWith("/cancelled"), "the next sudo takes the card once one is answered")
    check(agent.sudoArmed, "a sudo the key service waits for offers the key")
    agent.cancelRequest()

    ask("gone", true)
    agent.dropSudo(fifoDir + "/gone")
    check(agent.sudoRequest === null && !agent.dialogVisible, "a sudo that went away takes its card down")

    agent.queueSudo({ fifo: fifoDir + "/ssh", command: "sudo ls", armed: true, agent: "", remote: "alba" })
    check(agent.authorizationLabel("") === I18n.t("polkit.sudoRemote").replace("%1", "alba"),
      "a sudo over SSH names the computer it comes from")
    agent.dropSudo(fifoDir + "/ssh")

    ask("face", true)
    check(agent.errorFlash === true, "the same command asking again soon shakes like a failed attempt")
    typeInto("leftover")
    check(faceKey() === "submitted" && agent.sudoAnswered && agent.dialogVisible && agent.submitted,
      "the Copilot key answers an armed sudo, dropping what was typed, and the card stays as Checking")
    check(faceKey() === "ignored", "a card already answered takes no second press")
    agent.finishSudo()
    check(!agent.dialogVisible, "the card goes once it has shown the answer")
  }

  function faceKey() {
    var objects = agent.data || []
    for (var i = 0; i < objects.length; i++) {
      if (typeof objects[i].faceKey === "function") return objects[i].faceKey()
    }
    throw new Error("no faceKey handler")
  }

  // The typed password is set on the field the card reads.
  function typeInto(text) {
    var stack = [agent]
    while (stack.length > 0) {
      var item = stack.pop()
      if (item.echoMode !== undefined && item.passwordCharacter !== undefined) {
        item.text = text
        return
      }
      var kids = (item.children || []).concat(item.data || [])
      for (var i = 0; i < kids.length; i++) stack.push(kids[i])
    }
    throw new Error("no password field")
  }

  Timer {
    interval: 1
    running: true
    onTriggered: {
      try {
        root.run()
      } catch (error) {
        root.failures.push(String(error))
      }
      root.finish()
    }
  }

  function finish() {
    var payload = JSON.stringify({ ok: root.failures.length === 0, checks: root.checks, failures: root.failures })
    var quoted = "'" + payload.replace(/'/g, "'\\''") + "'"
    Quickshell.execDetached(["bash", "-c", "printf '%s' " + quoted + " > \"$1\"", "_", root.resultPath])
  }
}
