import QtQuick

// A word or a key beside key caps, small and quiet.
Words {
  level: "key"
  visible: text !== ""
  color: tones.soft
}
