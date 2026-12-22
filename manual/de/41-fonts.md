# Schriftarten

Omarchy verwendet für alles eine einzige Monospace-Schriftart: für das Terminal, die obere Leiste und alles andere, das eine braucht. Standardmäßig ist das JetBrainsMono Nerd Font, außer bei einer Installation auf vereinfachtem Chinesisch, die mit Maple Mono CN startet (siehe unten).

![Neovim mit Ruby-Code in JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Ändern kannst du sie im Omarchy-Menü (`Super + Space`) unter _Darstellung > Schriftart_.

Installiere andere beliebte Programmierschriftarten über _Installieren > Stil > Schriftart_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka und Maple Mono CN sind alle nur einen Klick entfernt. Sie kommen in ihren Nerd Font-Versionen, die die Symbol-Glyphen mitbringen, auf die obere Leiste und Terminal angewiesen sind. Wenn du eine installierst, wird auch das gesamte System darauf umgestellt, und du kannst jederzeit unter _Darstellung > Schriftart_ zurückwechseln.

## Chinesisch, Japanisch und Koreanisch

Chinesisch, Japanisch und Koreanisch teilen sich viele Schriftzeichen, zeichnen manche davon aber unterschiedlich, sodass dasselbe Zeichen für einen Leser richtig und für einen anderen fremd aussieht. Wenn du eine dieser Sprachen unter _Einrichtung > Region > Sprache_ auswählst, oder ihre Eingabemethode, werden die passenden Formen für dich eingestellt.

Um sie selbst zu wählen, führe `omarchy font cjk` in einem Terminal mit einem der folgenden Argumente aus:

| Argument | Formen |
| --- | --- |
| `jp` | Japanisch |
| `kr` | Koreanisch |
| `sc` | Vereinfachtes Chinesisch |
| `tc` | Traditionelles Chinesisch (Taiwan) |
| `hk` | Traditionelles Chinesisch (Hongkong) |
| `default` | Die Wahl des Systems, also japanische Formen |

Zwei Dinge behalten ihre eigenen Formen, egal was du einstellst: Text, den eine Webseite oder ein Dokument mit einer eigenen Sprache markiert, und der gesamte Desktop, solange seine Sprache eine dieser drei ist.

Für ein Terminal, das Chinesisch anzeigt, verwende Maple Mono CN. Sie zeichnet Han-Schriftzeichen selbst, jedes genau zwei Zellen breit, im gleichen Stil wie ihre lateinischen Buchstaben und Symbole. Auf vereinfachtem Chinesisch installiertes Omarchy startet damit, und ein späterer Sprachwechsel ändert die Schriftart nicht.

Maple Mono CN zeichnet Han-Schriftzeichen immer in den Formen des chinesischen Festlands. Wo immer sie deine Monospace-Schriftart ist, sieht Monospace-Han-Text daher auf ihre Weise aus, und weder die obige Einstellung für die Formen noch das eigene Sprach-Tag einer Seite ändert daran etwas. Diese wirken sich nur auf die anderen Schriftarten aus.
