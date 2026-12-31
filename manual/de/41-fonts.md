# Schriftarten

Omarchy verwendet eine einzige Monospace-Schriftart für alles: das Terminal, die obere Leiste und alles andere, das eine braucht. Standardmäßig ist das JetBrainsMono Nerd Font, außer bei einer Installation in vereinfachtem Chinesisch, die mit Maple Mono CN startet (siehe unten).

![Neovim zeigt Ruby-Code in JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Ändere sie unter _Darstellung > Schriftart_ im Omarchy-Menü (`Super + Space`).

Die Liste enthält auch andere beliebte Programmierschriftarten: Cascadia Mono (als CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (als BitstromWera), Iosevka und Maple Mono CN. Wähle eine, die du noch nicht hast, und Omarchy lädt sie herunter, bevor es zu ihr wechselt. Sie kommen in ihren Nerd Font-Versionen, die die Icon-Glyphen hinzufügen, auf die die obere Leiste und das Terminal angewiesen sind.

## Chinesisch, Japanisch und Koreanisch

Chinesisch, Japanisch und Koreanisch teilen viele Zeichen, zeichnen manche davon aber unterschiedlich, sodass dasselbe Zeichen für einen Leser richtig und für einen anderen fremd aussieht. Wenn du eine dieser Sprachen unter _Einrichtung > Region > Sprache_ oder ihre Eingabemethode auswählst, werden die passenden Formen für dich eingestellt.

Um sie selbst zu wählen, führe `omarchy font cjk` in einem Terminal mit einem davon aus:

| Argument | Formen |
| --- | --- |
| `jp` | Japanisch |
| `kr` | Koreanisch |
| `sc` | Vereinfachtes Chinesisch |
| `tc` | Traditionelles Chinesisch (Taiwan) |
| `hk` | Traditionelles Chinesisch (Hongkong) |
| `default` | Die Wahl des Systems, also japanische Formen |

Zwei Dinge behalten ihre eigenen Formen, was auch immer du einstellst: Text, den eine Webseite oder ein Dokument mit einer eigenen Sprache markiert, und der gesamte Desktop, solange seine Sprache eine dieser drei ist.

Für ein Terminal, das Chinesisch anzeigt, verwende Maple Mono CN. Sie zeichnet Han-Zeichen selbst, jedes genau zwei Zellen breit, im gleichen Stil wie ihre lateinischen Buchstaben und Icons. Omarchy, das in vereinfachtem Chinesisch installiert wurde, startet mit ihr, und ein späterer Sprachwechsel ändert die Schriftart nicht.

Maple Mono CN zeichnet Han-Zeichen immer in den Formen Festlandchinas. Deshalb sieht Han-Text mit fester Zeichenbreite überall dort, wo sie deine Monospace-Schriftart ist, auf ihre Art aus, und weder die obige Einstellung für die Formen noch das eigene Sprach-Tag einer Seite ändert das. Die wirken sich nur auf die anderen Schriftarten aus.
