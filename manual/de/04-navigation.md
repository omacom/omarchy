# Navigation

Alles in Omarchy läuft über die Tastatur — _ALLES!_ Wenn das System zum ersten Mal startet, kannst du mit der Maus allein buchstäblich gar nichts machen. Aber du kannst `Super + Space` drücken, um das Omarchy-Menü einzublenden, und von hier aus kannst du so gut wie alles machen.

Aber das Omarchy-Menü soll die meiste Zeit nicht einmal der Hauptweg sein, um das System zu bedienen. Wir können schneller als das! Alle wichtigsten Anwendungen sind direkt an einzelne Tastenkürzel gebunden. Du startest das Terminal mit `Super + Return` und einen Browser mit `Super + Shift + Return`. Versuche, eins nach dem anderen zu machen, und du wirst die Magie von Hyprlands Tiling in Aktion sehen:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Du kannst dann `Super + J` drücken, um sie übereinander statt nebeneinander zu stapeln:

 ![navigation-stacked](images/navigation-stacked.webp)

Drücke erneut `Super + J`, um sie wieder in ihre Positionen nebeneinander zu bringen. Versuche dann `Super + Shift + Arrow Right`, während du im Browser bist, um die Fenster zu tauschen.

Versuche jetzt `Super + Shift + T`, um den Aktivitätsmonitor zu starten. Er wird als schwebendes Fenster erscheinen, mit einer Titelleiste, an der du ihn ziehen kannst, und Schaltflächen zum Minimieren, Maximieren, Kacheln und Schließen. Jedes schwebende Fenster bekommt eine, wo auch immer es ist. Du kannst es mit seiner Kachel-Schaltfläche oder mit `Super + T` kacheln (und das erneut drücken, um es wieder schwebend zu machen, da ein gekacheltes Fenster keine Titelleiste hat). Drücke jetzt `Super + Shift + F`, um den Dateimanager zu öffnen. Du hast dann ein sauberes Vierer-Setup:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Du navigierst mit `Super + Arrow` zwischen den Fenstern, um das gewünschte aktiv zu machen. Das wechselt den Fokus und bewegt den Cursor in die Mitte der neuen Anwendung. Am Rand eines Bildschirms geht es weiter zum Monitor auf dieser Seite.

Wenn du `Super + Shift + 2` drückst, verschiebst du die aktuell fokussierte Anwendung auf den zweiten Arbeitsbereich. `Super + Shift + 1` verschiebt sie zurück. (Und `Super + Shift + Alt + 2` verschiebt die aktuell fokussierte Anwendung auf den zweiten Arbeitsbereich, ohne dorthin zu wechseln).

Mit mehr als einem Monitor hat jeder Monitor seine eigenen Arbeitsbereiche 1 bis 10. `Super + 2` geht zum zweiten Arbeitsbereich des Monitors, auf dem du bist, und die obere Leiste jedes Monitors zeigt seine eigenen Arbeitsbereiche und den, den er gerade anzeigt. `Super + Tab` durchläuft die Arbeitsbereiche des Monitors, auf dem du bist. `Super + Shift + Ctrl + Arrows` verschiebt das Fenster, in dem du bist, auf den Monitor in dieser Richtung, auf den Arbeitsbereich, den dieser gerade anzeigt, und `Super + Shift + Alt + Arrows` verschiebt den Arbeitsbereich, auf dem du bist, auf den Monitor in dieser Richtung, wo er die gleiche Nummer übernimmt, wenn sie frei ist. Ein Monitor behält seine Arbeitsbereiche, wenn du ihn absteckst: Sie schließen sich denen eines anderen Bildschirms an, nummeriert nach denen, die dieser bereits hat, und kehren unter ihren alten Nummern zurück, wenn der Monitor wieder da ist.

Wenn du `Super` gedrückt hältst und mit der Maus auf ein Fenster klickst, kannst du neu anordnen, wo es sitzt. Wenn du `Super` gedrückt hältst und die rechte Maustaste verwendest, kannst du das Fenster frei in der Größe ändern.

Du schließt ein Fenster mit `Super + W` oder `Super + Q` (und schließt alle Fenster mit `Ctrl + Alt + Delete`).

Du kannst auch mit `Super + F` in den Vollbildmodus gehen oder mit `Super + Alt + F` sogar nur auf volle Breite (unter Beibehaltung der oberen Leiste) oder mit `Super + Ctrl + F` in den Vollbildmodus innerhalb eines Fensters (gut für YouTube!).

### Dwindle vs. Scrolling-Layout

Omarchys Standardlayout heißt dwindle. Es hält alle Fenster, die du auf einem einzelnen Arbeitsbereich öffnest, jederzeit sichtbar, selbst wenn es sie dafür verkleinern muss.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Aber du kannst dich auch dafür entscheiden, einen Arbeitsbereich in das Scrolling-Layout zu verwandeln, bei dem Fenster nebeneinander aufgereiht sind, über die sichtbare Kante des Displays hinaus. Oder du kannst ihn schwebend machen, bei dem Fenster frei überlappen und du sie selbst platzierst.

`Super + L` zu drücken macht einen einzelnen Arbeitsbereich schwebend, es erneut zu drücken macht ihn scrollend, und ein drittes Drücken bringt ihn zurück zu dwindle. `Super + Alt + L` durchläuft sie in der anderen Richtung. Ein Fenster, das ohnehin schwebt — eines, das du mit `Super + T` herausgelöst hast, oder eine App, die immer schwebend öffnet — bleibt schwebend, wenn der Arbeitsbereich zurück zum Kacheln wechselt. Die obere Leiste markiert den Arbeitsbereich, auf dem du bist, mit seinem Layout: ein Quadrat für dwindle, ein Dreieck für schwebend und ein Kreis für Scrolling. Ein Klick auf diese Markierung durchläuft das Layout ebenfalls, und das tut auch die Display-Taste auf Laptops, die eine haben.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Die Wahl gilt pro Arbeitsbereich, und sie bleibt erhalten. So kannst du Arbeitsbereich 1 zum Browsen auf dwindle und Arbeitsbereich 2 zum Coden auf Scrolling lassen, und sie kommen nach einem Neustart so wieder.

Wenn du das Scrolling-Layout als Standard verwenden möchtest, kannst du das in `~/.config/hypr/looknfeel.lua` einstellen:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Schwebende Arbeitsbereiche

Ein schwebender Arbeitsbereich funktioniert wie ein traditioneller Desktop: Fenster überlappen, und du verschiebst und dimensionierst sie selbst. Jedes Fenster bekommt eine Titelleiste in den Farben deines Themas, mit Schaltflächen zum Minimieren, Maximieren, Kacheln und Schließen. `Super + M` minimiert auch das fokussierte Fenster. Ein minimiertes Fenster wartet im Dock; klicke auf seine App, um es zurückzuholen. Klicke auf ein Fenster, um es nach vorne zu bringen. Ändere seine Größe von jeder Kante oder Ecke aus. Doppelklicke auf eine Titelleiste, um das Fenster zu maximieren, während die obere Leiste sichtbar bleibt, und erneut, um seine alte Größe zurückzubekommen. Chrome und andere Chromium-basierte Browser, Disks und Document Viewer überspringen die Titelleiste und verwenden stattdessen ihren eigenen Header; `Super + Alt + F` maximiert sie, und `Super + M` minimiert sie.

Jeder Arbeitsbereich hat ein Dock mit deinen angehefteten Apps, allem, was gerade läuft, und einem Raster aller Apps hinter der Apps-Schaltfläche, das `Super + Alt + Space` und _Apps_ im Omarchy-Menü ebenfalls öffnen. Klicke mit der rechten Maustaste auf eine App im Raster, oder drücke `Delete`, um sie zu deinstallieren. Klicke auf eine App, um sie zu öffnen oder ihr Fenster nach vorne zu bringen; klicke erneut, um durch ihre Fenster zu wechseln. Files holt nur ein Fenster vom Arbeitsbereich zurück, auf dem du bist, und öffnet sonst ein neues, und Terminal und Agent starten immer ein weiteres, wobei ein minimiertes Fenster jedoch zuerst zurückkommt. Mittelklick öffnet ein neues Fenster. Ziehe ein Symbol entlang des Docks, um es zu verschieben; eine laufende App unter die anderen zu ziehen, hält sie dort. Klicke mit der rechten Maustaste, um eine App im Dock zu behalten, sie herauszunehmen oder sie zu beenden. Das Dock bleibt draußen, solange ein Arbeitsbereich leer ist, und sobald der Arbeitsbereich ein Fenster hat, verbirgt es sich, bis der Zeiger seine Kante erreicht. Ein Vollbildfenster verbirgt es vollständig. Ziehe die Apps-Schaltfläche zu einer anderen Kante des Bildschirms, um das Dock dorthin zu verschieben. Klicke mit der rechten Maustaste darauf für _Position_, um eine Kante auszuwählen, _Layout_, um das Standardlayout so einzustellen, wie es _Appearance > Workspace Layout_ tut, und _Visibility_, um das Dock immer eingeschaltet zu lassen, es von der ersten App verbergen zu lassen oder es immer verborgen zu halten. `omarchy dock visibility always` stellt das von einem Terminal aus ein. Die Symbole stehen frei auf dem, was hinter ihnen ist; _Backdrop_ im selben Menü legt ein unscharfes Regal unter sie, wie es _Appearance > Dock > Dock Backdrop_ und `omarchy dock backdrop on` tun. Die Position ist auch unter _Appearance > Dock > Dock Position_, und `omarchy dock position left` stellt sie von einem Terminal aus ein. Apps, die du im Dock behältst, sind ausgeblichen, solange sie nicht laufen. Um das Dock auszuschalten, verwende _Appearance > Dock > Dock Visibility > Disable Dock_ oder `omarchy dock visibility off`.

Neue Arbeitsbereiche, und alle, denen du mit `Super + L` kein eigenes Layout gegeben hast, verwenden das Standardlayout. Das Ändern des Standards setzt jeden Arbeitsbereich ohne Fenster darauf zurück, während einer mit Fenstern darauf das Layout behält, das er hat. Ein ins Dock minimiertes Fenster zählt weiterhin als Fenster auf dem Arbeitsbereich, den es verlassen hat. Wähle es unter _Appearance > Workspace Layout_: Tiling, Floating oder Scrolling. `omarchy hyprland workspace layout default scrolling` stellt es von einem Terminal aus ein.

### Fenster gruppieren

Fenster können mit `Super + G` gruppiert werden. Sobald du in einer Gruppe bist, gehört jedes Fenster, das du startest, solange das aktiv ist, zur Gruppe. Du kannst dich mit `Super + Ctrl + Arrow Left/Right` zwischen diesen gruppierten Fenstern bewegen oder mit `Super + Alt + 1/2/3/4` direkt zu gruppierten Fenstern in der Reihenfolge gehen.

Du kannst ein Fenster mit `Super + Alt + G` aus der Gruppierung herausbewegen oder die gesamte Gruppe auflösen, indem du erneut `Super + G` drückst. Schließlich kannst du Fenster außerhalb der Gruppe mit `Super + Alt + Arrows` in sie hineinbewegen.

### Fenster herauslösen

Du kannst ein Fenster mit `Super + O` aus seiner Arbeitsbereichszuweisung herauslösen. Das heftet es als schwebendes Fenster an, das dir folgt, auf welchen Arbeitsbereich du auch gehst. Großartig für Videoplayer und dergleichen.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-Arbeitsbereich

Es gibt einen speziellen Scratchpad-Arbeitsbereich in voller Größe, der sich über den Arbeitsbereich legt, auf dem du gerade bist. Du greifst mit `Super + S` auf das zu, was darauf ist, und platzierst Fenster dort mit `Super + Alt + S`.

Er eignet sich gut für Steuerelemente oder ein Terminal, mit dem du schnell interagieren willst, ohne den aktuellen Arbeitsbereich zu verlassen.

### Quake-Konsole

Schließlich gibt es eine halbhohe Quake-Konsole, die über den Arbeitsbereich herunterklappt, auf dem du gerade bist. Schalte sie mit `Super + the key above Tab` um (Grave auf US-Layouts) und platziere ein Fenster dort mit `Super + Shift + the key above Tab`.

Beim ersten Mal, wenn sie sich öffnet, startet sie deinen Standard-Agenten oder bittet dich, einen auszuwählen, wenn du noch keinen ausgewählt hast. Solange die Konsole ein einzelnes Fenster enthält, klappt sie als zentriertes Panel herunter, statt sich über den Bildschirm zu spannen. Platziere eine zweite App darauf, und sie geht zurück zur vollen Breite, damit die beiden Platz haben, nebeneinander zu sitzen.

Um ein Fenster entweder vom Scratchpad oder von der Konsole wegzubewegen, sende es direkt an einen anderen Arbeitsbereich mit so etwas wie `Super + Shift + 1`.

### Es braucht etwas Gewöhnung!

Es dauert ein wenig, sich daran zu gewöhnen, deinen Desktop so zu navigieren, aber sobald du es tust, wird es schwer sein, zu einem traditionellen mausgesteuerten Desktop-Erlebnis zurückzukehren!
