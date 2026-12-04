# Navigation

Alles in Omarchy läuft über die Tastatur — _ALLES!_ Wenn das System zum ersten Mal startet, bekommst du einen leeren Workspace mit der oberen Leiste und dem Dock, und du kannst auf eine App im Dock oder auf das Omarchy-Logo in der Leiste klicken. Aber der schnelle Weg ist, `Super + Space` zu drücken, um das Omarchy Menu einzublenden, und von hier aus kannst du so ziemlich alles machen.

Aber das Omarchy-Menü ist nicht einmal dafür gedacht, die meiste Zeit die Hauptart zu sein, das System zu bedienen. Es geht noch schneller! Alle wichtigsten Anwendungen sind direkt an einzelne Tastenkürzel gebunden. Du startest das Terminal mit `Super + Return` und einen Browser mit `Super + Shift + Return`. Probier eins nach dem anderen aus, und du siehst die Magie des Tilings von Hyprland in Aktion:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Du kannst dann `Super + J` drücken, um sie übereinander statt nebeneinander zu stapeln:

 ![navigation-stacked](images/navigation-stacked.webp)

Drück `Super + J` erneut, um sie in ihre Positionen nebeneinander zurückzubringen. Probier dann `Super + Shift + Arrow Right`, während du im Browser bist, um die Fenster zu vertauschen.

Probier jetzt `Super + Shift + T`, um die Activity zu starten. Das erscheint als schwebendes Fenster, mit einer Titelleiste, an der du es ziehen kannst, und Schaltflächen zum Minimieren, Maximieren, Kacheln und Schließen. Jedes schwebende Fenster bekommt eine, wo auch immer es ist. Du kannst es mit seiner Kachel-Schaltfläche oder mit `Super + T` kacheln (und das erneut drücken, um es wieder schwebend zu machen, da ein gekacheltes Fenster keine Titelleiste hat). Drück jetzt `Super + Shift + F`, um den Dateimanager zu öffnen. Du hast dann ein sauberes Vierer-Setup:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Du navigierst mit `Super + Arrow` zwischen dem Fenster, das aktiv sein soll. Das wechselt den Fokus und bewegt den Cursor in die Mitte der neuen Anwendung. Am Rand eines Bildschirms geht es weiter zum Monitor auf dieser Seite.

Wenn du `Super + Shift + 2` drückst, verschiebst du die aktuell fokussierte Anwendung auf den zweiten Workspace. `Super + Shift + 1` verschiebt sie zurück. (Und `Super + Shift + Alt + 2` verschiebt die aktuell fokussierte Anwendung auf den zweiten Workspace, ohne zu ihm zu wechseln).

Bei mehr als einem Monitor hat jeder Monitor seine eigenen Workspaces 1 bis 10. `Super + 2` geht zum zweiten Workspace des Monitors, auf dem du dich befindest, und die obere Leiste jedes Monitors zeigt seine eigenen Workspaces und den, den er gerade anzeigt. `Super + Tab` durchläuft die Workspaces auf dem Monitor, auf dem du dich befindest. `Super + Shift + Ctrl + Arrows` verschiebt das Fenster, in dem du dich befindest, auf den Monitor in dieser Richtung, auf den Workspace, den er anzeigt, und `Super + Shift + Alt + Arrows` verschiebt den Workspace, auf dem du dich befindest, auf den Monitor in dieser Richtung, wo er dieselbe Nummer übernimmt, wenn sie frei ist. Ein Monitor behält seine Workspaces, wenn du ihn aussteckst: Sie schließen sich einem anderen Bildschirm an, nummeriert nach denen, die er bereits hat, und gehen unter ihren alten Nummern zurück, wenn der Monitor zurückkehrt.

Wenn du `Super` gedrückt hältst und mit der Maus auf ein Fenster klickst, kannst du neu anordnen, wo es sitzt. Wenn du `Super` gedrückt hältst und die rechte Maustaste verwendest, kannst du die Größe des Fensters frei ändern.

Du schließt ein Fenster mit `Super + W` oder `Super + Q` (und alle Fenster mit `Ctrl + Alt + Delete`).

Du kannst auch mit `Super + F` in den Vollbildmodus gehen oder mit `Super + Alt + F` sogar nur auf volle Breite (wobei die obere Leiste bleibt) oder mit `Super + Ctrl + F` in den Vollbildmodus innerhalb eines Fensters (gut für YouTube!).

### Dwindle vs Scrolling-Layout

Das Standardlayout von Omarchy heißt dwindle. Es hält alle Fenster, die du auf einem einzelnen Workspace öffnest, jederzeit sichtbar, selbst wenn es sie dafür verkleinern muss.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Aber du kannst auch wählen, einen Workspace in das Scrolling-Layout zu verwandeln, in dem Fenster nebeneinander aufgereiht sind, über die sichtbare Kante des Displays hinaus. Oder du kannst ihn schwebend machen, in dem Fenster frei überlappen und du sie selbst platzierst.

`Super + L` zu drücken macht einen einzelnen Workspace schwebend, es erneut zu drücken macht ihn zum Scrolling-Layout, und ein drittes Drücken bringt ihn zu dwindle zurück. `Super + Alt + L` geht sie in der anderen Richtung durch. Ein Fenster, das ohnehin schwebt — eines, das du mit `Super + T` herausgelöst hast, oder eine App, die immer schwebend öffnet — bleibt schwebend, wenn der Workspace zum Tiling zurückwechselt. Die obere Leiste kennzeichnet den Workspace, auf dem du dich befindest, mit seinem Layout: ein Quadrat für dwindle, ein Dreieck für schwebend und ein Kreis für Scrolling. Auf diese Markierung zu klicken durchläuft das Layout ebenfalls, und das tut auch die Display-Taste bei Laptops, die eine haben.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Die Wahl gilt pro Workspace, und sie bleibt bestehen. So kannst du Workspace 1 auf dwindle zum Surfen und Workspace 2 auf Scrolling für Code behalten, und sie kommen nach einem Neustart so zurück.

Wenn du das Scrolling-Layout als Standard verwenden möchtest, kannst du das in `~/.config/hypr/looknfeel.lua` einstellen:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Schwebende Workspaces

Ein schwebender Workspace funktioniert wie ein traditioneller Desktop: Fenster überlappen, und du verschiebst und skalierst sie selbst. Jedes Fenster bekommt eine Titelleiste in den Farben deines Themes, mit Schaltflächen zum Minimieren, Maximieren, Kacheln und Schließen. `Super + M` minimiert das fokussierte Fenster ebenfalls. Ein minimiertes Fenster wartet im Dock; klick auf seine App, um es zurückzubringen. Klick auf ein Fenster, um es nach vorne zu bringen. Ändere seine Größe von jeder Kante oder Ecke aus. Doppelklick auf eine Titelleiste, um das Fenster zu maximieren und dabei die obere Leiste sichtbar zu lassen, und erneut, um seine alte Größe zurückzubekommen. Chrome und andere Chromium-basierte Browser bekommen dieselbe Titelleiste, weil Omarchy sie so einstellt, dass sie die Titelleiste des Systems verwenden. Ein Browser, den du auf seinen eigenen Rahmen zurückgeschaltet hast, überspringt die Titelleiste und verwendet stattdessen seine eigene Kopfzeile; `Super + Alt + F` maximiert ihn, und `Super + M` minimiert ihn.

Jeder Workspace hat ein Dock, mit deinen angehefteten Apps, allem, was läuft, und einem Raster aller Apps hinter der Apps-Schaltfläche, das auch `Super + Alt + Space` und _Apps_ im Omarchy-Menü öffnen. Rechtsklick auf eine App im Raster, oder drück `Delete`, um sie zu deinstallieren. Klick auf eine App, um sie zu öffnen oder ihr Fenster nach vorne zu bringen; klick erneut, um durch ihre Fenster zu wechseln. Files bringt nur ein Fenster vom Workspace zurück, auf dem du dich befindest, und öffnet andernfalls ein neues, und Terminal und Agent starten immer ein weiteres, wobei ein minimiertes Fenster jedoch zuerst zurückkommt. Mittelklick öffnet ein neues Fenster. Zieh ein Symbol entlang des Docks, um es zu verschieben; eine laufende App zwischen die anderen zu ziehen behält sie dort. Rechtsklick, um eine App im Dock zu behalten, sie herauszunehmen oder sie zu beenden. Das Dock bleibt draußen, solange ein Workspace leer ist, und sobald der Workspace ein Fenster hat, versteckt es sich, bis der Zeiger seine Kante erreicht. Ein Vollbildfenster versteckt es vollständig. Zieh die Apps-Schaltfläche zu einer anderen Kante des Bildschirms, um das Dock dorthin zu verschieben. Rechtsklick darauf für _Position_, um eine Kante auszuwählen, _Layout_, um das Standardlayout festzulegen, wie es _Appearance > Workspace Layout_ tut, und _Visibility_, um das Dock immer eingeschaltet zu lassen, es von der ersten App verstecken zu lassen oder es immer versteckt zu lassen. `omarchy dock visibility always` stellt das von einem Terminal aus ein. Die Symbole stehen auf einem leeren Workspace nackt da, und auf einem glasigen Regal, das alles dahinter verschwimmen lässt, sobald der Workspace ein Fenster hat; _Background_ im selben Menü lässt sie stattdessen immer _Glassy_ oder _Clear_, wie es _Appearance > Dock > Dock Background_ und `omarchy dock background glassy` tun. Die Position ist auch unter _Appearance > Dock > Dock Position_, und `omarchy dock position left` stellt sie von einem Terminal aus ein. Apps, die du im Dock behältst, sind verblasst, solange sie nicht laufen. Um das Dock auszuschalten, verwende _Appearance > Dock > Dock Visibility > Disable Dock_ oder `omarchy dock visibility off`.

Neue Workspaces, und alle, denen du mit `Super + L` kein eigenes Layout gegeben hast, verwenden das Standardlayout. Das Ändern des Standards setzt jeden Workspace ohne Fenster auf ihn zurück, während einer mit Fenstern darauf das Layout behält, das er hat. Ein zum Dock minimiertes Fenster zählt immer noch als ein Fenster auf dem Workspace, den es verlassen hat. Wähl es unter _Appearance > Workspace Layout_: Tiling, Floating oder Scrolling. `omarchy hyprland workspace layout default scrolling` stellt es von einem Terminal aus ein.

### Fenster gruppieren

Fenster können mit `Super + G` gruppiert werden. Sobald du in einer Gruppe bist, gehört jedes Fenster, das du startest, solange das aktiv ist, zu der Gruppe. Du kannst dich zwischen diesen gruppierten Fenstern mit `Super + Ctrl + Arrow Left/Right` bewegen oder mit `Super + Alt + 1/2/3/4` direkt zu gruppierten Fenstern in der Reihenfolge gehen.

Du kannst ein Fenster mit `Super + Alt + G` aus der Gruppierung herausbewegen oder die gesamte Gruppe auflösen, indem du erneut `Super + G` drückst. Schließlich kannst du Fenster außerhalb der Gruppe mit `Super + Alt + Arrows` in sie hineinbewegen.

### Fenster herauslösen

Du kannst ein Fenster mit `Super + O` aus seiner Workspace-Zuordnung herauslösen. Das heftet es als schwebendes Fenster an, das dir folgt, auf welchen Workspace auch immer du gehst. Großartig für Videoplayer und dergleichen.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-Workspace

Es gibt einen speziellen Scratchpad-Workspace in voller Größe, der sich über den Workspace legt, auf dem du dich gerade befindest. Du greifst auf das, was darauf ist, mit `Super + S` zu, und du platzierst Fenster dort mit `Super + Alt + S`.

Er funktioniert gut für Steuerungen oder ein Terminal, mit dem du schnell interagieren willst, ohne den aktuellen Workspace zu verlassen.

### Quake-Konsole

Schließlich gibt es eine Quake-Konsole mit halber Höhe, die sich über den Workspace herunterklappt, auf dem du dich gerade befindest. Schalte sie mit `Super + the key above Tab` um (grave auf US-Layouts), und platziere ein Fenster dort mit `Super + Shift + the key above Tab`.

Beim ersten Öffnen startet sie deinen Standard-Agent oder bittet dich, einen auszuwählen, wenn du noch keinen gewählt hast. Solange die Konsole ein einzelnes Fenster enthält, klappt sie als zentriertes Panel herunter, statt sich über den Bildschirm zu spannen. Leg eine zweite App darauf, und sie geht zur vollen Breite zurück, damit die beiden Platz haben, nebeneinander zu sitzen.

Um ein Fenster entweder vom Scratchpad oder von der Konsole herunterzubewegen, sende es direkt auf einen anderen Workspace mit etwas wie `Super + Shift + 1`.

### Das braucht etwas Eingewöhnung!

Es dauert eine Weile, sich daran zu gewöhnen, deinen Desktop so zu navigieren, aber sobald du es tust, wird es schwer sein, zu einer traditionellen mausgesteuerten Desktop-Erfahrung zurückzukehren!
