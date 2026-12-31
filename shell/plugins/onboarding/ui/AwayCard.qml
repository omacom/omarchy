import QtQuick
import qs.Commons
import "../lib/Ui.js" as Ui

// Onboarding while it has stepped aside: the welcome checklist for a panel,
// the update terminal, the agent picker, the keybindings list or the menu, and
// the finish screen for the manual. The checklist comes back by itself when
// that closes, or with the button.
Panel {
  id: card

  // {title, says, note} (Ui.awayCard)
  property var about: ({})
  readonly property bool reading: host.away === "manual"

  title: about.title || ""
  says: about.says || ""
  note: about.note || ""
  crossed: false

  // Everything but the update and agent terminals also closes with Esc,
  // which brings the checklist back, so the button carries that key. After
  // the manual it is a bind (Onboarding.key), as on the lessons.
  after: TextButton {
    tones: card.tones
    text: card.reading ? I18n.t("onboarding.carryOn") : I18n.t("onboarding.backToChecklist")
    key: card.reading ? Ui.tutorialChord(card.host.tutorialKeys.primary)
     : card.host.away !== "update" && (card.host.away !== "agent" || card.host.agentMenuOpen) ? "Esc" : ""
    filled: card.reading
    onClicked: card.reading ? card.host.next() : card.host.comeBack()
  }
}
