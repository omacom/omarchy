import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons

// The plugin's service, one for the whole shell: the coding models the agents
// panel shows, followed from the files omarchy-models writes under
// ~/.local/state/omarchy/agent-local/: this machine's models, the catalog's
// recipes, and the models other machines share on the tailnet. Setups started
// from the agents panel run from here too, so they carry on while it's closed.
Item {
  id: root
  visible: false

  property var shell: null

  readonly property string home: Quickshell.env("HOME") || ""

  // The states the engine writes a model in; a file with any other is half written.
  readonly property var units: ["installing", "active", "activating", "inactive", "failed", "deactivating", "removing"]

  // What omarchy-models runs here, followed even before the agents panel's
  // content has been built.
  property var localModel: ({})

  FileView {
    id: localModelFile
    path: root.home + "/.local/state/omarchy/agent-local/status.json"
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.parseLocalModel(text())
  }

  // The catalog's recipes as this machine sees them (fits, best, installed),
  // which the agents panel's + offers from. Null means no listing has loaded.
  property var localRecipes: null

  FileView {
    id: localRecipesFile
    path: root.home + "/.local/state/omarchy/agent-local/list.json"
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: {
      try {
        var parsed = JSON.parse(text())
        if (Array.isArray(parsed)) root.localRecipes = parsed
      } catch (e) {
        // A half-written listing keeps the last good one.
      }
    }
  }

  // Rewrites the listing and status, which a package upgrade may have
  // changed. On a fresh account neither file exists until this first run, and
  // a missing file can't be watched, so both are loaded once it finishes.
  function refreshLocal() {
    if (!localRefresh.running) localRefresh.running = true
  }

  Process {
    id: localRefresh
    command: ["omarchy-models", "refresh", "--quiet"]
    onExited: {
      localRecipesFile.reload()
      localModelFile.reload()
    }
  }

  // Models other machines share on the tailnet, as omarchy-models
  // network last surveyed them: running, stopped, or offline with the host
  // away. The survey runs while the agents panel is open; this only follows
  // its file.
  property var networkModels: ({})
  // The last survey's models, but for when each was last seen, which every
  // survey moves on: an unchanged tailnet leaves the agents panel's lines alone.
  property string networkKey: ""
  // Whether this machine can share its own models: Tailscale running with
  // MagicDNS and HTTPS certificates, as the last survey found it.
  property bool canShare: false

  FileView {
    id: networkFile
    path: root.home + "/.local/state/omarchy/agent-local/network.json"
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.parseNetwork(text())
  }

  // How many machines use each shared model, as omarchy-models's share
  // proxy counts them: those whose request it served in the last five
  // minutes. The proxy rewrites the file only when a count changes.
  property var shareClients: ({})

  FileView {
    id: clientsFile
    path: root.home + "/.local/state/omarchy/agent-local/clients.json"
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.shareClients = root.parseClients(text())
    // No proxy running, so nobody is using anything.
    onLoadFailed: root.shareClients = ({})
  }

  function parseClients(content) {
    try {
      var models = JSON.parse(content).models
      var counts = {}
      if (models && typeof models === "object" && !Array.isArray(models))
        for (var id in models)
          if (Number.isInteger(models[id]) && models[id] > 0) counts[id] = models[id]
      return counts
    } catch (e) {
      return {}
    }
  }

  function refreshNetwork() {
    if (!networkRefresh.running) networkRefresh.running = true
  }

  Process {
    id: networkRefresh
    command: ["omarchy-models", "network", "--write"]
    // A first survey creates the file, which can't be watched before it exists.
    onExited: networkFile.reload()
  }

  // Models served on this machine by something other than Omarchy (vLLM,
  // Ollama, a container), as omarchy-models discover last found them. The
  // agents panel offers those not added yet; an added one is in status.json.
  property var discoveredModels: ({})

  FileView {
    id: discoveredFile
    path: root.home + "/.local/state/omarchy/agent-local/discovered.json"
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.discoveredModels = root.parseDiscovered(text())
  }

  function parseDiscovered(content) {
    try {
      var found = JSON.parse(content)
      var models = {}
      for (var id in found.models)
        if (found.models[id].id === id && found.models[id].added !== true) models[id] = found.models[id]
      return models
    } catch (e) {
      return root.discoveredModels
    }
  }

  // Nothing says when a program starts listening, so the kernel's own table is
  // read once a minute, in this process: only a listener that came or went
  // starts a look, which costs nothing while nothing changes. Those on ports
  // the kernel hands out come and go with every browser and build, so one
  // there counts once it has lasted from one reading to the next, as a
  // container published on such a port does. A server that's
  // still loading its model holds its port long before it answers, so it's
  // looked for again, less and less often.
  property string listeners: "unread"
  property var lastListeners: null
  property int discoverRetries: 0
  // A listener that changed while a look was under way, which may have missed it.
  property bool discoverAgain: false

  function readListeners(tables) {
    var found = {}
    tables.join("\n").split("\n").forEach(function(row) {
      // Every connection has a row: a busy proxy's thousands are passed over before the costly split.
      if (row.indexOf(" 0A ") < 0) return
      var fields = row.trim().split(/\s+/)
      if (fields[3] !== "0A") return
      var port = fields[1].split(":").pop()
      found[port + "/" + fields[9]] = parseInt(port, 16)
    })
    return found
  }

  // `before` is the reading before this one, or null for the first, which
  // takes everything as it is.
  function listenerKey(found, before) {
    return Object.keys(found).filter(function(id) { return found[id] < 32768 || !before || id in before }).sort().join(" ")
  }

  function noteListeners() {
    var found = readListeners([tcpFile.text(), tcp6File.text()])
    var key = listenerKey(found, lastListeners)
    lastListeners = found
    if (key === listeners) return
    listeners = key
    discoverRetry.stop()
    discoverRetries = 0
    if (discoverProcess.running) discoverAgain = true
    else discover()
  }

  FileView { id: tcpFile; path: "/proc/net/tcp"; blockAllReads: true; printErrors: false }
  FileView { id: tcp6File; path: "/proc/net/tcp6"; blockAllReads: true; printErrors: false }

  Timer {
    interval: 60000
    running: true
    repeat: true
    onTriggered: {
      tcpFile.reload()
      tcp6File.reload()
      root.noteListeners()
    }
  }

  function discover() {
    if (!discoverProcess.running) discoverProcess.running = true
  }

  Timer {
    id: discoverRetry
    onTriggered: root.discover()
  }

  Process {
    id: discoverProcess
    // An engine from before discovery refuses the command, and nothing is offered.
    command: ["omarchy-models", "discover", "--write"]
    stdout: StdioCollector { id: discoverOutput; waitForEnd: true }
    onExited: function(exitCode) {
      if (root.discoverAgain) {
        root.discoverAgain = false
        Qt.callLater(root.discover)
      }
      if (exitCode !== 0) return
      discoveredFile.reload()
      root.finishDiscover(discoverOutput.text)
    }
  }

  function finishDiscover(output) {
    var found
    try { found = JSON.parse(output) } catch (e) { return }
    if (found.fresh && found.fresh.length > 0) notifyModelsFound(found.fresh)
    if (found.pending !== true) {
      // Loaded: another model loaded later gets its own looks.
      discoverRetry.stop()
      discoverRetries = 0
    } else if (!discoverRetry.running && discoverRetries < 6) {
      discoverRetry.interval = 15000 * Math.pow(2, discoverRetries)
      discoverRetries++
      discoverRetry.restart()
    }
  }

  // Each is news once, ever, all of a look's in one notification. Nothing is
  // added until it's chosen in the panel this opens.
  function notifyModelsFound(models) {
    var title = models.length === 1 ? I18n.t("localModels.found").arg(models[0].name) : I18n.tn("localModels.foundSeveral", models.length).arg(I18n.formatNumber(models.length))
    Util.execArgv(["bash", "-c",
      'exec omarchy-notification-send -g 󰚩 --image "$(omarchy-agent-logo "$1")" "$2" "$3" --exec omarchy-shell omarchy.agents add',
      "notify", String(models[0].vendor || "local"), title, I18n.t("localModels.foundBody")])
  }

  // Adding one asks its server what it serves again, then writes status.json,
  // where its line comes from. The model being added, while that runs, and
  // why the last one couldn't be.
  property string addingId: ""
  property var addFailure: null

  function addDiscovered(id) {
    if (addProcess.running) return
    addFailure = null
    addingId = id
    addProcess.command = ["bash", "-c", "exec omarchy-models add \"$1\" 2>&1 </dev/null", "add", id]
    addProcess.running = true
  }

  Process {
    id: addProcess
    stdout: StdioCollector { id: addOutput; waitForEnd: true }
    onExited: function(exitCode) {
      if (exitCode !== 0) root.addFailure = { id: root.addingId, message: root.errorMessage(addOutput.text) }
      root.addingId = ""
      localModelFile.reload()
      discoveredFile.reload()
    }
  }

  // Pairing with a model another machine shares runs here, not in a terminal,
  // so the agents panel stays open on it: with no terminal, omarchy-models
  // pair trusts a host met for the first time and asks nothing, so it pairs
  // or fails with a reason. One at a time; the model being paired, while it
  // runs.
  property string pairingId: ""
  // A pairing that failed, by model: the reason's first line and all that
  // pair printed. Kept until the model is paired again or the shell restarts.
  property var pairFailures: ({})

  function dismissPairFailure(id) {
    if (!pairFailures[id]) return
    var failures = Object.assign({}, pairFailures)
    delete failures[id]
    pairFailures = failures
  }

  function pair(model) {
    if (pairProcess.running) return
    var id = model.host + "/" + model.recipe
    dismissPairFailure(id)
    pairingId = id
    // A host already paired for another model is found by its tailnet name
    // too, and connects this one with no SSH.
    pairProcess.command = ["bash", "-c", "exec omarchy-models pair \"$1\" \"$2\" 2>&1", "pair", String(model.dns || model.host), String(model.recipe)]
    pairProcess.running = true
  }

  Process {
    id: pairProcess
    stdout: StdioCollector { id: pairOutput; waitForEnd: true }
    onExited: function(exitCode) {
      var id = root.pairingId
      if (exitCode !== 0) {
        var failures = Object.assign({}, root.pairFailures)
        failures[id] = { message: root.errorMessage(pairOutput.text), output: pairOutput.text }
        root.pairFailures = failures
      }
      root.pairingId = ""
      networkFile.reload()
    }
  }

  // The reason omarchy-models gives, which it prints as "Error: " and
  // a first line saying what went wrong; empty when it gave none.
  function errorMessage(output) {
    var lines = String(output || "").split("\n")
    for (var i = lines.length - 1; i >= 0; i--)
      if (lines[i].indexOf("Error: ") === 0) return lines[i].slice(7).trim()
    return ""
  }

  // Setting a model up runs here too, never in a terminal: a first one
  // installs Podman, asking for the password through polkit, before its
  // download starts in the background. Until status.json lists the setup,
  // the agents panel draws its setup from this: installing, or why it failed.
  property var settingUp: null
  property var setupFailure: null
  // Setups chosen while another was still starting, which run in turn.
  property var setupQueue: []
  // Recipes whose detached setup just handed off, until status.json reloads with them.
  property var handingOff: []

  property string setupOutput: ""

  // One setup starts at a time. Another chosen meanwhile, while the first
  // asks for the password and installs Podman, waits on a line of its own.
  function setUp(recipe) {
    if (!recipe) return
    var setup = { recipe: String(recipe.id), name: recipe.name || String(recipe.id), vendor: recipe.vendor || "", kind: recipe.kind || "text", since_ms: Date.now(), installing: false }
    if (!settingUp) {
      startSetup(setup)
    } else if (setup.recipe !== settingUp.recipe && !setupQueue.some(function(queued) { return queued.recipe === setup.recipe })) {
      setupQueue = setupQueue.concat([setup])
    }
  }

  function startSetup(setup) {
    setupFailure = null
    setupOutput = ""
    settingUp = Object.assign({}, setup, { since_ms: Date.now() })
    setupProcess.command = ["bash", "-c", "exec omarchy-models use --detach \"$1\" 2>&1", "use", setup.recipe]
    setupProcess.running = true
  }

  function unqueueSetup(recipe) {
    setupQueue = setupQueue.filter(function(queued) { return queued.recipe !== recipe })
  }

  // omarchy-models says "Installing …" before it asks for the password,
  // and only on a first setup: until then the line just says it's starting.
  function setupLine(line) {
    setupOutput += line + "\n"
    if (settingUp && !settingUp.installing && line.indexOf("Installing ") === 0)
      settingUp = Object.assign({}, settingUp, { installing: true })
  }

  // A dismissed password dialog (pkexec's 126) is a change of mind, not a
  // failure: the offer comes back as it was. Either way the setups waiting
  // behind it would stop at the same place, so they go too; once it hands
  // off to the background, the next one starts. Returns that next one.
  function finishSetup(exitCode) {
    if (exitCode === 0 && settingUp && handingOff.indexOf(settingUp.recipe) < 0)
      handingOff = handingOff.concat([settingUp.recipe])
    else if (exitCode !== 0 && exitCode !== 126 && settingUp)
      setupFailure = Object.assign({}, settingUp, { message: errorMessage(setupOutput) || I18n.t("localModels.setupFailed"), output: setupOutput })
    settingUp = null
    var next = exitCode === 0 ? setupQueue[0] || null : null
    setupQueue = next ? setupQueue.slice(1) : []
    return next
  }

  function dismissSetupFailure() {
    setupFailure = null
  }

  // The lines setups have before status.json lists them, shaped like the
  // installing rows omarchy-local-ai writes: the one starting, or the one that
  // failed, and those waiting their turn.
  function setupRows() {
    var rows = []
    var row = function(setup, phase) {
      return {
        recipe: setup.recipe, name: setup.name, vendor: setup.vendor, kind: setup.kind, unit: "installing", fits: true,
        since_ms: setup.since_ms, error: phase === "failed" ? setup.message : "", output: phase === "failed" ? setup.output : "",
        panelSetup: true, install: { phase: phase }
      }
    }
    if (settingUp) rows.push(row(settingUp, settingUp.installing ? "dependencies" : "starting"))
    else if (setupFailure) rows.push(row(setupFailure, "failed"))
    for (var i = 0; i < setupQueue.length; i++) rows.push(row(setupQueue[i], "waiting"))
    return rows
  }

  Process {
    id: setupProcess
    stdout: SplitParser { onRead: function(line) { root.setupLine(line) } }
    onExited: function(exitCode) {
      var next = root.finishSetup(exitCode)
      localModelFile.reload()
      root.refreshLocal()
      if (next) root.startSetup(next)
    }
  }

  function parseNetwork(content) {
    try {
      var parsed = JSON.parse(content)
      if (!parsed || typeof parsed.models !== "object" || Array.isArray(parsed.models)) return
      var models = {}
      for (var id in parsed.models) {
        var model = parsed.models[id]
        if (!model || model.id !== id || id !== model.host + "/" + model.recipe) return
        if (root.units.indexOf(model.unit) < 0) return
        models[id] = model
      }
      var key = JSON.stringify(models, function(field, value) { return field === "last_seen_ms" ? undefined : value })
      if (key !== root.networkKey) {
        root.networkKey = key
        root.networkModels = models
      }
      root.canShare = parsed.can_share === true
    } catch (e) {
      // A missing or partially written survey keeps the last good one.
    }
  }

  function parseLocalModel(content) {
    try {
      var parsed = JSON.parse(content)
      if (!parsed || typeof parsed !== "object" || Array.isArray(parsed)) return
      if (!parsed.models || typeof parsed.models !== "object" || Array.isArray(parsed.models)) return
      for (var id in parsed.models) {
        var model = parsed.models[id]
        if (!model || model.recipe !== id || id === "") return
        if (root.units.indexOf(model.unit) < 0) return
      }
      root.noteReadyModels(parsed.models)
      root.noteLaunchableModels(parsed.models)
      root.noteSharedModels(parsed.models)
      if (root.handingOff && root.handingOff.length > 0)
        root.handingOff = root.handingOff.filter(function(recipe) { return !parsed.models[recipe] })
      root.localModel = parsed
    } catch (e) {
      // A missing or partially written file leaves the last good state intact.
    }
  }

  // A coding model set up here says so once it has downloaded and loaded, as
  // an agent does once it's signed in, and clicking it opens an agent on it.
  // Only a model seen installing counts, so starting one already set up is
  // quiet; one that ends stopped (no memory to start it now) or failed isn't
  // ready. An image, video or music model isn't for coding, so says nothing.
  property var installingModels: ({})

  function noteReadyModels(models) {
    var installing = {}
    for (var id in installingModels) {
      var model = models[id]
      if (!model) continue
      if (model.unit === "active" && model.sub_state === "running" && model.kind === "text") notifyModelReady(model)
      else if (model.unit === "installing" || model.unit === "activating") installing[id] = true
    }
    for (var next in models)
      if (models[next].unit === "installing") installing[next] = true
    installingModels = installing
  }

  // A model that is set up has a launcher of its own, which
  // omarchy-models-launchers draws. omarchy-models runs that after
  // a setup or a removal it waited for, but a setup started here carries on
  // in the background, so the launcher is added when the model stops
  // installing. A setup that finished while the shell wasn't watching gets
  // its launcher from the first reading; with no models there is nothing to
  // sync.
  property string launchableModels: ""

  function noteLaunchableModels(models) {
    var ids = []
    for (var id in models)
      if (models[id].unit !== "installing" && models[id].unit !== "removing") ids.push(id)
    var key = ids.sort().join("\n")
    if (key !== launchableModels) syncLaunchers()
    launchableModels = key
  }

  // Sharing starts and stops the share proxy, which makes and removes
  // clients.json, a file that can't be watched before it exists, so it's read
  // again whenever which models are shared changes.
  property string sharedModels: ""

  function noteSharedModels(models) {
    var key = Object.keys(models).filter(function(id) { return models[id].shared === true }).sort().join("\n")
    if (key === sharedModels) return
    sharedModels = key
    clientsFile.reload()
  }

  function syncLaunchers() {
    Util.execArgv(["omarchy-models-launchers"])
  }

  function notifyModelReady(model) {
    Util.execArgv(["bash", "-c",
      'exec omarchy-notification-send --sticky -g 󰚩 --image "$(omarchy-agent-logo "$1")" "$(omarchy-i18n agents.readyToCode "$2")" "$(omarchy-i18n agents.readyToCodeBody)" --exec omarchy-agent --local-model "$3"',
      "notify", String(model.vendor || "local"), String(model.name || model.recipe), String(model.recipe)])
  }



  // What each running model holds now, by recipe, as the engine measures it:
  // an idle model may hold much less than it took to load. Empty where the
  // engine can't say. Memory has no change signal, so it's read only when a
  // panel showing it asks, while that panel is open.
  property var modelMemory: ({})

  function readMemory() {
    var models = localModel.models || {}
    var running = Object.keys(models).some(function(id) { return ["active", "activating", "deactivating"].indexOf(models[id].unit) >= 0 })
    if (!running) modelMemory = ({})
    else if (!memoryProcess.running) memoryProcess.running = true
  }

  Process {
    id: memoryProcess
    command: ["omarchy-models", "memory", "--json"]
    stdout: StdioCollector {
      onStreamFinished: root.modelMemory = root.parseModelMemory(text)
    }
  }

  function parseModelMemory(content) {
    try {
      var parsed = JSON.parse(content)
      var held = {}
      if (parsed && typeof parsed === "object" && !Array.isArray(parsed))
        for (var id in parsed)
          if (typeof parsed[id] === "number" && parsed[id] >= 0) held[id] = parsed[id]
      return held
    } catch (e) {
      return {}
    }
  }

  // The memory free for a model to start in, as the engine judges it:
  // what's available plus the GPU memory the driver can reclaim. Read only
  // when asked, by a panel offering models while it's open; -1 until then.
  property real memoryFreeGib: -1

  function readFreeMemory() {
    meminfoFile.reload()
  }

  function parseFreeMemory(content) {
    var fields = {}
    var rows = String(content || "").split("\n")
    for (var i = 0; i < rows.length; i++) {
      var match = rows[i].match(/^(\w+):\s+(\d+) kB/)
      if (match) fields[match[1]] = Number(match[2])
    }
    if (fields.MemAvailable === undefined) return -1
    return (fields.MemAvailable + (fields.GPUReclaim || 0)) / (1024 * 1024)
  }

  FileView {
    id: meminfoFile
    path: "/proc/meminfo"
    printErrors: false
    onLoaded: root.memoryFreeGib = root.parseFreeMemory(text())
  }

  // The listing is read fresh as the shell starts: a fresh account doesn't
  // have one yet, and an upgrade may have changed it.
  Component.onCompleted: {
    refreshLocal()
    noteListeners()
  }
}
