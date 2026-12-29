.pragma library

// Every line of copy the steps show, by step id. steps.json holds what a step
// is (its keys, sub-tasks, requirements); this holds what it says, as catalog
// keys with their English, so the cards follow the language. `localize` puts
// the two together into the manifest the engine and the cards read.
//
// Keys a card shows ("Super + K") are key names and stay as they are.

// Each step's copy: {title, omi: {ask, ...}, note, cheer, subtasks: {id: label}, remember: [label], link: label}.
function steps(tr) {
  var t = typeof tr === "function" ? tr : function (key, english) { return english }
  return {
    "welcome": {
      title: t("onboarding.welcomeTitle", "Welcome to Omarchy"),
      omi: {
        ask: t("onboarding.welcomeOmiAsk", "Hi, I'm Omi. I can walk you through how Omarchy works.")
      }
    },
    "super-key": {
      title: t("onboarding.superKeyTitle", "Meet the Super key"),
      omi: {
        ask: t("onboarding.superKeyOmiAsk", "Nearly every shortcut starts here.")
      },
      note: t("onboarding.superKeyNote", "The Windows logo key, or ⌘ on a Mac keyboard."),
      cheer: t("onboarding.superKeyCheer", "That's the one!")
    },
    "menu": {
      title: t("onboarding.menuTitle", "Open the Omarchy menu"),
      omi: {
        ask: t("onboarding.menuOmiAsk", "Lost? Start with this menu.")
      },
      cheer: t("onboarding.menuCheer", "Now you know where everything lives."),
      subtasks: {
        "open": t("onboarding.menuTaskOpen", "Open the menu"),
        "close": t("onboarding.menuTaskClose", "Close it again")
      }
    },
    "tiling": {
      title: t("onboarding.tilingTitle", "Launch and tile two apps"),
      omi: {
        ask: t("onboarding.tilingOmiAsk", "Open two. I'll watch them tile.")
      },
      cheer: t("onboarding.tilingCheer", "Look at them tile!"),
      subtasks: {
        "terminal": t("onboarding.tilingTaskTerminal", "Open a terminal"),
        "browser": t("onboarding.tilingTaskBrowser", "Open the browser"),
        "split": t("onboarding.tilingTaskSplit", "Flip the split"),
        "focus": t("onboarding.tilingTaskFocus", "Move focus to the other window")
      }
    },
    "layouts": {
      title: t("onboarding.layoutsTitle", "Tile, scroll or float"),
      omi: {
        ask: t("onboarding.layoutsOmiAsk", "Tile, float or scroll. You pick.")
      },
      cheer: t("onboarding.layoutsCheer", "Three layouts, one key."),
      subtasks: {
        "floating": t("onboarding.layoutsTaskFloating", "Switch to floating"),
        "minimize": t("onboarding.layoutsTaskMinimize", "Minimize a window, then click it in the dock"),
        "scrolling": t("onboarding.layoutsTaskScrolling", "Once more for scrolling"),
        "back": t("onboarding.layoutsTaskBack", "Back to tiling")
      }
    },
    "window-controls": {
      title: t("onboarding.windowControlsTitle", "Close, float and full screen"),
      omi: {
        ask: t("onboarding.windowControlsOmiAsk", "Float it, fill it, close it.")
      },
      cheer: t("onboarding.windowControlsCheer", "Smooth moves!"),
      subtasks: {
        "float": t("onboarding.windowControlsTaskFloat", "Float a window, then tile it again"),
        "fullscreen": t("onboarding.windowControlsTaskFullscreen", "Go full screen, then back"),
        "close": t("onboarding.windowControlsTaskClose", "Close the browser")
      }
    },
    "workspaces": {
      title: t("onboarding.workspacesTitle", "Workspaces"),
      omi: {
        ask: t("onboarding.workspacesOmiAsk", "Each number is its own desktop.")
      },
      cheer: t("onboarding.workspacesCheer", "Two desktops, no sweat."),
      subtasks: {
        "switch": t("onboarding.workspacesTaskSwitch", "Jump to workspace 2"),
        "back": t("onboarding.workspacesTaskBack", "Come back to workspace 1"),
        "move": t("onboarding.workspacesTaskMove", "Send the terminal to workspace 2")
      }
    },
    "clipboard": {
      title: t("onboarding.clipboardTitle", "Copy and paste"),
      omi: {
        ask: t("onboarding.clipboardOmiAsk", "Same keys, even in the terminal.")
      },
      cheer: t("onboarding.clipboardCheer", "Copied and pasted!"),
      subtasks: {
        "copy": t("onboarding.clipboardTaskCopy", "Copy the line below"),
        "paste": t("onboarding.clipboardTaskPaste", "Paste it in the terminal")
      }
    },
    "shortcuts": {
      title: t("onboarding.shortcutsTitle", "Find any shortcut"),
      omi: {
        ask: t("onboarding.shortcutsOmiAsk", "No need to memorize any of it.")
      },
      cheer: t("onboarding.shortcutsCheer", "Now you'll never get lost."),
      subtasks: {
        "open": t("onboarding.shortcutsTaskOpen", "Open the list of every shortcut"),
        "close": t("onboarding.shortcutsTaskClose", "Close it again")
      }
    },
    "theme": {
      title: t("onboarding.themeTitle", "Pick a theme"),
      omi: {
        ask: t("onboarding.themeOmiAsk", "Pick another, or keep yours.")
      },
      cheer: t("onboarding.themeCheer", "Looking good!"),
      subtasks: {
        "open": t("onboarding.themeTaskOpen", "Open the theme picker"),
        "apply": t("onboarding.themeTaskApply", "Pick one and apply it")
      }
    },
    "display": {
      title: t("onboarding.displayTitle", "Display and comfort"),
      omi: {
        ask: t("onboarding.displayOmiAsk", "Find a comfy size.")
      },
      cheer: t("onboarding.displayCheer", "Easy on the eyes."),
      subtasks: {
        "up": t("onboarding.displayTaskUp", "Scale up"),
        "down": t("onboarding.displayTaskDown", "Scale back down"),
        "nightlight": t("onboarding.displayTaskNightlight", "Night light on, then off, from the toggle menu")
      }
    },
    "finish": {
      title: t("onboarding.finishTitle", "You're ready"),
      omi: {
        ask: t("onboarding.finishOmiAsk", "That's the tour! Just remember these.")
      },
      remember: [
        t("onboarding.finishRememberShortcuts", "Every shortcut"),
        t("onboarding.finishRememberMenu", "The Omarchy menu")
      ],
      link: t("onboarding.finishLink", "The manual")
    },
    "card": {
      title: t("onboarding.cardTitle", "Your card"),
      omi: {
        ask: t("onboarding.cardOmiAsk", "All set! I made you a card."),
        saved: t("onboarding.cardOmiSaved", "It's in your Pictures."),
        copied: t("onboarding.cardOmiCopied", "Copied. Paste it anywhere."),
        failed: t("onboarding.cardOmiFailed", "That didn't work. Try again?")
      }
    }
  }
}

// steps.json with its copy filled in: a new manifest, the one given is left
// as it was. A step or sub-task this file has no copy for keeps no title,
// which the engine's validation refuses.
function localize(manifest, tr) {
  var copies = steps(tr)
  var out = JSON.parse(JSON.stringify(manifest))
  out.steps.forEach(function (step) {
    var copy = copies[step.id]
    if (!copy) return
    ;["title", "omi", "note", "cheer"].forEach(function (key) {
      if (copy[key] !== undefined) step[key] = copy[key]
    })
    ;(step.subtasks || []).forEach(function (task) { task.label = copy.subtasks && copy.subtasks[task.id] })
    ;(step.remember || []).forEach(function (row, i) { row.label = copy.remember && copy.remember[i] })
    if (step.link) step.link.label = copy.link
  })
  return out
}
