# Fenster & Arbeitsbereiche

Omarchy ist ein kachelnder Desktop: Fenster ordnen sich selbst so an, dass sie den Bildschirm füllen, statt sich zu überlappen, und du wechselst zwischen ihnen und zwischen Arbeitsbereichen (virtuellen Desktops) über die Tastatur. Alles in Omarchy läuft über die Tastatur. _ALLES!_

Der schnellste Weg, das zu lernen, ist, es dir von Omi zeigen zu lassen: Wähle _Lernen > Tour mit Omi_ im Omarchy-Menü oder klicke auf die Benachrichtigung, die du bei einer neuen Installation bekommst. Sie öffnet ein paar Apps, bewegt sie herum und lässt dich dann die Tastenkürzel selbst ausprobieren. Das dauert ein paar Minuten, schaltet deinen Ton ein, falls er stummgeschaltet ist, und endet mit `Super + D`.

Wenn das System zum ersten Mal startet, bekommst du einen leeren Arbeitsbereich mit der oberen Leiste und dem Dock, und du kannst eine App im Dock oder das Omarchy-Logo in der oberen Leiste anklicken. Der schnelle Weg ist aber, `Super + Space` zu drücken, um das Omarchy-Menü einzublenden, und von hier aus kannst du so gut wie alles machen.

![Ein leerer Arbeitsbereich mit der oberen Leiste oben und dem Dock mit angehefteten Apps unten](images/navigation-dock.webp)

Aber das Omarchy-Menü ist nicht einmal als der Hauptweg gedacht, das System die meiste Zeit zu bedienen. Du kannst noch schneller sein! Alle wichtigsten Apps sind direkt an einzelne Tastenkürzel gebunden. Du startest das Terminal mit `Super + Return` und einen Browser mit `Super + Shift + Return`. Probiere eins nach dem anderen, und du wirst die Magie der Kachelung von Hyprland in Aktion sehen:

![Ein Browser und ein Terminal nebeneinander gekachelt](images/navigation-browser-terminal.webp)

Du kannst dann `Super + J` drücken, um sie übereinander statt nebeneinander zu stapeln:

![Der Browser über dem Terminal gestapelt](images/navigation-stacked.webp)

Drücke erneut `Super + J`, um sie wieder nebeneinander zu positionieren. Probiere dann `Super + Shift + Arrow Right`, während du im Browser bist, um die Fenster zu tauschen.

Probiere jetzt `Super + Shift + T`, um den Activity Monitor zu starten. Der erscheint als schwebendes Fenster mit einer Titelleiste, an der du es ziehen kannst, und Schaltflächen zum Minimieren, Maximieren, Kacheln und Schließen. Jedes schwebende Fenster bekommt eine, egal wo es ist. Du kannst es über seine Kachel-Schaltfläche oder `Super + T` kacheln (und das erneut drücken, um es wieder schwebend zu machen, da ein gekacheltes Fenster keine Titelleiste hat). Drücke jetzt `Super + Shift + F`, um den Dateimanager zu öffnen. Du wirst ein übersichtliches Vierer-Setup haben:

![Vier gekachelte Fenster: Browser, Terminal, Activity Monitor und Dateimanager](images/navigation-fourway-tiling.webp)

### Herumbewegen

Das sind die Tastenkürzel, die du den ganzen Tag benutzen wirst. Die vollständige Liste steht in [Tastenkürzel](10-hotkeys.md), und `Super + K` zeigt sie auf dem Bildschirm an.

| Tastenkürzel | Funktion |
| --- | --- |
| `Super + Arrow` | Fokus auf das Fenster in dieser Richtung bewegen. Der Cursor bewegt sich in seine Mitte, und am Rand eines Bildschirms wechselt der Fokus weiter zum Monitor auf dieser Seite |
| `Super + Shift + Arrow` | Das Fenster mit dem in dieser Richtung tauschen |
| `Super + 2` | Zum zweiten Arbeitsbereich gehen |
| `Super + Shift + 2` | Das fokussierte Fenster zum zweiten Arbeitsbereich bewegen (`Super + Shift + 1` bewegt es zurück) |
| `Super + Shift + Alt + 2` | Das fokussierte Fenster zum zweiten Arbeitsbereich bewegen, ohne zu ihm zu wechseln |
| `Super + W` or `Super + Q` | Das Fenster schließen |
| `Ctrl + Alt + Delete` | Alle Fenster schließen |
| `Super + F` | Vollbild |
| `Super + Alt + F` | Volle Breite, wobei die obere Leiste bleibt |
| `Super + Ctrl + F` | Vollbild innerhalb des Fensters (gut für YouTube!) |

Wenn du `Super` gedrückt hältst und mit der Maus auf ein Fenster klickst, kannst du neu anordnen, wo es sitzt. Wenn du `Super` gedrückt hältst und die rechte Maustaste verwendest, kannst du die Größe des Fensters frei ändern.

### Mehr als ein Monitor

Mit mehr als einem Monitor hat jeder Monitor seine eigenen Arbeitsbereiche 1 bis 10, und die obere Leiste jedes Monitors zeigt seine eigenen Arbeitsbereiche und den, den er gerade zeigt.

- `Super + 2` geht zum zweiten Arbeitsbereich des Monitors, auf dem du bist.
- `Super + Tab` wechselt durch die Arbeitsbereiche auf dem Monitor, auf dem du bist.
- `Super + Shift + Ctrl + Arrows` bewegt das Fenster, auf dem du bist, zum Monitor in dieser Richtung, auf den Arbeitsbereich, den er gerade zeigt.
- `Super + Shift + Alt + Arrows` bewegt den Arbeitsbereich, auf dem du bist, hinüber zum Monitor in dieser Richtung, wo er dieselbe Nummer annimmt, falls sie frei ist.

Ein Monitor behält seine Arbeitsbereiche, wenn du ihn absteckst: Sie schließen sich denen eines anderen Bildschirms an, nummeriert nach denen, die er bereits hat, und kehren zu ihren alten Nummern zurück, wenn der Monitor wieder da ist.

### Dwindle vs. Scrolling-Layout

Das Standardlayout von Omarchy heißt dwindle. Es hält alle Fenster, die du auf einem einzelnen Arbeitsbereich öffnest, jederzeit sichtbar, auch wenn es sie dafür verkleinern muss.

![Das Dwindle-Layout mit drei Fenstern, die sich einen Arbeitsbereich teilen](images/navigation-dwindle-layout.webp)

Aber du kannst einen Arbeitsbereich auch in das Scrolling-Layout verwandeln, in dem Fenster nebeneinander aufgereiht sind, über die sichtbare Kante des Displays hinaus. Oder du kannst ihn schwebend machen, wo Fenster sich frei überlappen und du sie selbst platzierst.

![Das Scrolling-Layout mit zwei Fenstern in voller Höhe und einem Hinweis, dass das Arbeitsbereich-Layout auf Scrolling eingestellt ist](images/navigation-scrolling-layout.webp)

Ein Druck auf `Super + L` macht einen einzelnen Arbeitsbereich schwebend, ein weiterer Druck macht ihn zum Scrolling-Layout, und ein dritter Druck bringt ihn zurück zu dwindle. `Super + Alt + L` geht sie in der anderen Richtung durch.

Die obere Leiste markiert den Arbeitsbereich, auf dem du bist, mit seinem Layout: ein Quadrat für dwindle, ein Dreieck für schwebend und ein Kreis für Scrolling. Ein Klick auf diese Markierung wechselt das Layout ebenfalls, und das tut auch die Display-Taste an Laptops, die eine haben.

Die Wahl gilt pro Arbeitsbereich, und sie bleibt bestehen. So kannst du Arbeitsbereich 1 fürs Surfen auf dwindle und Arbeitsbereich 2 für Code auf Scrolling lassen, und sie kommen nach einem Neustart so zurück.

Ein Fenster, das ohnehin schwebt (eines, das du mit `Super + T` herausgelöst hast, oder eine App, die immer schwebend öffnet), bleibt schwebend, wenn der Arbeitsbereich zurück zur Kachelung wechselt.

### Das Standardlayout

Neue Arbeitsbereiche und alle, denen du mit `Super + L` kein eigenes Layout gegeben hast, verwenden das Standardlayout. Wähle es unter _Darstellung > Arbeitsbereich-Layout_: Kacheln, Schwebend oder Scrolling. `omarchy hyprland workspace layout default scrolling` stellt es von einem Terminal aus ein.

Das Ändern des Standards setzt jeden Arbeitsbereich ohne Fenster darauf zurück, während einer mit Fenstern darauf das Layout behält, das er hat. Ein ins Dock minimiertes Fenster zählt weiterhin als Fenster auf dem Arbeitsbereich, den es verlassen hat.

### Schwebende Arbeitsbereiche

Ein schwebender Arbeitsbereich funktioniert wie ein traditioneller Desktop: Fenster überlappen sich, und du bewegst sie und änderst ihre Größe selbst. Jedes Fenster bekommt eine Titelleiste in den Farben deines Themes, mit Schaltflächen zum Minimieren, Maximieren, Kacheln und Schließen.

![Ein schwebender Arbeitsbereich mit überlappenden Fenstern, jedes mit einer Titelleiste und Schaltflächen zum Minimieren, Maximieren, Kacheln und Schließen](images/navigation-floating-workspace.webp)

- Klicke ein Fenster an, um es nach vorne zu holen.
- Ändere seine Größe von jeder Kante oder Ecke aus.
- Doppelklicke eine Titelleiste, um das Fenster zu maximieren und dabei die obere Leiste sichtbar zu lassen, und erneut, um seine alte Größe zurückzubekommen.
- `Super + M` minimiert das fokussierte Fenster ebenfalls. Ein minimiertes Fenster wartet im Dock; klicke seine App, um es zurückzuholen.

Chrome und andere Browser auf Chromium-Basis bekommen dieselbe Titelleiste, weil Omarchy sie so einstellt, dass sie die Titelleiste des Systems verwenden. Ein Browser, den du auf seinen eigenen Rahmen zurückgestellt hast, überspringt die Titelleiste und verwendet stattdessen seinen eigenen Kopfbereich; `Super + Alt + F` maximiert ihn, und `Super + M` minimiert ihn.

### Das Dock

Jeder Arbeitsbereich hat ein Dock mit deinen angehefteten Apps, allem, was läuft, und einer Apps-Schaltfläche, die ein Raster mit jeder App öffnet. `Super + Alt + Space` und _Apps_ im Omarchy-Menü öffnen dieses Raster ebenfalls. Das Dock bleibt draußen, solange ein Arbeitsbereich leer ist, und sobald der Arbeitsbereich ein Fenster hat, versteckt es sich, bis der Zeiger seine Kante erreicht. Ein Vollbildfenster versteckt es ganz.

![Das Dock über zwei gekachelten Fenstern gezeigt, dem Dateimanager und Neovim](images/navigation-dock-windows.webp)

![Das Apps-Raster mit einem Suchfeld und einem Symbol für jede installierte App](images/navigation-apps-grid.webp)

| Mach das | Um |
| --- | --- |
| Eine App anklicken | Sie öffnen oder ihr Fenster nach vorne holen. Erneut klicken, um durch ihre Fenster zu wechseln |
| Mittelklick auf eine App | Ein neues Fenster öffnen |
| Rechtsklick auf eine App | Sie im Dock behalten, sie herausnehmen oder sie beenden |
| Ein Symbol entlang des Docks ziehen | Es bewegen. Eine laufende App zwischen die anderen zu ziehen behält sie dort |
| Die Apps-Schaltfläche zu einer anderen Kante des Bildschirms ziehen | Das Dock dorthin bewegen |
| Rechtsklick auf die Apps-Schaltfläche | _Position_, _Layout_, _Visibility_ und _Background_ einstellen |
| Rechtsklick auf eine App im Raster oder `Delete` drücken | Sie deinstallieren |

Einige wenige Apps reagieren anders auf einen Klick. Files holt nur ein Fenster vom Arbeitsbereich zurück, auf dem du bist, und öffnet sonst ein neues. Terminal und Agent starten immer ein weiteres Fenster, wobei ein minimiertes Fenster aber zuerst zurückkommt. Apps, die du im Dock behältst, sind verblasst, solange sie nicht laufen.

Das Menü der Apps-Schaltfläche, _Darstellung_ im Omarchy-Menü und Befehle in einem Terminal ändern alle dieselben Einstellungen:

| Einstellung | Was sie tut | Im Omarchy-Menü | Von einem Terminal |
| --- | --- | --- | --- |
| _Position_ | Wählt die Kante des Bildschirms, an der das Dock sitzt | _Darstellung > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Stellt [das Standardlayout](#the-default-layout) ein | _Darstellung > Arbeitsbereich-Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Hält das Dock immer an, lässt die erste App es verstecken oder hält es immer versteckt | _Darstellung > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Hält die Symbole immer _Glassy_ oder _Clear_ | _Darstellung > Dock > Background_ | `omarchy dock background glassy` |

Sofern du keinen Hintergrund einstellst, stehen die Symbole nackt auf einem leeren Arbeitsbereich und auf einem gläsernen Regal, das alles dahinter verwischt, sobald der Arbeitsbereich ein Fenster hat.

Um das Dock auszuschalten, verwende _Darstellung > Dock > Visibility > Disable_ oder `omarchy dock visibility off`. Es kommt dann nur heraus, solange ein Fenster minimiert ist, damit du dieses Fenster zurückholen kannst, es sei denn, die Leiste hat eine [Fensterliste oder Menüleiste](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Desktop-Symbole

Der Desktop ist so, wie er kommt, nackt. _Darstellung > Desktop Icons_ legt Symbole entlang seiner linken oder rechten Seite ab, für deinen Computer, Home-Ordner, Dokumente, Festplatte, Netzwerk, Browser, Terminal, Einstellungen und Papierkorb. Doppelklicke eines, um es zu öffnen.

Um nur einige davon zu haben, nenne die, die du willst, in Reihenfolge:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Fenster gruppieren

Eine Gruppe ist mehrere Fenster, die sich eine Kachel teilen, wie Tabs. Du gruppierst Fenster mit `Super + G`. Sobald du in einer Gruppe bist, gehört jedes Fenster, das du startest, während die aktiv ist, zur Gruppe. Du kannst zwischen diesen gruppierten Fenstern mit `Super + Ctrl + Arrow Left/Right` wechseln oder mit `Super + Alt + 1/2/3/4` direkt zu gruppierten Fenstern in Reihenfolge gehen.

Du kannst ein Fenster mit `Super + Alt + G` aus der Gruppierung bewegen oder die ganze Gruppe auflösen, indem du erneut `Super + G` drückst. Schließlich kannst du Fenster außerhalb der Gruppe mit `Super + Alt + Arrows` in sie hineinbewegen.

### Fenster herauslösen

Du kannst ein Fenster mit `Super + O` aus seiner Arbeitsbereich-Zuordnung herauslösen. Dadurch wird es als schwebendes Fenster angeheftet, das dir auf jeden Arbeitsbereich folgt, zu dem du gehst. Großartig für Videoplayer und dergleichen.

![Der Activity Monitor herausgelöst und über zwei gekachelten Fenstern schwebend](images/navigation-popped-window.webp)

### Scratchpad-Arbeitsbereich

Es gibt einen speziellen Scratchpad-Arbeitsbereich in voller Größe, der sich über den Arbeitsbereich legt, auf dem du gerade bist. Du greifst mit `Super + S` auf das zu, was darauf ist, und du platzierst Fenster dort mit `Super + Alt + S`.

Er eignet sich gut für Steuerelemente oder ein Terminal, mit dem du schnell interagieren willst, ohne den aktuellen Arbeitsbereich zu verlassen.

### Quake-Konsole

Schließlich gibt es eine halbhohe Quake-Konsole, die über den Arbeitsbereich herunterklappt, auf dem du gerade bist. Schalte sie mit `Super + the key above Tab` um (Gravis auf US-Layouts) und platziere ein Fenster dort mit `Super + Shift + the key above Tab`.

Beim ersten Öffnen startet sie ein Terminal. Wenn du dort lieber deinen Standard-[Agent](32-ai.md) hättest, wähle ihn unter _Setup > Keyboard > Qconsole_. Maschinen, die installiert wurden, bevor es diese Einstellung gab, bleiben beim Agenten, bis du sie änderst.

Solange die Konsole ein einzelnes Fenster enthält, klappt sie als zentriertes Panel herunter, statt den Bildschirm zu überspannen. Platziere eine zweite App darauf, und sie geht zurück zur vollen Breite, damit die beiden Platz haben, nebeneinander zu sitzen.

Um ein Fenster entweder vom Scratchpad oder von der Konsole zu bewegen, schicke es direkt mit so etwas wie `Super + Shift + 1` zu einem anderen Arbeitsbereich.

### Es braucht etwas Gewöhnung!

Es dauert ein wenig, sich daran zu gewöhnen, deinen Desktop so zu navigieren, aber sobald du es tust, wird es schwer sein, zu einem traditionellen mausgesteuerten Desktop-Erlebnis zurückzukehren!
