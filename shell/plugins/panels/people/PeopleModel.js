// Role and management rules for the People bar panel.
// Pure helpers shared between Panel.qml and unit tests.

function adminCount(people) {
  if (!people || !people.length) return 0
  var count = 0
  for (var i = 0; i < people.length; i++) {
    if (people[i] && people[i].admin) count++
  }
  return count
}

function findPerson(people, name) {
  if (!people || !name) return null
  for (var i = 0; i < people.length; i++) {
    if (people[i] && people[i].name === name) return people[i]
  }
  return null
}

function indexOfPerson(people, name) {
  if (!people || !name) return -1
  for (var i = 0; i < people.length; i++) {
    if (people[i] && people[i].name === name) return i
  }
  return -1
}

function isLastAdmin(person, admins) {
  return !!(person && person.admin) && admins <= 1
}

function canPromote(person) {
  return !!person && !person.admin
}

function canDemote(person, me, admins) {
  return !!(person && person.admin) && person.name !== me && admins > 1
}

function canDelete(person, me, admins) {
  return !!person && person.name !== me && (!person.admin || admins > 1)
}

function manageActions(person, me, admins) {
  if (!person) return []
  var actions = []
  if (canPromote(person)) {
    actions.push({ id: "makeAdmin", icon: "\uf132", urgent: false })
  } else if (canDemote(person, me, admins)) {
    actions.push({ id: "makeStandard", icon: "\uf007", urgent: false })
  }
  actions.push({ id: "changePassword", icon: "\uf084", urgent: false })
  if (canDelete(person, me, admins)) {
    actions.push({ id: "delete", icon: "\uf1f8", urgent: true })
  }
  return actions
}

function indexOfAction(actions, id) {
  if (!actions || !id) return -1
  for (var i = 0; i < actions.length; i++) {
    if (actions[i] && actions[i].id === id) return i
  }
  return -1
}

function resolveActionId(actions, currentId) {
  if (!actions || !actions.length) return ""
  return indexOfAction(actions, currentId) >= 0 ? currentId : ""
}

function stepActionId(actions, currentId, delta) {
  if (!actions || !actions.length) return ""
  var idx = indexOfAction(actions, currentId)
  if (idx < 0) idx = delta > 0 ? 0 : actions.length - 1
  else idx = Math.max(0, Math.min(actions.length - 1, idx + delta))
  return actions[idx].id
}

function manageNoteKind(person, me, admins) {
  if (!person) return ""
  if (isLastAdmin(person, admins)) return "lastAdmin"
  if (person.name === me && person.admin) return "selfAdmin"
  return ""
}

if (typeof module !== "undefined") {
  module.exports = {
    adminCount: adminCount,
    findPerson: findPerson,
    indexOfPerson: indexOfPerson,
    isLastAdmin: isLastAdmin,
    canPromote: canPromote,
    canDemote: canDemote,
    canDelete: canDelete,
    manageActions: manageActions,
    indexOfAction: indexOfAction,
    resolveActionId: resolveActionId,
    stepActionId: stepActionId,
    manageNoteKind: manageNoteKind
  }
}
