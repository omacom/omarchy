# Navigation

Alles in Omarchy passiert über die Tastatur — _ALLES!_ Wenn das System zum ersten Mal startet, kannst du mit der Maus allein buchstäblich nichts machen. Aber du kannst `Super + Space` drücken, um das Omarchy-Menü einzublenden, und von hier aus kannst du so gut wie alles machen.

Aber das Omarchy-Menü ist nicht einmal dafür gedacht, die meiste Zeit die Hauptmethode zur Bedienung des Systems zu sein. Das geht noch schneller! Alle wichtigsten Anwendungen sind direkt an einzelne Tastenkombinationen gebunden. Du startest das Terminal mit `Super + Return` und einen Browser mit `Super + Shift + Return`. Probiere das eine nach dem anderen aus, und du wirst die Magie des Tiling von Hyprland in Aktion sehen:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Du kannst dann `Super + J` drücken, um sie übereinander statt nebeneinander zu stapeln:

 ![navigation-stacked](images/navigation-stacked.webp)

Drücke erneut `Super + J`, um sie wieder in ihre nebeneinanderliegenden Positionen zu bringen. Probiere dann `Super + Shift + Arrow Right`, während du im Browser bist, um die Fenster zu vertauschen.

Probiere jetzt `Super + Shift + T`, um den Activity-Monitor zu starten. Der erscheint als schwebendes Fenster mit einer Titelleiste, an der du ihn ziehen kannst, und Schaltflächen zum Minimieren, Maximieren, Kacheln und Schließen. Jedes schwebende Fenster bekommt eine, egal wo es ist. Du kannst es mit seiner Kachel-Schaltfläche oder `Super + T` kacheln (und das erneut drücken, um es wieder schwebend zu machen, da ein gekacheltes Fenster keine Titelleiste hat). Drücke jetzt `Super + Shift + F`, um den Dateimanager zu öffnen. Du wirst ein ordentliches Vierer-Setup haben:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Du navigierst mit `Super + Arrow` zwischen den Fenstern, von denen du willst, dass sie aktiv sind. Das wechselt den Fokus und bewegt den Cursor in die Mitte der neuen Anwendung. Am Rand eines Bildschirms geht es weiter zum Monitor auf dieser Seite.

Wenn du `Super + Shift + 2` drückst, verschiebst du die aktuell fokussierte Anwendung auf den zweiten Arbeitsbereich. `Super + Shift + 1` verschiebt sie zurück. (Und `Super + Shift + Alt + 2` verschiebt die aktuell fokussierte Anwendung auf den zweiten Arbeitsbereich, ohne dorthin zu wechseln).

Bei mehr als einem Monitor hat jeder Monitor seine eigenen Arbeitsbereiche 1 bis 10. `Super + 2` geht zum zweiten Arbeitsbereich des Monitors, auf dem du bist, und die obere Leiste jedes Monitors zeigt seine eigenen Arbeitsbereiche und den, den er gerade zeigt. `Super + Tab` durchläuft die Arbeitsbereiche auf dem Monitor, auf dem du bist. `Super + Shift + Ctrl + Arrows` verschiebt das Fenster, auf dem du bist, auf den Monitor in dieser Richtung, auf den Arbeitsbereich, den er gerade zeigt, und `Super + Shift + Alt + Arrows` verschiebt den Arbeitsbereich, auf dem du bist, hinüber auf den Monitor in dieser Richtung, wo er dieselbe Nummer bekommt, wenn sie frei ist. Ein Monitor behält seine Arbeitsbereiche, wenn du ihn absteckst: Sie schließen sich denen eines anderen Bildschirms an, nummeriert nach denen, die er bereits hat, und kehren unter ihren alten Nummern zurück, wenn der Monitor wieder da ist.

Wenn du `Super` gedrückt hältst und mit der Maus auf ein Fenster klickst, kannst du neu anordnen, wo es sitzt. Wenn du `Super` gedrückt hältst und die rechte Maustaste verwendest, kannst du die Größe des Fensters frei ändern.

Du schließt ein Fenster mit `Super + W` oder `Super + Q` (und alle Fenster mit `Ctrl + Alt + Delete`).

Du kannst auch mit `Super + F` in den Vollbildmodus gehen oder sogar nur auf volle Breite (unter Beibehaltung der oberen Leiste) mit `Super + Alt + F` oder in den Vollbildmodus innerhalb eines Fensters mit `Super + Ctrl + F` (gut für YouTube!).

### Dwindle vs. Scrolling-Layout

Omarchys Standardlayout heißt dwindle. Es hält alle Fenster, die du auf einem einzelnen Arbeitsbereich öffnest, jederzeit sichtbar, auch wenn es sie dafür verkleinern muss.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Aber du kannst einen Arbeitsbereich auch in das Scrolling-Layout verwandeln, bei dem Fenster nebeneinander aufgereiht sind, über den sichtbaren Rand des Displays hinaus. Oder du kannst ihn schwebend machen, bei dem sich Fenster frei überlappen und du sie selbst platzierst.

`Super + L` zu drücken macht einen einzelnen Arbeitsbereich schwebend, es erneut zu drücken macht ihn zum Scrolling-Layout, und ein drittes Drücken bringt ihn zurück zu dwindle. `Super + Alt + L` geht in der anderen Richtung durch sie hindurch. Ein Fenster, das sowieso schwebt — eines, das du mit `Super + T` herausgelöst hast, oder eine App, die immer schwebend öffnet — bleibt schwebend, wenn der Arbeitsbereich zurück zum Kacheln geht. Die obere Leiste kennzeichnet den Arbeitsbereich, auf dem du bist, mit seinem Layout: ein Quadrat für dwindle, ein Dreieck für schwebend und ein Kreis für Scrolling. Auf diese Kennzeichnung zu klicken wechselt das Layout ebenfalls, und das tut auch die Display-Taste an Laptops, die eine haben.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Die Wahl gilt pro Arbeitsbereich, und sie bleibt bestehen. So kannst du Arbeitsbereich 1 auf dwindle zum Surfen und Arbeitsbereich 2 auf Scrolling für Code lassen, und sie kommen nach einem Neustart so zurück.

Wenn du das Scrolling-Layout als Standard verwenden möchtest, kannst du das in `~/.config/hypr/looknfeel.lua` festlegen:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Schwebende Arbeitsbereiche

Ein schwebender Arbeitsbereich funktioniert wie ein traditioneller Desktop: Fenster überlappen sich, und du verschiebst sie und änderst ihre Größe selbst. Jedes Fenster bekommt eine Titelleiste in den Farben deines Themas, mit Schaltflächen zum Minimieren, Maximieren, Kacheln und Schließen. `Super + M` minimiert das fokussierte Fenster ebenfalls. Ein minimiertes Fenster wartet im Dock; klicke auf seine App, um es zurückzuholen. Klicke auf ein Fenster, um es nach vorne zu bringen. Ändere seine Größe von jeder Kante oder Ecke aus. Doppelklicke auf eine Titelleiste, um das Fenster zu maximieren, während die obere Leiste sichtbar bleibt, und erneut, um seine alte Größe zurückzubekommen. Chrome und andere auf Chromium basierende Browser, Disks und Document Viewer überspringen die Titelleiste und verwenden stattdessen ihre eigene Kopfzeile; `Super + Alt + F` maximiert sie, und `Super + M` minimiert sie.

Jeder Arbeitsbereich hat ein Dock, mit deinen angehefteten Apps, allem, was gerade läuft, und einem Raster jeder App hinter der Apps-Schaltfläche, die `Super + Alt + Space` und _Apps_ im Omarchy-Menü ebenfalls öffnen. Klicke mit der rechten Maustaste auf eine App im Raster oder drücke `Delete`, um sie zu deinstallieren. Klicke auf eine App, um sie zu öffnen oder ihr Fenster nach vorne zu bringen; klicke erneut, um durch ihre Fenster zu wechseln. Files holt nur ein Fenster vom Arbeitsbereich zurück, auf dem du bist, und öffnet sonst ein neues, und Terminal und Agent starten immer ein weiteres, wobei allerdings ein minimiertes Fenster zuerst zurückkommt. Ein Mittelklick öffnet ein neues Fenster. Ziehe ein Symbol entlang des Docks, um es zu verschieben; eine laufende App zwischen die anderen zu ziehen, behält sie dort. Klicke mit der rechten Maustaste, um eine App im Dock zu behalten, sie herauszunehmen oder sie zu beenden. Das Dock bleibt draußen, während ein Arbeitsbereich leer ist, und sobald der Arbeitsbereich ein Fenster hat, versteckt es sich, bis der Zeiger seine Kante erreicht. Ein Vollbildfenster versteckt es vollständig. Ziehe die Apps-Schaltfläche in Richtung einer anderen Kante des Bildschirms, um das Dock dorthin zu verschieben. Klicke mit der rechten Maustaste darauf für _Position_, um eine Kante auszuwählen, _Layout_, um das Standardlayout festzulegen, wie es _Appearance > Workspace Layout_ tut, und _Visibility_, um das Dock immer eingeschaltet zu lassen, es von der ersten App verstecken zu lassen oder es immer versteckt zu lassen. `omarchy dock visibility always` stellt das von einem Terminal aus ein. Die Symbole stehen auf einer glasartigen Ablage, die alles unscharf macht, was hinter ihnen ist; _Background > Clear_ im selben Menü lässt sie stattdessen blank, wie es _Appearance > Dock > Dock Background > Clear Dock_ und `omarchy dock background none` tun. Die Position befindet sich auch unter _Appearance > Dock > Dock Position_, und `omarchy dock position left` stellt sie von einem Terminal aus ein. Apps, die du im Dock behältst, sind ausgeblasst, während sie nicht laufen. Um das Dock auszuschalten, verwende _Appearance > Dock > Dock Visibility > Disable Dock_ oder `omarchy dock visibility off`.

Neue Arbeitsbereiche und alle, denen du mit `Super + L` kein eigenes Layout gegeben hast, verwenden das Standardlayout. Das Ändern des Standards setzt jeden Arbeitsbereich ohne Fenster darauf zurück, während einer mit Fenstern darauf das Layout behält, das er hat. Ein ins Dock minimiertes Fenster zählt weiterhin als Fenster auf dem Arbeitsbereich, den es verlassen hat. Wähle es unter _Appearance > Workspace Layout_ aus: Tiling, Floating oder Scrolling. `omarchy hyprland workspace layout default scrolling` stellt das von einem Terminal aus ein.

### Fenster gruppieren

Fenster können mit `Super + G` gruppiert werden. Sobald du in einer Gruppe bist, gehört jedes Fenster, das du startest, während diese aktiv ist, zur Gruppe. Du kannst dich mit `Super + Ctrl + Arrow Left/Right` zwischen diesen gruppierten Fenstern bewegen oder mit `Super + Alt + 1/2/3/4` direkt zu gruppierten Fenstern in der Reihenfolge gehen.

Du kannst ein Fenster mit `Super + Alt + G` aus der Gruppierung herausbewegen oder die gesamte Gruppe auflösen, indem du erneut `Super + G` drückst. Schließlich kannst du Fenster außerhalb der Gruppe mit `Super + Alt + Arrows` in sie hineinbewegen.

### Fenster herauslösen

Du kannst ein Fenster mit `Super + O` aus seiner Arbeitsbereich-Zuordnung herauslösen. Das heftet es als schwebendes Fenster an, das dir folgt, auf welchen Arbeitsbereich du auch gehst. Großartig für Videoplayer und dergleichen.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-Arbeitsbereich

Es gibt einen speziellen Scratchpad-Arbeitsbereich in voller Größe, der sich über den Arbeitsbereich legt, auf dem du gerade bist. Du greifst mit `Super + S` auf das zu, was auf ihm ist, und du platzierst Fenster dort mit `Super + Alt + S`.

Er eignet sich gut für Steuerelemente oder ein Terminal, mit dem du schnell interagieren willst, ohne den aktuellen Arbeitsbereich zu verlassen.

### Quake-Konsole

Schließlich gibt es eine Quake-Konsole mit halber Höhe, die über den Arbeitsbereich herunterklappt, auf dem du gerade bist. Schalte sie mit `Super + the key above Tab` um (Grave auf US-Layouts), und platziere ein Fenster dort mit `Super + Shift + the key above Tab`.

Beim ersten Öffnen startet sie deinen Standard-Agenten oder bittet dich, einen auszuwählen, wenn du noch keinen gewählt hast. Während die Konsole ein einzelnes Fenster enthält, klappt sie als zentriertes Bedienfeld herunter, statt sich über den Bildschirm zu erstrecken. Wenn du eine zweite App darauf setzt, geht sie zurück auf die volle Breite, damit die beiden Platz haben, nebeneinander zu sitzen.

Um ein Fenster entweder vom Scratchpad oder von der Konsole wegzubewegen, sende es direkt auf einen anderen Arbeitsbereich mit etwas wie `Super + Shift + 1`.

### Man muss sich erst daran gewöhnen!

Es dauert eine Weile, sich daran zu gewöhnen, deinen Desktop so zu navigieren, aber sobald du es tust, wird es schwer sein, zu einer traditionellen, mausgesteuerten Desktop-Erfahrung zurückzukehren!
