# Fenster & Workspaces

Omarchy ist ein Tiling-Desktop: Fenster ordnen sich selbst so an, dass sie den Bildschirm füllen, statt sich zu überlappen, und du wechselst zwischen ihnen und zwischen Workspaces (virtuellen Desktops) über die Tastatur. Alles in Omarchy passiert über die Tastatur. _ALLES!_

Wenn das System zum ersten Mal startet, bekommst du einen leeren Workspace mit der oberen Leiste und dem Dock, und du kannst im Dock auf eine App klicken oder auf das Omarchy-Logo in der oberen Leiste. Aber der schnelle Weg ist, `Super + Space` zu drücken, um das Omarchy-Menü einzublenden, und von hier aus kannst du so ziemlich alles machen.

![Ein leerer Workspace mit der oberen Leiste oben und dem Dock mit angehefteten Apps unten](images/navigation-dock.webp)

Aber das Omarchy-Menü ist gar nicht als die Hauptart gedacht, das System die meiste Zeit zu bedienen. Du kannst noch schneller sein! Alle wichtigsten Apps sind direkt an einzelne Hotkeys gebunden. Du startest das Terminal mit `Super + Return` und einen Browser mit `Super + Shift + Return`. Probier beides nacheinander aus, und du wirst die Magie des Tilings von Hyprland in Aktion sehen:

![Ein Browser und ein Terminal nebeneinander getilt](images/navigation-browser-terminal.webp)

Du kannst dann `Super + J` drücken, um sie übereinander statt nebeneinander zu stapeln:

![Der Browser über dem Terminal gestapelt](images/navigation-stacked.webp)

Drück `Super + J` noch einmal, um sie wieder in ihre Positionen nebeneinander zurückzubringen. Probier dann `Super + Shift + Arrow Right`, während du im Browser bist, um die Fenster zu tauschen.

Probier jetzt `Super + Shift + T`, um den Activity Monitor zu starten. Der erscheint als schwebendes Fenster, mit einer Titelleiste, an der du ihn ziehen kannst, und Schaltflächen zum Minimieren, Maximieren, Tilen und Schließen. Jedes schwebende Fenster bekommt eine, egal wo es ist. Du kannst es mit seiner Tile-Schaltfläche oder mit `Super + T` tilen (und das noch einmal drücken, um es wieder schwebend zu machen, da ein getiltes Fenster keine Titelleiste hat). Drück jetzt `Super + Shift + F`, um den Dateimanager zu öffnen. Du hast dann ein sauberes Vierer-Setup:

![Vier getilte Fenster: Browser, Terminal, Activity Monitor und Dateimanager](images/navigation-fourway-tiling.webp)

### Herumbewegen

Das sind die Hotkeys, die du den ganzen Tag benutzen wirst. Die vollständige Liste steht in [Hotkeys](10-hotkeys.md), und `Super + K` zeigt sie auf dem Bildschirm an.

| Hotkey | Funktion |
| --- | --- |
| `Super + Arrow` | Fokus auf das Fenster in dieser Richtung verschieben. Der Cursor bewegt sich in seine Mitte, und am Rand eines Bildschirms wechselt der Fokus weiter zum Monitor auf dieser Seite |
| `Super + Shift + Arrow` | Das Fenster mit dem in dieser Richtung tauschen |
| `Super + 2` | Zum zweiten Workspace gehen |
| `Super + Shift + 2` | Das fokussierte Fenster zum zweiten Workspace verschieben (`Super + Shift + 1` verschiebt es zurück) |
| `Super + Shift + Alt + 2` | Das fokussierte Fenster zum zweiten Workspace verschieben, ohne zu ihm zu wechseln |
| `Super + W` oder `Super + Q` | Das Fenster schließen |
| `Ctrl + Alt + Delete` | Alle Fenster schließen |
| `Super + F` | Vollbild |
| `Super + Alt + F` | Volle Breite, wobei die obere Leiste bleibt |
| `Super + Ctrl + F` | Vollbild innerhalb des Fensters (gut für YouTube!) |

Wenn du `Super` gedrückt hältst und mit der Maus auf ein Fenster klickst, kannst du neu anordnen, wo es sitzt. Wenn du `Super` gedrückt hältst und die rechte Maustaste benutzt, kannst du die Größe des Fensters frei ändern.

### Mehr als ein Monitor

Mit mehr als einem Monitor hat jeder Monitor seine eigenen Workspaces 1 bis 10, und die obere Leiste jedes Monitors zeigt seine eigenen Workspaces und den, den er gerade anzeigt.

- `Super + 2` geht zum zweiten Workspace des Monitors, auf dem du dich befindest.
- `Super + Tab` wechselt durch die Workspaces auf dem Monitor, auf dem du dich befindest.
- `Super + Shift + Ctrl + Arrows` verschiebt das Fenster, in dem du dich befindest, auf den Monitor in dieser Richtung, auf den Workspace, den er gerade anzeigt.
- `Super + Shift + Alt + Arrows` verschiebt den Workspace, auf dem du dich befindest, auf den Monitor in dieser Richtung, wo er dieselbe Nummer übernimmt, wenn sie frei ist.

Ein Monitor behält seine Workspaces, wenn du ihn absteckst: Sie schließen sich denen eines anderen Bildschirms an, nummeriert nach denen, die er schon hat, und kehren unter ihren alten Nummern zurück, wenn der Monitor wieder da ist.

### Dwindle vs. Scrolling-Layout

Das Standardlayout von Omarchy heißt dwindle. Es hält alle Fenster, die du auf einem einzelnen Workspace öffnest, jederzeit sichtbar, selbst wenn es sie dafür verkleinern muss.

![Das dwindle-Layout mit drei Fenstern, die sich einen Workspace teilen](images/navigation-dwindle-layout.webp)

Aber du kannst einen Workspace auch in das Scrolling-Layout verwandeln, in dem Fenster nebeneinander aufgereiht sind, über den sichtbaren Rand des Displays hinaus. Oder du kannst ihn schwebend machen, wo Fenster sich frei überlappen und du sie selbst platzierst.

![Das Scrolling-Layout mit zwei Fenstern in voller Höhe und einem Hinweis, dass das Workspace-Layout auf Scrolling gesetzt ist](images/navigation-scrolling-layout.webp)

`Super + L` zu drücken macht einen einzelnen Workspace schwebend, es noch einmal zu drücken macht ihn zum Scrolling-Layout, und ein drittes Mal bringt ihn zu dwindle zurück. `Super + Alt + L` geht in die andere Richtung durch sie hindurch.

Die obere Leiste markiert den Workspace, auf dem du dich befindest, mit seinem Layout: ein Quadrat für dwindle, ein Dreieck für schwebend und ein Kreis für Scrolling. Auf diese Markierung zu klicken wechselt das Layout ebenfalls, und das tut auch die Display-Taste auf Laptops, die eine haben.

Die Wahl gilt pro Workspace, und sie bleibt bestehen. Du kannst also Workspace 1 auf dwindle zum Browsen und Workspace 2 auf Scrolling für Code lassen, und sie kommen nach einem Neustart so zurück.

Ein Fenster, das ohnehin schwebt (eines, das du mit `Super + T` herausgelöst hast, oder eine App, die immer schwebend öffnet), bleibt schwebend, wenn der Workspace zum Tiling zurückgeht.

### Das Standardlayout

Neue Workspaces und alle, denen du mit `Super + L` kein eigenes Layout gegeben hast, benutzen das Standardlayout. Wähl es unter _Darstellung > Workspace Layout_: Tiling, Floating oder Scrolling. `omarchy hyprland workspace layout default scrolling` setzt es aus einem Terminal.

Das Standardlayout zu ändern setzt jeden Workspace ohne Fenster darauf zurück, während einer mit Fenstern darauf das Layout behält, das er hat. Ein zum Dock minimiertes Fenster zählt immer noch als Fenster auf dem Workspace, den es verlassen hat.

### Schwebende Workspaces

Ein schwebender Workspace funktioniert wie ein traditioneller Desktop: Fenster überlappen sich, und du verschiebst und skalierst sie selbst. Jedes Fenster bekommt eine Titelleiste in den Farben deines Themes, mit Schaltflächen zum Minimieren, Maximieren, Tilen und Schließen.

![Ein schwebender Workspace mit überlappenden Fenstern, jedes mit einer Titelleiste und Schaltflächen zum Minimieren, Maximieren, Tilen und Schließen](images/navigation-floating-workspace.webp)

- Klick auf ein Fenster, um es nach vorne zu bringen.
- Ändere seine Größe von jeder Kante oder Ecke aus.
- Doppelklick auf eine Titelleiste, um das Fenster zu maximieren und dabei die obere Leiste sichtbar zu lassen, und noch einmal, um seine alte Größe zurückzubekommen.
- `Super + M` minimiert das fokussierte Fenster ebenfalls. Ein minimiertes Fenster wartet im Dock; klick auf seine App, um es zurückzubringen.

Chrome und andere Chromium-basierte Browser bekommen dieselbe Titelleiste, weil Omarchy sie so einstellt, dass sie die System-Titelleiste benutzen. Ein Browser, den du auf seinen eigenen Rahmen zurückgeschaltet hast, überspringt die Titelleiste und benutzt stattdessen seine eigene Kopfzeile; `Super + Alt + F` maximiert ihn, und `Super + M` minimiert ihn.

### Das Dock

Jeder Workspace hat ein Dock mit deinen angehefteten Apps, allem, was gerade läuft, und einer Apps-Schaltfläche, die ein Raster mit jeder App öffnet. `Super + Alt + Space` und _Apps_ im Omarchy-Menü öffnen dieses Raster ebenfalls. Das Dock bleibt draußen, solange ein Workspace leer ist, und sobald der Workspace ein Fenster hat, versteckt es sich, bis der Zeiger seine Kante erreicht. Ein Vollbildfenster versteckt es vollständig.

![Das Dock über zwei getilten Fenstern, dem Dateimanager und Neovim](images/navigation-dock-windows.webp)

![Das Apps-Raster mit einem Suchfeld und einem Icon für jede installierte App](images/navigation-apps-grid.webp)

| Mach das | Um zu |
| --- | --- |
| Auf eine App klicken | Sie öffnen oder ihr Fenster nach vorne bringen. Erneut klicken, um durch ihre Fenster zu wechseln |
| Mit der mittleren Maustaste auf eine App klicken | Ein neues Fenster öffnen |
| Mit der rechten Maustaste auf eine App klicken | Sie im Dock behalten, sie herausnehmen oder sie beenden |
| Ein Icon am Dock entlang ziehen | Es verschieben. Eine laufende App zwischen die anderen zu ziehen behält sie dort |
| Die Apps-Schaltfläche zu einer anderen Kante des Bildschirms ziehen | Das Dock dorthin verschieben |
| Mit der rechten Maustaste auf die Apps-Schaltfläche klicken | _Position_, _Layout_, _Sichtbarkeit_ und _Hintergrund_ festlegen |
| Mit der rechten Maustaste auf eine App im Raster klicken oder `Delete` drücken | Sie deinstallieren |

Ein paar Apps reagieren anders auf einen Klick. Files bringt nur ein Fenster vom Workspace zurück, auf dem du dich befindest, und öffnet sonst ein neues. Terminal und Agent starten immer ein weiteres Fenster, wobei ein minimiertes Fenster aber zuerst zurückkommt. Apps, die du im Dock behältst, sind ausgegraut, solange sie nicht laufen.

Das Menü der Apps-Schaltfläche, _Darstellung_ im Omarchy-Menü und Befehle in einem Terminal ändern alle dieselben Einstellungen:

| Einstellung | Was sie tut | Im Omarchy-Menü | Aus einem Terminal |
| --- | --- | --- | --- |
| _Position_ | Wählt die Kante des Bildschirms, an der das Dock sitzt | _Darstellung > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Legt [das Standardlayout](#the-default-layout) fest | _Darstellung > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Sichtbarkeit_ | Lässt das Dock immer an, lässt die erste App es ausblenden oder lässt es immer ausgeblendet | _Darstellung > Dock > Sichtbarkeit_ | `omarchy dock visibility always` |
| _Hintergrund_ | Behält die Icons immer _Glassy_ oder _Clear_ | _Darstellung > Dock > Hintergrund_ | `omarchy dock background glassy` |

Wenn du keinen Hintergrund festlegst, stehen die Icons nackt auf einem leeren Workspace und auf einem glasigen Regal, das alles dahinter verwischt, sobald der Workspace ein Fenster hat.

Um das Dock auszuschalten, benutz _Darstellung > Dock > Sichtbarkeit > Deaktivieren_ oder `omarchy dock visibility off`.

### Fenster gruppieren

Eine Gruppe sind mehrere Fenster, die sich ein Tile teilen, wie Tabs. Du gruppierst Fenster mit `Super + G`. Sobald du in einer Gruppe bist, gehört jedes Fenster, das du startest, während diese aktiv ist, zur Gruppe. Du kannst mit `Super + Ctrl + Arrow Left/Right` zwischen diesen gruppierten Fenstern wechseln oder mit `Super + Alt + 1/2/3/4` direkt zu gruppierten Fenstern in Reihenfolge gehen.

Du kannst ein Fenster mit `Super + Alt + G` aus der Gruppierung herausbewegen oder die gesamte Gruppe auflösen, indem du `Super + G` noch einmal drückst. Schließlich kannst du Fenster außerhalb der Gruppe mit `Super + Alt + Arrows` in sie hineinbewegen.

### Fenster herauslösen

Du kannst ein Fenster mit `Super + O` aus seiner Workspace-Zuteilung herauslösen. Das heftet es als schwebendes Fenster an, das dir auf jeden Workspace folgt, zu dem du gehst. Großartig für Videoplayer und dergleichen.

![Der Activity Monitor, herausgelöst und schwebend über zwei getilten Fenstern](images/navigation-popped-window.webp)

### Scratchpad-Workspace

Es gibt einen speziellen Scratchpad-Workspace in voller Größe, der sich über den Workspace legt, auf dem du dich gerade befindest. Du greifst mit `Super + S` auf das zu, was darauf ist, und du platzierst Fenster dort mit `Super + Alt + S`.

Das funktioniert gut für Steuerelemente oder ein Terminal, mit dem du schnell interagieren willst, ohne den aktuellen Workspace zu verlassen.

### Quake-Konsole

Schließlich gibt es eine Quake-Konsole mit halber Höhe, die über den Workspace herunterklappt, auf dem du dich gerade befindest. Schalte sie mit `Super + the key above Tab` um (Gravis auf US-Layouts), und platziere ein Fenster dort mit `Super + Shift + the key above Tab`.

Beim ersten Öffnen startet sie deinen Standard-[Agent](32-ai.md) oder bittet dich, einen zu wählen, wenn du noch keinen gewählt hast. Solange die Konsole ein einzelnes Fenster enthält, klappt sie als zentriertes Panel herunter, statt sich über den Bildschirm zu spannen. Leg eine zweite App darauf, und sie geht zur vollen Breite zurück, damit die beiden Platz haben, nebeneinander zu sitzen.

Um ein Fenster vom Scratchpad oder von der Konsole wegzubewegen, schick es direkt zu einem anderen Workspace mit so etwas wie `Super + Shift + 1`.

### Man muss sich erst daran gewöhnen!

Es dauert eine Weile, sich daran zu gewöhnen, deinen Desktop so zu navigieren, aber sobald du es tust, wird es schwer sein, zu einem traditionellen, mausgesteuerten Desktop-Erlebnis zurückzugehen!
