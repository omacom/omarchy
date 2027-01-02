// Role and management rules for the People bar panel.
// Pure helpers shared between Panel.qml and unit tests.

function manageActions(person, me, admins) {
  if (!person) return []
  var restricted = person.name === me || (!!person.admin && admins <= 1)
  var actions = []
  if (!restricted) {
    actions.push(person.admin
      ? { id: "makeStandard", icon: "\uf007", args: ["omarchy-user-role", person.name, "--standard"] }
      : { id: "makeAdmin", icon: "\uf132", args: ["omarchy-user-role", person.name, "--admin"] })
  }
  actions.push({ id: "changePassword", icon: "\uf084", args: ["omarchy-user-password", person.name] })
  if (!restricted) {
    actions.push({ id: "delete", icon: "\uf1f8", urgent: true, args: ["omarchy-user-delete", person.name] })
  }
  return actions
}

function manageNoteKind(person, me, admins) {
  if (!person || !person.admin) return ""
  if (admins <= 1) return "lastAdmin"
  if (person.name === me) return "selfAdmin"
  return ""
}

function resolveActionId(actions, currentId) {
  return actions && actions.some(function(a) { return a.id === currentId }) ? currentId : ""
}

function stepActionId(actions, currentId, delta) {
  if (!actions || !actions.length) return ""
  var idx = actions.findIndex(function(a) { return a.id === currentId })
  idx = idx < 0 ? (delta > 0 ? 0 : actions.length - 1) : Math.max(0, Math.min(actions.length - 1, idx + delta))
  return actions[idx].id
}

if (typeof module !== "undefined") {
  module.exports = { manageActions: manageActions, manageNoteKind: manageNoteKind, resolveActionId: resolveActionId, stepActionId: stepActionId }
}
