# Fenster & Arbeitsbereiche

Omarchy ist ein Tiling-Desktop: Fenster ordnen sich so an, dass sie den Bildschirm füllen, statt sich zu überlappen, und du wechselst zwischen ihnen und zwischen Arbeitsbereichen (virtuellen Desktops) per Tastatur. Alles in Omarchy läuft über die Tastatur. _ALLES!_

Beim ersten Start des Systems bekommst du einen leeren Arbeitsbereich mit der oberen Leiste und dem Dock, und du kannst eine App im Dock oder das Omarchy-Logo in der oberen Leiste anklicken. Der schnelle Weg geht aber über `Super + Space`, um das Omarchy-Menü einzublenden, und von dort aus kannst du so gut wie alles machen.

![Ein leerer Arbeitsbereich mit der oberen Leiste oben und dem Dock mit angehefteten Apps unten](images/navigation-dock.webp)

Aber das Omarchy-Menü ist nicht einmal als die hauptsächliche Art gedacht, das System die meiste Zeit zu bedienen. Es geht noch schneller! Alle wichtigsten Apps sind direkt an einzelne Tastenkürzel gebunden. Du startest das Terminal mit `Super + Return` und einen Browser mit `Super + Shift + Return`. Probier beides nacheinander aus, und du siehst die Magie von Hyprlands Tiling in Aktion:

![Ein Browser und ein Terminal nebeneinander gekachelt](images/navigation-browser-terminal.webp)

Dann kannst du `Super + J` drücken, um sie übereinander statt nebeneinander zu stapeln:

![Der Browser über dem Terminal gestapelt](images/navigation-stacked.webp)

Drück `Super + J` erneut, um sie wieder in ihre Positionen nebeneinander zurückzubringen. Probier dann im Browser `Super + Shift + Arrow Right` aus, um die Fenster zu tauschen.

Probier jetzt `Super + Shift + T` aus, um den Aktivitätsmonitor zu starten. Er erscheint als schwebendes Fenster, mit einer Titelleiste, an der du ihn ziehen kannst, und Schaltflächen zum Minimieren, Maximieren, Kacheln und Schließen. Jedes schwebende Fenster bekommt eine, wo es auch ist. Du kannst es über seine Kachel-Schaltfläche oder mit `Super + T` kacheln (und drück das erneut, um es wieder schwebend zu machen, denn ein gekacheltes Fenster hat keine Titelleiste). Drück jetzt `Super + Shift + F`, um den Dateimanager zu öffnen. Du bekommst ein sauberes Vierer-Setup:

![Vier gekachelte Fenster: Browser, Terminal, Aktivitätsmonitor und Dateimanager](images/navigation-fourway-tiling.webp)

### Sich fortbewegen

Das sind die Tastenkürzel, die du den ganzen Tag benutzen wirst. Die vollständige Liste steht in [Tastenkürzel](10-hotkeys.md), und `Super + K` zeigt sie auf dem Bildschirm an.

| Tastenkürzel | Funktion |
| --- | --- |
| `Super + Arrow` | Verschiebt den Fokus zum Fenster in dieser Richtung. Der Cursor bewegt sich in dessen Mitte, und am Rand eines Bildschirms wechselt der Fokus weiter zum Monitor auf dieser Seite |
| `Super + Shift + Arrow` | Tauscht das Fenster mit dem in dieser Richtung |
| `Super + 2` | Geht zum zweiten Arbeitsbereich |
| `Super + Shift + 2` | Verschiebt das fokussierte Fenster zum zweiten Arbeitsbereich (`Super + Shift + 1` verschiebt es zurück) |
| `Super + Shift + Alt + 2` | Verschiebt das fokussierte Fenster zum zweiten Arbeitsbereich, ohne zu ihm zu wechseln |
| `Super + W` oder `Super + Q` | Schließt das Fenster |
| `Ctrl + Alt + Delete` | Schließt alle Fenster |
| `Super + F` | Vollbild |
| `Super + Alt + F` | Volle Breite, wobei die obere Leiste bleibt |
| `Super + Ctrl + F` | Vollbild innerhalb des Fensters (gut für YouTube!) |

Wenn du `Super` gedrückt hältst und mit der Maus auf ein Fenster klickst, kannst du seine Position neu anordnen. Wenn du `Super` gedrückt hältst und die rechte Maustaste benutzt, kannst du die Größe des Fensters frei ändern.

### Mehr als ein Monitor

Bei mehr als einem Monitor hat jeder Monitor seine eigenen Arbeitsbereiche 1 bis 10, und die obere Leiste jedes Monitors zeigt seine eigenen Arbeitsbereiche und den, den er gerade anzeigt.

- `Super + 2` geht zum zweiten Arbeitsbereich des Monitors, auf dem du bist.
- `Super + Tab` wechselt durch die Arbeitsbereiche auf dem Monitor, auf dem du bist.
- `Super + Shift + Ctrl + Arrows` verschiebt das Fenster, auf dem du bist, zum Monitor in dieser Richtung, auf den Arbeitsbereich, den er gerade anzeigt.
- `Super + Shift + Alt + Arrows` verschiebt den Arbeitsbereich, auf dem du bist, zum Monitor in dieser Richtung, wo er dieselbe Nummer bekommt, falls sie frei ist.

Ein Monitor behält seine Arbeitsbereiche, wenn du ihn absteckst: Sie schließen sich denen eines anderen Bildschirms an, nummeriert nach denen, die er bereits hat, und kehren unter ihre alten Nummern zurück, wenn der Monitor wieder da ist.

### Dwindle- vs. Scrolling-Layout

Omarchys Standardlayout heißt dwindle. Es hält alle Fenster, die du auf einem einzelnen Arbeitsbereich öffnest, jederzeit sichtbar, auch wenn es sie dafür verkleinern muss.

![Das dwindle-Layout mit drei Fenstern, die sich einen Arbeitsbereich teilen](images/navigation-dwindle-layout.webp)

Du kannst einen Arbeitsbereich aber auch in das Scrolling-Layout verwandeln, in dem Fenster nebeneinander aufgereiht sind, über den sichtbaren Rand des Bildschirms hinaus. Oder du kannst ihn schwebend machen, wo Fenster sich frei überlappen und du sie selbst platzierst.

![Das Scrolling-Layout mit zwei Fenstern in voller Höhe und einem Hinweis, dass das Arbeitsbereichslayout auf Scrolling eingestellt ist](images/navigation-scrolling-layout.webp)

`Super + L` zu drücken macht einen einzelnen Arbeitsbereich schwebend, es erneut zu drücken macht ihn zum Scrolling-Layout, und ein drittes Drücken bringt ihn zu dwindle zurück. `Super + Alt + L` geht in die andere Richtung durch sie hindurch.

Die obere Leiste markiert den Arbeitsbereich, auf dem du bist, mit seinem Layout: ein Quadrat für dwindle, ein Dreieck für schwebend und ein Kreis für Scrolling. Ein Klick auf diese Markierung wechselt das Layout ebenfalls durch, genauso wie die Display-Taste an Laptops, die eine haben.

Die Wahl gilt pro Arbeitsbereich, und sie bleibt bestehen. Du kannst also Arbeitsbereich 1 fürs Surfen auf dwindle und Arbeitsbereich 2 für Code auf Scrolling lassen, und sie kommen nach einem Neustart so zurück.

Ein Fenster, das ohnehin schwebt (eines, das du mit `Super + T` herausgelöst hast, oder eine App, die immer schwebend öffnet), bleibt schwebend, wenn der Arbeitsbereich wieder zum Tiling zurückgeht.

### Das Standardlayout

Neue Arbeitsbereiche und alle, denen du mit `Super + L` kein eigenes Layout gegeben hast, benutzen das Standardlayout. Wähl es unter _Darstellung > Arbeitsbereichslayout_: Tiling, Floating oder Scrolling. `omarchy hyprland workspace layout default scrolling` stellt es über ein Terminal ein.

Das Ändern des Standards setzt jeden Arbeitsbereich ohne Fenster auf es zurück, während einer mit Fenstern darauf das Layout behält, das er hat. Ein zum Dock minimiertes Fenster zählt weiterhin als Fenster auf dem Arbeitsbereich, den es verlassen hat.

### Schwebende Arbeitsbereiche

Ein schwebender Arbeitsbereich funktioniert wie ein traditioneller Desktop: Fenster überlappen sich, und du verschiebst und skalierst sie selbst. Jedes Fenster bekommt eine Titelleiste in den Farben deines Themes, mit Schaltflächen zum Minimieren, Maximieren, Kacheln und Schließen.

![Ein schwebender Arbeitsbereich mit sich überlappenden Fenstern, jedes mit einer Titelleiste und Schaltflächen zum Minimieren, Maximieren, Kacheln und Schließen](images/navigation-floating-workspace.webp)

- Klick ein Fenster an, um es nach vorne zu bringen.
- Ändere seine Größe von jeder Kante oder Ecke aus.
- Doppelklick auf eine Titelleiste, um das Fenster zu maximieren und dabei die obere Leiste sichtbar zu lassen, und erneut, um seine alte Größe zurückzubekommen.
- `Super + M` minimiert das fokussierte Fenster ebenfalls. Ein minimiertes Fenster wartet im Dock; klick seine App an, um es zurückzubringen.

Chrome und andere Chromium-basierte Browser bekommen dieselbe Titelleiste, weil Omarchy sie so einstellt, dass sie die Titelleiste des Systems benutzen. Ein Browser, den du auf seinen eigenen Rahmen zurückgestellt hast, überspringt die Titelleiste und benutzt stattdessen seine eigene Kopfzeile; `Super + Alt + F` maximiert ihn, und `Super + M` minimiert ihn.

### Das Dock

Jeder Arbeitsbereich hat ein Dock, mit deinen angehefteten Apps, allem, was gerade läuft, und einer Apps-Schaltfläche, die ein Raster mit jeder App öffnet. `Super + Alt + Space` und _Apps_ im Omarchy-Menü öffnen dieses Raster ebenfalls. Das Dock bleibt draußen, solange ein Arbeitsbereich leer ist, und sobald der Arbeitsbereich ein Fenster hat, versteckt es sich, bis der Zeiger seine Kante erreicht. Ein Vollbildfenster versteckt es ganz.

![Das Dock über zwei gekachelten Fenstern gezeigt, dem Dateimanager und Neovim](images/navigation-dock-windows.webp)

![Das Apps-Raster mit einem Suchfeld und einem Symbol für jede installierte App](images/navigation-apps-grid.webp)

| Mach das | Um zu |
| --- | --- |
| Klick eine App an | Sie öffnen oder ihr Fenster nach vorne bringen. Erneut klicken, um durch ihre Fenster zu wechseln |
| Mittelklick auf eine App | Ein neues Fenster öffnen |
| Rechtsklick auf eine App | Sie im Dock behalten, sie herausnehmen oder sie beenden |
| Zieh ein Symbol entlang des Docks | Es verschieben. Eine laufende App zwischen die anderen zu ziehen behält sie dort |
| Zieh die Apps-Schaltfläche zu einer anderen Kante des Bildschirms | Das Dock dorthin verschieben |
| Rechtsklick auf die Apps-Schaltfläche | _Position_, _Layout_, _Visibility_ und _Background_ einstellen |
| Rechtsklick auf eine App im Raster oder `Delete` drücken | Sie deinstallieren |

Ein paar Apps reagieren anders auf einen Klick. Files bringt nur ein Fenster vom Arbeitsbereich zurück, auf dem du bist, und öffnet sonst ein neues. Terminal und Agent starten immer ein weiteres Fenster, wobei ein minimiertes Fenster allerdings zuerst zurückkommt. Apps, die du im Dock behältst, sind ausgegraut, solange sie nicht laufen.

Das Menü der Apps-Schaltfläche, _Darstellung_ im Omarchy-Menü und Befehle in einem Terminal ändern alle dieselben Einstellungen:

| Einstellung | Was sie tut | Im Omarchy-Menü | Von einem Terminal aus |
| --- | --- | --- | --- |
| _Position_ | Wählt die Kante des Bildschirms, an der das Dock sitzt | _Darstellung > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Stellt [das Standardlayout](#the-default-layout) ein | _Darstellung > Arbeitsbereichslayout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Lässt das Dock immer an, lässt die erste App es verstecken oder lässt es immer versteckt | _Darstellung > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Lässt die Symbole immer _Glassy_ oder _Clear_ | _Darstellung > Dock > Background_ | `omarchy dock background glassy` |

Wenn du keinen Hintergrund einstellst, stehen die Symbole nackt auf einem leeren Arbeitsbereich und auf einem glasigen Regal, das alles dahinter verwischt, sobald der Arbeitsbereich ein Fenster hat.

Um das Dock auszuschalten, benutz _Darstellung > Dock > Visibility > Disable_ oder `omarchy dock visibility off`. Es kommt dann nur noch heraus, solange ein Fenster minimiert ist, damit du dieses Fenster zurückholen kannst, es sei denn, die Leiste hat eine [Fensterliste oder Menüleiste](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Desktop-Symbole

Der Desktop ist von Haus aus leer. _Darstellung > Desktop-Symbole_ legt Symbole auf der linken oder rechten Seite davon ab, für deinen Computer, Home-Ordner, Dokumente, Laufwerk, Netzwerk, Browser, Terminal, Einstellungen und Papierkorb. Doppelklick auf eines, um es zu öffnen.

Um nur einige davon zu haben, nenn die, die du willst, in Reihenfolge:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Fenster gruppieren

Eine Gruppe sind mehrere Fenster, die sich eine Kachel teilen, wie Tabs. Du gruppierst Fenster mit `Super + G`. Sobald du in einer Gruppe bist, gehört jedes Fenster, das du startest, solange das aktiv ist, zu der Gruppe. Du kannst zwischen diesen gruppierten Fenstern mit `Super + Ctrl + Arrow Left/Right` wechseln oder mit `Super + Alt + 1/2/3/4`, um direkt zu gruppierten Fenstern in Reihenfolge zu gehen.

Du kannst ein Fenster mit `Super + Alt + G` aus der Gruppierung herausverschieben oder die gesamte Gruppe auflösen, indem du `Super + G` erneut drückst. Schließlich kannst du Fenster außerhalb der Gruppe mit `Super + Alt + Arrows` in sie hineinverschieben.

### Fenster herauslösen

Du kannst ein Fenster mit `Super + O` aus seiner Arbeitsbereichszuweisung herauslösen. Dadurch wird es als schwebendes Fenster angeheftet, das dir folgt, auf welchen Arbeitsbereich du auch gehst. Großartig für Videoplayer und Ähnliches.

![Der Aktivitätsmonitor herausgelöst und über zwei gekachelten Fenstern schwebend](images/navigation-popped-window.webp)

### Scratchpad-Arbeitsbereich

Es gibt einen speziellen Scratchpad-Arbeitsbereich in voller Größe, der sich über den Arbeitsbereich legt, auf dem du gerade bist. Du greifst mit `Super + S` auf das zu, was auf ihm ist, und du platzierst Fenster dort mit `Super + Alt + S`.

Er eignet sich gut für Steuerelemente oder ein Terminal, mit dem du schnell interagieren willst, ohne den aktuellen Arbeitsbereich zu verlassen.

### Quake-Konsole

Schließlich gibt es eine Quake-Konsole in halber Höhe, die über den Arbeitsbereich herunterklappt, auf dem du gerade bist. Schalte sie mit `Super + the key above Tab` um (Grave auf US-Layouts), und platzier ein Fenster dort mit `Super + Shift + the key above Tab`.

Beim ersten Öffnen startet sie ein Terminal. Wenn du dort lieber deinen Standard-[Agent](32-ai.md) hättest, wähl ihn unter _Einrichtung > Tastatur > Qconsole_. Maschinen, die installiert wurden, bevor es diese Einstellung gab, bleiben beim Agent, bis du sie änderst.

Solange die Konsole ein einzelnes Fenster enthält, klappt sie als zentriertes Panel herunter, statt sich über den Bildschirm zu spannen. Leg eine zweite App darauf, und sie geht wieder auf die volle Breite, damit die beiden Platz haben, nebeneinander zu sitzen.

Um ein Fenster entweder vom Scratchpad oder von der Konsole herunterzuverschieben, schick es direkt zu einem anderen Arbeitsbereich, etwa mit `Super + Shift + 1`.

### Es braucht etwas Eingewöhnung!

Es dauert eine Weile, sich daran zu gewöhnen, so auf deinem Desktop zu navigieren, aber sobald du es tust, wird es schwer, zu einem traditionellen mausgesteuerten Desktop-Erlebnis zurückzukehren!
