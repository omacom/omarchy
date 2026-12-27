# Fenster & Arbeitsbereiche

Omarchy ist ein Tiling-Desktop: Fenster ordnen sich selbst an, um den Bildschirm zu füllen, statt sich zu überlappen, und du wechselst zwischen ihnen und zwischen Arbeitsbereichen (virtuellen Desktops) über die Tastatur. Alles in Omarchy passiert über die Tastatur. _ALLES!_

Wenn das System zum ersten Mal startet, bekommst du einen leeren Arbeitsbereich mit der oberen Leiste und dem Dock, und du kannst auf eine App im Dock oder auf das Omarchy-Logo in der oberen Leiste klicken. Aber der schnelle Weg ist, `Super + Space` zu drücken, um das Omarchy-Menü einzublenden, und von hier aus kannst du so gut wie alles tun.

![Ein leerer Arbeitsbereich mit der oberen Leiste oben und dem Dock mit angehefteten Apps unten](images/navigation-dock.webp)

Aber das Omarchy-Menü ist die meiste Zeit nicht einmal als der Hauptweg gedacht, um das System zu bedienen. Du kannst noch schneller sein! Alle wichtigsten Apps sind direkt an einzelne Hotkeys gebunden. Du startest das Terminal mit `Super + Return` und einen Browser mit `Super + Shift + Return`. Versuch, eins nach dem anderen zu tun, und du wirst die Magie des Tilings von Hyprland in Aktion sehen:

![Ein Browser und ein Terminal, die nebeneinander angeordnet sind](images/navigation-browser-terminal.webp)

Dann kannst du `Super + J` drücken, um sie übereinander statt nebeneinander zu stapeln:

![Der Browser ist über dem Terminal gestapelt](images/navigation-stacked.webp)

Drücke erneut `Super + J`, um sie in ihre Positionen nebeneinander zurückzubringen. Versuch dann `Super + Shift + Arrow Right`, während du im Browser bist, um die Fenster zu tauschen.

Versuch nun `Super + Shift + T`, um den Activity Monitor zu starten. Der wird als schwebendes Fenster erscheinen, mit einer Titelleiste, an der du ihn ziehen kannst, und Schaltflächen, um ihn zu minimieren, zu maximieren, anzuordnen und zu schließen. Jedes schwebende Fenster bekommt eine, egal wo es ist. Du kannst es mit seiner Tile-Schaltfläche oder mit `Super + T` anordnen (und drückst das erneut, um es wieder schwebend zu machen, da ein angeordnetes Fenster keine Titelleiste hat). Drücke nun `Super + Shift + F`, um den Dateimanager zu öffnen. Du wirst ein hübsches Vierer-Setup haben:

![Vier angeordnete Fenster: Browser, Terminal, Activity Monitor und Dateimanager](images/navigation-fourway-tiling.webp)

### Sich bewegen

Das sind die Hotkeys, die du den ganzen Tag benutzen wirst. Die vollständige Liste steht in [hotkeys](10-hotkeys.md), und `Super + K` zeigt sie auf dem Bildschirm an.

| Hotkey | Funktion |
| --- | --- |
| `Super + Arrow` | Den Fokus auf das Fenster in dieser Richtung verschieben. Der Cursor bewegt sich in seine Mitte, und am Rand eines Bildschirms wechselt der Fokus weiter zum Monitor auf dieser Seite |
| `Super + Shift + Arrow` | Das Fenster mit dem in dieser Richtung tauschen |
| `Super + 2` | Zum zweiten Arbeitsbereich gehen |
| `Super + Shift + 2` | Das fokussierte Fenster zum zweiten Arbeitsbereich verschieben (`Super + Shift + 1` verschiebt es zurück) |
| `Super + Shift + Alt + 2` | Das fokussierte Fenster zum zweiten Arbeitsbereich verschieben, ohne zu ihm zu wechseln |
| `Super + W` oder `Super + Q` | Das Fenster schließen |
| `Ctrl + Alt + Delete` | Alle Fenster schließen |
| `Super + F` | Vollbild |
| `Super + Alt + F` | Volle Breite, wobei die obere Leiste erhalten bleibt |
| `Super + Ctrl + F` | Vollbild innerhalb des Fensters (gut für YouTube!) |

Wenn du `Super` gedrückt hältst und mit der Maus auf ein Fenster klickst, kannst du neu anordnen, wo es sitzt. Wenn du `Super` gedrückt hältst und die rechte Maustaste benutzt, kannst du die Größe des Fensters frei ändern.

### Mehr als ein Monitor

Bei mehr als einem Monitor hat jeder Monitor seine eigenen Arbeitsbereiche 1 bis 10, und die obere Leiste jedes Monitors zeigt seine eigenen Arbeitsbereiche und den, den er gerade zeigt.

- `Super + 2` geht zum zweiten Arbeitsbereich des Monitors, auf dem du bist.
- `Super + Tab` wechselt durch die Arbeitsbereiche auf dem Monitor, auf dem du bist.
- `Super + Shift + Ctrl + Arrows` verschiebt das Fenster, auf dem du bist, zum Monitor in dieser Richtung, auf den Arbeitsbereich, den er zeigt.
- `Super + Shift + Alt + Arrows` verschiebt den Arbeitsbereich, auf dem du bist, zum Monitor in dieser Richtung, wo er dieselbe Nummer bekommt, wenn sie frei ist.

Ein Monitor behält seine Arbeitsbereiche, wenn du ihn abziehst: Sie schließen sich denen eines anderen Bildschirms an, nummeriert nach denen, die er bereits hat, und kehren unter ihren alten Nummern zurück, wenn der Monitor wieder da ist.

### Dwindle- vs. Scrolling-Layout

Das Standardlayout von Omarchy heißt dwindle. Es hält alle Fenster, die du auf einem einzelnen Arbeitsbereich öffnest, jederzeit sichtbar, auch wenn es sie dafür verkleinern muss.

![Das Dwindle-Layout mit drei Fenstern, die sich einen Arbeitsbereich teilen](images/navigation-dwindle-layout.webp)

Aber du kannst dich auch dafür entscheiden, einen Arbeitsbereich in das Scrolling-Layout zu verwandeln, bei dem Fenster nebeneinander aufgereiht sind, bis über den sichtbaren Rand des Displays hinaus. Oder du kannst ihn schwebend machen, wobei Fenster sich frei überlappen und du sie selbst platzierst.

![Das Scrolling-Layout mit zwei Fenstern in voller Höhe und einem Hinweis, dass das Layout des Arbeitsbereichs auf Scrolling eingestellt ist](images/navigation-scrolling-layout.webp)

`Super + L` zu drücken macht einen einzelnen Arbeitsbereich schwebend, es erneut zu drücken macht ihn zum Scrolling-Layout, und ein drittes Drücken bringt ihn zu dwindle zurück. `Super + Alt + L` geht in der anderen Richtung durch sie hindurch.

Die obere Leiste markiert den Arbeitsbereich, auf dem du bist, mit seinem Layout: ein Quadrat für dwindle, ein Dreieck für schwebend und ein Kreis für Scrolling. Auf diese Markierung zu klicken wechselt das Layout ebenfalls, und das tut auch die Display-Taste bei Laptops, die eine haben.

Die Wahl gilt pro Arbeitsbereich, und sie bleibt. So kannst du Arbeitsbereich 1 auf dwindle zum Browsen und Arbeitsbereich 2 auf Scrolling für Code behalten, und sie werden nach einem Neustart genau so wiederkommen.

Ein Fenster, das ohnehin schwebt (eines, das du mit `Super + T` herausgelöst hast, oder eine App, die immer schwebend öffnet), bleibt schwebend, wenn der Arbeitsbereich zum Tiling zurückgeht.

### Das Standardlayout

Neue Arbeitsbereiche und alle, denen du nicht mit `Super + L` ein eigenes Layout gegeben hast, benutzen das Standardlayout. Wähle es unter _Appearance > Workspace Layout_: Tiling, Floating oder Scrolling. `omarchy hyprland workspace layout default scrolling` stellt es von einem Terminal aus ein.

Das Ändern des Standards setzt jeden Arbeitsbereich ohne Fenster auf ihn zurück, während einer mit Fenstern darauf das Layout behält, das er hat. Ein in das Dock minimiertes Fenster zählt weiterhin als Fenster auf dem Arbeitsbereich, den es verlassen hat.

### Floating-Arbeitsbereiche

Ein Floating-Arbeitsbereich funktioniert wie ein traditioneller Desktop: Fenster überlappen sich, und du verschiebst und skalierst sie selbst. Jedes Fenster bekommt eine Titelleiste in den Farben deines Themes, mit Schaltflächen zum Minimieren, Maximieren, Anordnen und Schließen.

![Ein Floating-Arbeitsbereich mit überlappenden Fenstern, jedes mit einer Titelleiste und Schaltflächen zum Minimieren, Maximieren, Anordnen und Schließen](images/navigation-floating-workspace.webp)

- Klicke auf ein Fenster, um es nach vorne zu bringen.
- Ändere seine Größe von jeder Kante oder Ecke aus.
- Doppelklicke auf eine Titelleiste, um das Fenster zu maximieren, während die obere Leiste sichtbar bleibt, und erneut, um seine alte Größe zurückzubekommen.
- `Super + M` minimiert das fokussierte Fenster ebenfalls. Ein minimiertes Fenster wartet im Dock; klicke auf seine App, um es zurückzubringen.

Chrome und andere Chromium-basierte Browser bekommen dieselbe Titelleiste, weil Omarchy sie so einstellt, dass sie die Titelleiste des Systems benutzen. Ein Browser, den du auf seinen eigenen Rahmen zurückgeschaltet hast, überspringt die Titelleiste und benutzt stattdessen seine eigene Kopfzeile; `Super + Alt + F` maximiert ihn, und `Super + M` minimiert ihn.

### Das Dock

Jeder Arbeitsbereich hat ein Dock, mit deinen angehefteten Apps, allem, was läuft, und einer Apps-Schaltfläche, die ein Raster mit jeder App öffnet. `Super + Alt + Space` und _Apps_ im Omarchy-Menü öffnen dieses Raster ebenfalls. Das Dock bleibt draußen, solange ein Arbeitsbereich leer ist, und sobald der Arbeitsbereich ein Fenster hat, versteckt es sich, bis der Zeiger seine Kante erreicht. Ein Vollbildfenster versteckt es vollständig.

![Das Dock, das über zwei angeordneten Fenstern gezeigt wird, dem Dateimanager und Neovim](images/navigation-dock-windows.webp)

![Das Apps-Raster mit einem Suchfeld und einem Symbol für jede installierte App](images/navigation-apps-grid.webp)

| Tu dies | Um zu |
| --- | --- |
| Auf eine App klicken | Sie öffnen oder ihr Fenster nach vorne bringen. Erneut klicken, um durch ihre Fenster zu wechseln |
| Mit der mittleren Maustaste auf eine App klicken | Ein neues Fenster öffnen |
| Mit der rechten Maustaste auf eine App klicken | Sie im Dock behalten, sie herausnehmen oder sie beenden |
| Ein Symbol entlang des Docks ziehen | Es verschieben. Eine laufende App zwischen die anderen zu ziehen behält sie dort |
| Die Apps-Schaltfläche zu einer anderen Kante des Bildschirms ziehen | Das Dock dorthin verschieben |
| Mit der rechten Maustaste auf die Apps-Schaltfläche klicken | _Position_, _Layout_, _Visibility_ und _Background_ einstellen |
| Mit der rechten Maustaste auf eine App im Raster klicken oder `Delete` drücken | Sie deinstallieren |

Ein paar Apps reagieren anders auf einen Klick. Files bringt nur ein Fenster vom Arbeitsbereich zurück, auf dem du bist, und öffnet sonst ein neues. Terminal und Agent starten immer ein weiteres Fenster, wobei ein minimiertes Fenster jedoch zuerst zurückkommt. Apps, die du im Dock behältst, sind ausgegraut, solange sie nicht laufen.

Das Menü der Apps-Schaltfläche, _Appearance_ im Omarchy-Menü und Befehle in einem Terminal ändern alle dieselben Einstellungen:

| Einstellung | Was sie tut | Im Omarchy-Menü | Von einem Terminal aus |
| --- | --- | --- | --- |
| _Position_ | Wählt die Kante des Bildschirms, an der das Dock sitzt | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Stellt [das Standardlayout](#the-default-layout) ein | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Behält das Dock immer an, lässt die erste App es verstecken oder behält es immer versteckt | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Behält die Symbole immer _Glassy_ oder _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Wenn du keinen Hintergrund festlegst, stehen die Symbole nackt auf einem leeren Arbeitsbereich und auf einem gläsernen Regal, das alles verwischt, was dahinter ist, sobald der Arbeitsbereich ein Fenster hat.

Um das Dock auszuschalten, benutze _Appearance > Dock > Visibility > Disable_ oder `omarchy dock visibility off`.

### Desktop-Symbole

Der Desktop ist so, wie er kommt, nackt. _Appearance > Desktop Icons_ legt Symbole an seiner linken oder rechten Seite ab, für deinen Computer, Home-Ordner, Dokumente, Datenträger, Netzwerk, Browser, Terminal, Einstellungen und Papierkorb. Doppelklicke auf eines, um es zu öffnen.

Um nur einige von ihnen zu haben, nenne die, die du willst, in Reihenfolge:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Fenster gruppieren

Eine Gruppe sind mehrere Fenster, die sich eine Kachel teilen, wie Tabs. Du gruppierst Fenster mit `Super + G`. Sobald du in einer Gruppe bist, wird jedes Fenster, das du startest, während die Gruppe aktiv ist, zu der Gruppe gehören. Du kannst dich mit `Super + Ctrl + Arrow Left/Right` zwischen diesen gruppierten Fenstern bewegen oder mit `Super + Alt + 1/2/3/4`, um direkt und in Reihenfolge zu gruppierten Fenstern zu gehen.

Du kannst ein Fenster mit `Super + Alt + G` aus der Gruppierung herausbewegen oder die gesamte Gruppe zerlegen, indem du erneut `Super + G` drückst. Schließlich kannst du Fenster außerhalb der Gruppe mit `Super + Alt + Arrows` in sie hineinbewegen.

### Fenster herauslösen

Du kannst ein Fenster mit `Super + O` aus seiner Zuordnung zum Arbeitsbereich herauslösen. Das heftet es als schwebendes Fenster an, das dir folgt, auf welchen Arbeitsbereich du auch gehst. Großartig für Videoplayer und dergleichen.

![Der Activity Monitor, herausgelöst und über zwei angeordneten Fenstern schwebend](images/navigation-popped-window.webp)

### Scratchpad-Arbeitsbereich

Es gibt einen speziellen Scratchpad-Arbeitsbereich in voller Größe, der sich über den Arbeitsbereich legt, auf dem du gerade bist. Du greifst mit `Super + S` auf das zu, was auf ihm ist, und du platzierst Fenster dort mit `Super + Alt + S`.

Er eignet sich gut für Steuerelemente oder ein Terminal, mit dem du schnell interagieren willst, ohne den aktuellen Arbeitsbereich zu verlassen.

### Quake-Konsole

Schließlich gibt es eine Quake-Konsole in halber Höhe, die über dem Arbeitsbereich herunterklappt, auf dem du gerade bist. Schalte sie mit `Super + the key above Tab` um (Grave auf US-Layouts), und platziere ein Fenster dort mit `Super + Shift + the key above Tab`.

Beim ersten Mal, wenn sie sich öffnet, startet sie ein Terminal. Wenn du dort lieber deinen Standard-[agent](32-ai.md) hättest, wähle ihn unter _Setup > Keyboard > Qconsole_. Maschinen, die installiert wurden, bevor es diese Einstellung gab, bleiben beim Agent, bis du sie änderst.

Solange die Konsole ein einzelnes Fenster enthält, klappt sie als zentriertes Panel herunter, statt den Bildschirm zu überspannen. Platziere eine zweite App auf ihr und sie geht zur vollen Breite zurück, damit die beiden Platz haben, nebeneinander zu sitzen.

Um ein Fenster entweder vom Scratchpad oder von der Konsole wegzubewegen, sende es direkt zu einem anderen Arbeitsbereich, etwa mit `Super + Shift + 1`.

### Man muss sich erst daran gewöhnen!

Es dauert eine Weile, sich daran zu gewöhnen, so auf deinem Desktop zu navigieren, aber sobald du es tust, wird es schwer sein, zu einem traditionellen, mausgetriebenen Desktop-Erlebnis zurückzukehren!
