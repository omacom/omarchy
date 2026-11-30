# Schriften

Omarchy verwendet standardmäßig JetBrainsMono Nerd Font sowohl als Terminal- als auch als Systemschrift, außer bei einer Installation für das chinesische Festland (die Region `cn`), die mit Maple Mono CN startet (siehe unten).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Du kannst das über das Menü _Erscheinungsbild > Schriftart_ im Omarchy-Menü ändern (`Super + Space`). Damit wird die Monospace-Schrift überall festgelegt: im Terminal, in der Leiste und in allem anderen, das eine anfordert.

Du kannst andere beliebte Programmierschriften über _Installieren > Stil > Schriftart_ im Omarchy-Menü installieren: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka und Maple Mono CN sind alle nur einen Klick entfernt, in ihren Nerd Font-Versionen, damit die Glyphen in der Leiste und im Terminal weiterhin funktionieren. Wenn du eine installierst, wechselt auch das gesamte System zu ihr, und du kannst jederzeit unter _Erscheinungsbild > Schriftart_ wieder zurückwechseln.

## Chinesisch, Japanisch und Koreanisch

Chinesisch, Japanisch und Koreanisch teilen sich viele Zeichen, zeichnen einige davon aber unterschiedlich, sodass dasselbe Zeichen für einen Leser richtig und für einen anderen fremd aussieht. Wenn du eine dieser Sprachen unter _Einrichtung > Region > Sprache_ auswählst, oder ihre Eingabemethode, werden die passenden Formen festgelegt. Um sie selbst zu wählen, führe `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) oder `hk` (Hong Kong) in einem Terminal aus; `omarchy font cjk default` kehrt zur Auswahl des Systems zurück, also zu japanischen Formen. Text, den eine Webseite oder ein Dokument mit einer eigenen Sprache kennzeichnet, und der gesamte Desktop, solange er in einer dieser Sprachen ist, behält die Formen dieser Sprache bei.

Für ein Terminal, das Chinesisch anzeigt, zeichnet Maple Mono CN die Han-Zeichen selbst, jedes exakt zwei Zellen breit, im gleichen Stil wie seine lateinischen Buchstaben und Symbole. Eine Installation für das chinesische Festland startet damit. Weil es Han selbst zeichnet, in den Formen des chinesischen Festlands, erreichen die obige Formeneinstellung und die Sprache, mit der eine Seite oder ein Dokument ihren bzw. seinen Text kennzeichnet, nur die Fallback-Schriften: Überall dort, wo Maple Mono die Monospace-Schrift ist, wird Han in Monospace-Text auf seine Weise gezeichnet.
