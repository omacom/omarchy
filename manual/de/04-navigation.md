# Navigation

Bei Omarchy läuft alles über die Tastatur — _ALLES!_ Wenn das System zum ersten Mal startet, kannst du mit der Maus allein buchstäblich gar nichts machen. Aber du kannst `Super + Space` drücken, um das Omarchy-Menü anzuzeigen, und von hier aus kannst du so gut wie alles machen.

Aber das Omarchy-Menü ist nicht einmal dafür gedacht, die meiste Zeit die Hauptmethode zur Bedienung des Systems zu sein. Wir können schneller sein als das! Alle wichtigsten Anwendungen sind direkt an einzelne Tastenkombinationen gebunden. Du startest das Terminal mit `Super + Return` und einen Browser mit `Super + Shift + Return`. Probier beides nacheinander aus, und du siehst die Magie von Hyprlands Tiling in Aktion:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Du kannst dann `Super + J` drücken, um sie übereinander statt nebeneinander zu stapeln:

 ![navigation-stacked](images/navigation-stacked.webp)

Drücke erneut `Super + J`, um sie in ihre Positionen nebeneinander zurückzubringen. Probier dann `Super + Shift + Arrow Right`, während du im Browser bist, um die Fenster zu tauschen.

Probier jetzt `Super + Shift + T`, um den Aktivitätsmonitor zu starten. Er erscheint als schwebendes Fenster, mit einer Titelleiste, an der du ihn ziehen kannst, und Schaltflächen zum Minimieren, Maximieren, Kacheln und Schließen. Jedes schwebende Fenster bekommt eine, wo auch immer es sich befindet. Du kannst es mit seiner Kachel-Schaltfläche oder mit `Super + T` kacheln (und das erneut drücken, um es wieder schwebend zu machen, da ein gekacheltes Fenster keine Titelleiste hat). Drücke jetzt `Super + Shift + F`, um den Dateimanager zu öffnen. Du erhältst eine ordentliche Vierer-Anordnung:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Du navigierst mit `Super + Arrow` zu dem Fenster, das du aktiv haben möchtest. Dadurch wechselt der Fokus und der Cursor bewegt sich in die Mitte der neuen Anwendung. Am Rand eines Bildschirms geht es weiter zum Monitor auf dieser Seite.

Wenn du `Super + Shift + 2` drückst, verschiebst du die aktuell fokussierte Anwendung auf den zweiten Arbeitsbereich. `Super + Shift + 1` verschiebt sie zurück. (Und `Super + Shift + Alt + 2` verschiebt die aktuell fokussierte Anwendung auf den zweiten Arbeitsbereich, ohne dorthin zu wechseln).

Bei mehr als einem Monitor hat jeder Monitor seine eigenen Arbeitsbereiche 1 bis 10. `Super + 2` wechselt zum zweiten Arbeitsbereich des Monitors, auf dem du dich befindest, und die obere Leiste jedes Monitors zeigt seine eigenen Arbeitsbereiche und den, den er gerade anzeigt. `Super + Tab` durchläuft die Arbeitsbereiche auf dem Monitor, auf dem du dich befindest. `Super + Shift + Ctrl + Arrows` verschiebt das Fenster, auf dem du dich befindest, auf den Monitor in dieser Richtung, auf den Arbeitsbereich, den dieser gerade anzeigt, und `Super + Shift + Alt + Arrows` verschiebt den Arbeitsbereich, auf dem du dich befindest, hinüber auf den Monitor in dieser Richtung, wo er dieselbe Nummer annimmt, falls sie frei ist. Ein Monitor behält seine Arbeitsbereiche, wenn du ihn absteckst: Sie schließen sich denen eines anderen Bildschirms an, nummeriert nach denen, die dieser bereits hat, und kehren zu ihren alten Nummern zurück, wenn der Monitor wieder da ist.

Wenn du `Super` gedrückt hältst und mit der Maus auf ein Fenster klickst, kannst du neu anordnen, wo es sitzt. Wenn du `Super` gedrückt hältst und die rechte Maustaste verwendest, kannst du die Größe des Fensters frei ändern.

Du schließt ein Fenster mit `Super + W` oder `Super + Q` (und schließt alle Fenster mit `Ctrl + Alt + Delete`).

Du kannst auch mit `Super + F` in den Vollbildmodus wechseln oder mit `Super + Alt + F` sogar nur auf volle Breite (unter Beibehaltung der oberen Leiste) oder mit `Super + Ctrl + F` auf Vollbild innerhalb eines Fensters (gut für YouTube!).

### Dwindle- vs. Scrolling-Layout

Omarchys Standardlayout heißt dwindle. Es hält alle Fenster, die du auf einem einzelnen Arbeitsbereich öffnest, jederzeit sichtbar, selbst wenn es sie dafür verkleinern muss.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Aber du kannst auch wählen, einen Arbeitsbereich in das Scrolling-Layout zu verwandeln, bei dem die Fenster nebeneinander aufgereiht sind, über den sichtbaren Rand des Bildschirms hinaus. Oder du kannst ihn schwebend machen, bei dem sich die Fenster frei überlappen und du sie selbst platzierst.

Ein Druck auf `Super + L` macht einen einzelnen Arbeitsbereich schwebend, ein weiterer Druck macht ihn zum Scrolling-Layout, und ein dritter Druck bringt ihn zu dwindle zurück. `Super + Alt + L` durchläuft sie in der anderen Richtung. Ein Fenster, das ohnehin schwebt — eines, das du mit `Super + T` herausgelöst hast, oder eine App, die immer schwebend öffnet — bleibt schwebend, wenn der Arbeitsbereich zum Tiling zurückkehrt. Die obere Leiste markiert den Arbeitsbereich, auf dem du dich befindest, mit seinem Layout: ein Quadrat für dwindle, ein Dreieck für schwebend und ein Kreis für Scrolling. Ein Klick auf diese Markierung durchläuft das Layout ebenfalls, und das tut auch die Display-Taste an Laptops, die eine haben.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Die Wahl gilt pro Arbeitsbereich, und sie bleibt erhalten. So kannst du Arbeitsbereich 1 auf dwindle zum Browsen und Arbeitsbereich 2 auf Scrolling für Code lassen, und sie kommen nach einem Neustart genau so zurück.

Wenn du das Scrolling-Layout als Standard verwenden möchtest, kannst du das in `~/.config/hypr/looknfeel.lua` einstellen:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Schwebende Arbeitsbereiche

Ein schwebender Arbeitsbereich funktioniert wie ein traditioneller Desktop: Die Fenster überlappen sich, und du verschiebst sie und änderst ihre Größe selbst. Jedes Fenster bekommt eine Titelleiste in den Farben deines Themes, mit Schaltflächen zum Minimieren, Maximieren, Kacheln und Schließen. `Super + M` minimiert auch das fokussierte Fenster. Ein minimiertes Fenster wartet im Dock; klicke auf seine App, um es zurückzuholen. Klicke auf ein Fenster, um es nach vorne zu holen. Ändere seine Größe von jeder Kante oder Ecke aus. Doppelklicke auf eine Titelleiste, um das Fenster zu maximieren und dabei die obere Leiste sichtbar zu lassen, und erneut, um seine alte Größe zurückzubekommen. Chrome und andere auf Chromium basierende Browser, Disks und Document Viewer überspringen die Titelleiste und verwenden stattdessen ihre eigene Kopfzeile; `Super + Alt + F` maximiert sie, und `Super + M` minimiert sie.

Jeder Arbeitsbereich hat ein Dock mit deinen angehefteten Apps, allem, was gerade läuft, und einem Raster aller Apps hinter der Apps-Schaltfläche, das auch `Super + Alt + Space` und _Apps_ im Omarchy-Menü öffnen. Klicke mit der rechten Maustaste auf eine App im Raster oder drücke `Delete`, um sie zu deinstallieren. Klicke auf eine App, um sie zu öffnen oder ihr Fenster nach vorne zu holen; klicke erneut, um durch ihre Fenster zu wechseln. Files holt nur ein Fenster vom Arbeitsbereich zurück, auf dem du dich befindest, und öffnet sonst ein neues, und Terminal und Agent starten immer ein weiteres, wobei ein minimiertes Fenster jedoch zuerst zurückkommt. Ein Mittelklick öffnet ein neues Fenster. Ziehe ein Symbol entlang des Docks, um es zu verschieben; eine laufende App unter die anderen zu ziehen, behält sie dort. Klicke mit der rechten Maustaste, um eine App im Dock zu behalten, sie herauszunehmen oder sie zu beenden. Das Dock bleibt sichtbar, solange ein Arbeitsbereich leer ist, und sobald der Arbeitsbereich ein Fenster hat, verbirgt es sich, bis der Zeiger seinen Rand erreicht. Ein Vollbildfenster verbirgt es vollständig. Ziehe die Apps-Schaltfläche zu einem anderen Rand des Bildschirms, um das Dock dorthin zu verschieben. Klicke mit der rechten Maustaste darauf für _Position_, um eine Kante zu wählen, _Layout_, um das Standardlayout so einzustellen, wie es _Appearance > Workspace Layout_ tut, und _Visibility_, um das Dock immer eingeschaltet zu lassen, es von der ersten App verbergen zu lassen oder es immer verborgen zu lassen. `omarchy dock visibility always` stellt das von einem Terminal aus ein. Die Position steht auch unter _Appearance > Dock > Dock Position_, und `omarchy dock position left` stellt sie von einem Terminal aus ein. Apps, die du im Dock behältst, werden verblasst dargestellt, solange sie nicht laufen. Um das Dock auf schwebende Arbeitsbereiche zu beschränken, verwende _Appearance > Dock > Dock Only on Floating_ oder `omarchy dock tiling off`.

Neue Arbeitsbereiche und alle, denen du nicht mit `Super + L` ein eigenes Layout gegeben hast, verwenden das Standardlayout. Das Ändern des Standards setzt jeden Arbeitsbereich ohne Fenster darauf zurück, während einer mit Fenstern darauf das Layout behält, das er hat. Ein ins Dock minimiertes Fenster zählt weiterhin als Fenster auf dem Arbeitsbereich, den es verlassen hat. Wähle es unter _Appearance > Workspace Layout_: Tiling, Floating oder Scrolling. `omarchy hyprland workspace layout default scrolling` stellt es von einem Terminal aus ein.

### Fenster gruppieren

Fenster können mit `Super + G` gruppiert werden. Sobald du dich in einer Gruppe befindest, gehört jedes Fenster, das du startest, während diese aktiv ist, zu der Gruppe. Du kannst dich mit `Super + Ctrl + Arrow Left/Right` zwischen diesen gruppierten Fenstern bewegen oder mit `Super + Alt + 1/2/3/4` direkt zu gruppierten Fenstern in der Reihenfolge wechseln.

Du kannst ein Fenster mit `Super + Alt + G` aus der Gruppierung bewegen oder die gesamte Gruppe auflösen, indem du erneut `Super + G` drückst. Schließlich kannst du Fenster außerhalb der Gruppe mit `Super + Alt + Arrows` in sie hinein verschieben.

### Fenster herauslösen

Du kannst ein Fenster mit `Super + O` aus seiner Arbeitsbereich-Zuordnung herauslösen. Dadurch wird es als schwebendes Fenster angeheftet, das dir folgt, auf welchen Arbeitsbereich du auch wechselst. Großartig für Videoplayer und dergleichen.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-Arbeitsbereich

Es gibt einen speziellen Scratchpad-Arbeitsbereich in voller Größe, der sich über den Arbeitsbereich legt, auf dem du dich gerade befindest. Du greifst mit `Super + S` auf das zu, was sich darauf befindet, und platzierst Fenster dort mit `Super + Alt + S`.

Er eignet sich gut für Steuerelemente oder ein Terminal, mit dem du schnell interagieren möchtest, ohne den aktuellen Arbeitsbereich zu verlassen.

### Quake-Konsole

Schließlich gibt es eine Quake-Konsole in halber Höhe, die über den Arbeitsbereich herunterklappt, auf dem du dich gerade befindest. Schalte sie mit `Super + the key above Tab` ein und aus (auf US-Layouts Gravis) und platziere ein Fenster dort mit `Super + Shift + the key above Tab`.

Wenn sie sich zum ersten Mal öffnet, startet sie deinen Standard-Agenten oder bittet dich, einen auszuwählen, falls du noch keinen gewählt hast. Solange die Konsole ein einzelnes Fenster enthält, klappt sie als zentriertes Panel herunter, statt sich über den Bildschirm zu spannen. Platziere eine zweite App darauf, und sie geht zur vollen Breite zurück, sodass die beiden Platz haben, nebeneinander zu sitzen.

Um ein Fenster entweder vom Scratchpad oder von der Konsole weg zu verschieben, sende es direkt auf einen anderen Arbeitsbereich mit etwas wie `Super + Shift + 1`.

### Man muss sich erst daran gewöhnen!

Es dauert eine Weile, sich daran zu gewöhnen, den Desktop so zu navigieren, aber sobald du es tust, wird es schwer sein, zu einem traditionellen mausgesteuerten Desktop-Erlebnis zurückzukehren!
