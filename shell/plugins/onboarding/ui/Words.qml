import QtQuick
import qs.Commons

// Text on the cards, at one of four levels, so every card has the same few
// sizes:
//   title  what the card is about: the largest, and the only heavy one
//   body   what to do, and what Omi says
//   note   what helps but can be skipped: smaller and quieter
//   key    a key, on its cap or beside a word
Text {
  property var tones
  property string level: "body"

  textFormat: Text.PlainText
  color: level === "note" ? tones.soft : tones.foreground
  font.family: Style.font.family
  font.pixelSize: level === "title" ? Style.font.heading : level === "note" ? Style.font.body
         : level === "key" ? Style.font.bodySmall : Style.font.subtitle
  font.weight: level === "title" ? Font.DemiBold : level === "key" ? Font.Medium : Font.Normal
}
