# Schriftarten

Omarchy verwendet standardmäßig JetBrainsMono Nerd Font sowohl als Terminal- als auch als Systemschrift, außer bei einer Installation in vereinfachtem Chinesisch, die mit Maple Mono CN startet (siehe unten).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Du kannst das über das Menü _Darstellung > Schrift_ im Omarchy-Menü (`Super + Space`) ändern. Das legt die Monospace-Schrift überall fest: im Terminal, in der Leiste und in allem anderen, das eine anfordert.

Du kannst andere beliebte Programmierschriften über _Installieren > Stil > Schrift_ im Omarchy-Menü installieren: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka und Maple Mono CN sind alle nur einen Klick entfernt, in ihren Nerd Font-Versionen, damit die Glyphen in der Leiste und im Terminal weiterhin funktionieren. Die Installation einer davon stellt auch das gesamte System darauf um, und du kannst jederzeit unter _Darstellung > Schrift_ zurückwechseln.

## Chinesisch, Japanisch und Koreanisch

Chinesisch, Japanisch und Koreanisch teilen sich viele Zeichen, zeichnen manche davon aber unterschiedlich, sodass dasselbe Zeichen für den einen Leser richtig und für den anderen fremd aussieht. Die Auswahl einer dieser Sprachen unter _Einrichtung > Region > Sprache_ oder ihrer Eingabemethode stellt die passenden Formen ein. Um sie selbst zu wählen, führe `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) oder `hk` (Hongkong) in einem Terminal aus; `omarchy font cjk default` kehrt zur Auswahl des Systems zurück, also zu den japanischen Formen. Text, den eine Webseite oder ein Dokument mit seiner eigenen Sprache markiert, und der gesamte Desktop, solange er in einer dieser Sprachen ist, behalten die Formen dieser Sprache.

Für ein Terminal, das Chinesisch anzeigt, zeichnet Maple Mono CN die Han-Zeichen selbst, jedes genau zwei Zellen breit, im selben Stil wie ihre lateinischen Buchstaben und Icons. Ein in vereinfachtem Chinesisch installiertes Omarchy startet damit; ein späterer Sprachwechsel ändert die Schrift nicht. Weil sie Han selbst zeichnet, in den Formen Festlandchinas, erreichen die obige Einstellung der Formen und die Sprache, mit der eine Seite oder ein Dokument ihren Text kennzeichnet, nur die Fallback-Schriften: Wo immer Maple Mono die Monospace-Schrift ist, wird Han in Monospace-Text auf ihre Weise gezeichnet.
