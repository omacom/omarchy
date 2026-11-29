# Navigation

Alles in Omarchy läuft über die Tastatur — _ALLES!_ Wenn das System zum ersten Mal startet, kannst du buchstäblich nichts allein mit der Maus tun. Aber du kannst `Super + Space` drücken, um das Omarchy Menu zu öffnen, und von hier aus kannst du so gut wie alles tun.

Aber das Omarchy-Menü ist nicht einmal dafür gedacht, die meiste Zeit die Hauptmethode zur Bedienung des Systems zu sein. Wir können schneller sein als das! Alle wichtigsten Anwendungen sind direkt an einzelne Hotkeys gebunden. Du startest das Terminal mit `Super + Return` und einen Browser mit `Super + Shift + Return`. Probiere eines nach dem anderen aus, und du wirst die Magie des Tilings von Hyprland in Aktion sehen:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Du kannst dann `Super + J` drücken, um sie übereinander statt nebeneinander zu stapeln:

 ![navigation-stacked](images/navigation-stacked.webp)

Drücke `Super + J` erneut, um sie wieder nebeneinander zu positionieren. Probiere dann `Super + Shift + Arrow Right`, während du im Browser bist, um die Fenster zu tauschen.

Probiere jetzt `Super + Shift + T`, um den Activity monitor zu starten. Das erscheint als schwebendes Fenster, mit einer Titelleiste, an der du es ziehen kannst, und Schaltflächen zum Minimieren, Maximieren und Schließen. Jedes schwebende Fenster bekommt eine, wo auch immer es ist. Du kannst es mit `Super + T` kachelnd anordnen (und das erneut drücken, um es wieder schwebend zu machen). Drücke jetzt `Super + Shift + F`, um den Dateimanager zu öffnen. Du wirst ein ordentliches Vierer-Setup haben:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Du navigierst zwischen den Fenstern, die aktiv sein sollen, mit `Super + Arrow`. Dadurch wechselt der Fokus und der Cursor bewegt sich in die Mitte der neuen Anwendung. Am Rand eines Bildschirms geht es weiter zum Monitor auf dieser Seite.

Wenn du `Super + Shift + 2` drückst, verschiebst du die aktuell fokussierte Anwendung auf den zweiten Arbeitsbereich. `Super + Shift + 1` verschiebt sie zurück. (Und `Super + Shift + Alt + 2` verschiebt die aktuell fokussierte Anwendung auf den zweiten Arbeitsbereich, ohne dorthin zu wechseln).

Bei mehr als einem Monitor hat jeder Monitor seine eigenen Arbeitsbereiche 1 bis 10. `Super + 2` geht zum zweiten Arbeitsbereich des Monitors, auf dem du bist, und die obere Leiste jedes Monitors zeigt seine eigenen Arbeitsbereiche und den, der gerade angezeigt wird. `Super + Tab` wechselt durch die Arbeitsbereiche auf dem Monitor, auf dem du bist. `Super + Shift + Ctrl + Arrows` verschiebt das Fenster, auf dem du bist, auf den Monitor in dieser Richtung, auf den Arbeitsbereich, den er gerade zeigt, und `Super + Shift + Alt + Arrows` verschiebt den Arbeitsbereich, auf dem du bist, auf den Monitor in dieser Richtung, wo er dieselbe Nummer übernimmt, wenn sie frei ist. Ein Monitor behält seine Arbeitsbereiche, wenn du ihn abziehst: Sie schließen sich denen eines anderen Bildschirms an, nummeriert nach denen, die er bereits hat, und gehen unter ihren alten Nummern zurück, wenn der Monitor zurückkehrt.

Wenn du `Super` gedrückt hältst und mit der Maus auf ein Fenster klickst, kannst du neu anordnen, wo es sitzt. Wenn du `Super` gedrückt hältst und die rechte Maustaste verwendest, kannst du die Größe des Fensters frei ändern.

Du schließt ein Fenster mit `Super + W` oder `Super + Q` (und schließt alle Fenster mit `Ctrl + Alt + Delete`).

Du kannst auch in den Vollbildmodus gehen mit `Super + F` oder sogar nur auf volle Breite (wobei die obere Leiste erhalten bleibt) mit `Super + Alt + F` oder Vollbild innerhalb eines Fensters mit `Super + Ctrl + F` (gut für YouTube!).

### Dwindle vs. Scrolling-Layout

Omarchys Standardlayout heißt dwindle. Es hält alle Fenster, die du auf einem einzelnen Arbeitsbereich öffnest, jederzeit sichtbar, auch wenn es sie dafür verkleinern muss.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Aber du kannst dich auch dafür entscheiden, einen Arbeitsbereich in das Scrolling-Layout zu verwandeln, bei dem Fenster nebeneinander aufgereiht sind, über den sichtbaren Rand des Displays hinaus. Oder du kannst ihn schwebend machen, bei dem Fenster frei überlappen und du sie selbst platzierst.

`Super + L` zu drücken verwandelt einen einzelnen Arbeitsbereich in schwebend, es erneut zu drücken verwandelt ihn in Scrolling, und ein drittes Drücken bringt ihn zurück zu dwindle. `Super + Alt + L` geht in die andere Richtung durch sie hindurch. Ein Fenster, das ohnehin schwebt — eines, das du mit `Super + T` herausgelöst hast, oder eine App, die immer schwebend öffnet — bleibt schwebend, wenn der Arbeitsbereich zurück zum Tiling wechselt. Die obere Leiste markiert den Arbeitsbereich, auf dem du bist, mit seinem Layout: ein Quadrat für dwindle, ein Dreieck für schwebend und ein Kreis für Scrolling. Ein Klick auf diese Markierung wechselt das Layout ebenfalls, und das tut auch die Display-Taste auf Laptops, die eine haben.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Die Wahl gilt pro Arbeitsbereich, und sie bleibt bestehen. So kannst du Arbeitsbereich 1 auf dwindle zum Surfen und Arbeitsbereich 2 auf Scrolling für Code behalten, und sie kommen nach einem Neustart so zurück.

Wenn du das Scrolling-Layout als Standard verwenden möchtest, kannst du das in `~/.config/hypr/looknfeel.lua` einstellen:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Schwebende Arbeitsbereiche

Ein schwebender Arbeitsbereich funktioniert wie ein traditioneller Desktop: Fenster überlappen, und du verschiebst und skalierst sie selbst. Jedes Fenster bekommt eine Titelleiste in den Farben deines Themes, mit Schaltflächen zum Minimieren, Maximieren und Schließen. `Super + M` minimiert auch das fokussierte Fenster. Ein minimiertes Fenster wartet im Dock; klicke auf seine App, um es zurückzubringen. Klicke auf ein Fenster, um es nach vorne zu bringen. Ändere seine Größe von jeder Kante oder Ecke aus. Doppelklicke auf eine Titelleiste, um das Fenster zu maximieren, während die obere Leiste sichtbar bleibt, und erneut, um seine alte Größe zurückzubekommen. Chrome und andere Chromium-basierte Browser, Disks und Document Viewer überspringen die Titelleiste und verwenden stattdessen ihre eigene Kopfzeile; `Super + Alt + F` maximiert sie, und `Super + M` minimiert sie.

Jeder Arbeitsbereich hat ein Dock, mit deinen angehefteten Apps, allem, was läuft, und einem Raster aller Apps hinter der Apps-Schaltfläche, die `Super + Alt + Space` und _Apps_ im Omarchy-Menü ebenfalls öffnen. Klicke mit der rechten Maustaste auf eine App im Raster, oder drücke `Delete`, um sie zu deinstallieren. Klicke auf eine App, um sie zu öffnen oder ihr Fenster nach vorne zu bringen; klicke erneut, um durch ihre Fenster zu wechseln. Files bringt nur ein Fenster vom Arbeitsbereich zurück, auf dem du bist, und öffnet andernfalls ein neues, und Terminal und Agent starten immer ein weiteres, wobei ein minimiertes Fenster jedoch zuerst zurückkommt. Mittelklick öffnet ein neues Fenster. Ziehe ein Symbol entlang des Docks, um es zu verschieben; eine laufende App zwischen die anderen zu ziehen behält sie dort. Klicke mit der rechten Maustaste, um eine App im Dock zu behalten, sie herauszunehmen oder sie zu beenden. Das Dock bleibt draußen, solange ein Arbeitsbereich leer ist, und sobald der Arbeitsbereich ein Fenster hat, versteckt es sich, bis der Zeiger seine Kante erreicht. Ein Vollbildfenster versteckt es vollständig. Ziehe die Apps-Schaltfläche an einen anderen Rand des Bildschirms, um das Dock dorthin zu verschieben. Klicke mit der rechten Maustaste darauf für _Position_, um eine Kante auszuwählen, _Layout_, um das Standardlayout so einzustellen, wie es _Appearance > Workspace Layout_ tut, und _Visibility_, um das Dock immer eingeschaltet zu lassen, es von der ersten App verstecken zu lassen oder es immer versteckt zu lassen. `omarchy dock visibility always` stellt das von einem Terminal aus ein. Die Position befindet sich auch unter _Appearance > Dock > Dock Position_, und `omarchy dock position left` stellt sie von einem Terminal aus ein. Apps, die du im Dock behältst, sind verblasst, während sie nicht laufen. Um das Dock auf schwebende Arbeitsbereiche zu beschränken, verwende _Appearance > Dock > Dock Only on Floating_ oder `omarchy dock tiling off`.

Neue Arbeitsbereiche, und alle, denen du kein eigenes Layout mit `Super + L` gegeben hast, verwenden das Standardlayout. Das Ändern des Standards setzt jeden Arbeitsbereich ohne Fenster darauf zurück, während einer mit Fenstern darauf das Layout behält, das er hat. Ein Fenster, das ins Dock minimiert wurde, zählt immer noch als Fenster auf dem Arbeitsbereich, den es verlassen hat. Wähle es unter _Appearance > Workspace Layout_ aus: Tiling, Floating oder Scrolling. `omarchy hyprland workspace layout default scrolling` stellt es von einem Terminal aus ein.

### Fenster gruppieren

Fenster können mit `Super + G` gruppiert werden. Sobald du in einer Gruppe bist, gehört jedes Fenster, das du startest, während diese aktiv ist, zur Gruppe. Du kannst dich zwischen diesen gruppierten Fenstern mit `Super + Ctrl + Arrow Left/Right` bewegen oder mit `Super + Alt + 1/2/3/4`, um direkt zu gruppierten Fenstern in der Reihenfolge zu gehen.

Du kannst ein Fenster mit `Super + Alt + G` aus der Gruppierung herausbewegen oder die gesamte Gruppe zerlegen, indem du `Super + G` erneut drückst. Schließlich kannst du Fenster außerhalb der Gruppe mit `Super + Alt + Arrows` in sie hineinbewegen.

### Fenster herauslösen

Du kannst ein Fenster mit `Super + O` aus seiner Arbeitsbereichszuordnung herauslösen. Dadurch wird es als schwebendes Fenster angeheftet, das dir folgt, auf welchen Arbeitsbereich du auch gehst. Großartig für Videoplayer und dergleichen.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-Arbeitsbereich

Es gibt einen speziellen Scratchpad-Arbeitsbereich in voller Größe, der sich über den Arbeitsbereich legt, auf dem du dich gerade befindest. Du greifst mit `Super + S` auf das zu, was sich darauf befindet, und platzierst Fenster dort mit `Super + Alt + S`.

Er eignet sich gut für Steuerelemente oder ein Terminal, mit dem du schnell interagieren willst, ohne den aktuellen Arbeitsbereich zu verlassen.

### Quake-Konsole

Schließlich gibt es eine Quake-Konsole mit halber Höhe, die über den Arbeitsbereich herunterklappt, auf dem du dich gerade befindest. Schalte sie mit `Super + the key above Tab` um (Gravis auf US-Layouts), und platziere ein Fenster dort mit `Super + Shift + the key above Tab`.

Beim ersten Öffnen startet sie deinen Standard-Agenten, oder bittet dich, einen auszuwählen, wenn du noch keinen gewählt hast. Während die Konsole ein einzelnes Fenster enthält, klappt sie als zentriertes Panel herunter, statt sich über den Bildschirm zu spannen. Lege eine zweite App darauf und sie geht zurück zur vollen Breite, sodass die beiden Platz haben, nebeneinander zu sitzen.

Um ein Fenster entweder vom Scratchpad oder von der Konsole wegzubewegen, sende es direkt an einen anderen Arbeitsbereich mit etwas wie `Super + Shift + 1`.

### Es braucht etwas Gewöhnung!

Es dauert eine Weile, sich daran zu gewöhnen, deinen Desktop so zu navigieren, aber sobald du es tust, wird es schwer sein, zu einem traditionellen mausgesteuerten Desktop-Erlebnis zurückzukehren!
