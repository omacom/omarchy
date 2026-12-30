# Schriftarten

Omarchy verwendet eine einzige Monospace-Schriftart für alles: das Terminal, die obere Leiste und alles andere, das eine solche Schriftart anfordert. Standardmäßig ist das JetBrainsMono Nerd Font, außer bei einer Installation in Vereinfachtem Chinesisch, die mit Maple Mono CN startet (siehe unten).

![Neovim mit Ruby-Code in JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Ändere sie im Omarchy-Menü (`Super + Space`) unter _Darstellung > Schriftart_.

Installiere andere beliebte Programmierschriftarten über _Darstellung > Schriftart > Installieren_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka und Maple Mono CN sind alle nur einen Klick entfernt. Sie kommen in ihren Nerd Font-Versionen, die die Icon-Glyphen hinzufügen, auf die die obere Leiste und das Terminal angewiesen sind. Wenn du eine installierst, wechselt auch das gesamte System zu ihr, und du kannst jederzeit unter _Darstellung > Schriftart_ zurückwechseln.

## Chinesisch, Japanisch und Koreanisch

Chinesisch, Japanisch und Koreanisch teilen viele Zeichen, zeichnen einige davon aber unterschiedlich, sodass dasselbe Zeichen für einen Leser richtig und für einen anderen fremd aussieht. Wenn du eine dieser Sprachen unter _Einrichtung > Region > Sprache_ oder ihre Eingabemethode auswählst, werden die passenden Formen für dich eingestellt.

Um sie selbst zu wählen, führe `omarchy font cjk` in einem Terminal mit einem der folgenden Argumente aus:

| Argument | Formen |
| --- | --- |
| `jp` | Japanisch |
| `kr` | Koreanisch |
| `sc` | Vereinfachtes Chinesisch |
| `tc` | Traditionelles Chinesisch (Taiwan) |
| `hk` | Traditionelles Chinesisch (Hong Kong) |
| `default` | Die Auswahl des Systems, also japanische Formen |

Zwei Dinge behalten ihre eigenen Formen, egal was du einstellst: Text, den eine Webseite oder ein Dokument mit einer eigenen Sprache markiert, und der gesamte Desktop, solange seine Sprache eine dieser drei ist.

Für ein Terminal, das Chinesisch anzeigt, verwende Maple Mono CN. Sie zeichnet Han-Zeichen selbst, jedes genau zwei Zellen breit, im selben Stil wie ihre lateinischen Buchstaben und Icons. Ein in Vereinfachtem Chinesisch installiertes Omarchy startet mit ihr, und ein späterer Sprachwechsel ändert die Schriftart nicht.

Maple Mono CN zeichnet Han-Zeichen immer in den Formen Festlandchinas. Wo immer sie deine Monospace-Schriftart ist, erscheint Han-Text in Monospace-Schrift also auf ihre Weise, und weder die obige Einstellung der Formen noch das eigene Sprach-Tag einer Seite ändert das. Diese betreffen nur die anderen Schriftarten.
