# Fenster & Arbeitsbereiche

Omarchy ist ein kachelnder Desktop: Fenster ordnen sich selbst an, um den Bildschirm zu füllen, statt sich zu überlappen, und du wechselst zwischen ihnen und zwischen Arbeitsbereichen (virtuellen Desktops) über die Tastatur. Alles in Omarchy passiert über die Tastatur. _ALLES!_

Wenn das System zum ersten Mal startet, bekommst du einen leeren Arbeitsbereich mit der oberen Leiste und dem Dock, und du kannst im Dock auf eine App klicken oder auf das Omarchy-Logo in der oberen Leiste. Aber der schnelle Weg ist, `Super + Space` zu drücken, um das Omarchy-Menü einzublenden, und von hier aus kannst du so gut wie alles tun.

![Ein leerer Arbeitsbereich mit der oberen Leiste oben und dem Dock mit angehefteten Apps unten](images/navigation-dock.webp)

Aber das Omarchy-Menü ist nicht einmal als der Hauptweg gedacht, um das System die meiste Zeit zu bedienen. Du kannst noch schneller sein als das! Alle wichtigsten Apps sind direkt an einzelne Tastenkürzel gebunden. Du startest das Terminal mit `Super + Return` und einen Browser mit `Super + Shift + Return`. Probiere, das eine nach dem anderen zu tun, und du wirst die Magie von Hyprlands Kacheln in Aktion sehen:

![Ein Browser und ein Terminal nebeneinander gekachelt](images/navigation-browser-terminal.webp)

Du kannst dann `Super + J` drücken, um sie übereinander statt nebeneinander zu stapeln:

![Der Browser über dem Terminal gestapelt](images/navigation-stacked.webp)

Drücke erneut `Super + J`, um sie in ihre nebeneinanderliegenden Positionen zurückzubringen. Probiere dann `Super + Shift + Arrow Right`, während du im Browser bist, um die Fenster zu tauschen.

Probiere jetzt `Super + Shift + T`, um den Activity Monitor zu starten. Der erscheint als schwebendes Fenster, mit einer Titelleiste, an der du ihn ziehen kannst, und Schaltflächen, um ihn zu minimieren, zu maximieren, zu kacheln und zu schließen. Jedes schwebende Fenster bekommt eine, wo auch immer es ist. Du kannst es mit seiner Kachel-Schaltfläche oder `Super + T` kacheln (und das erneut drücken, um es wieder schwebend zu machen, da ein gekacheltes Fenster keine Titelleiste hat). Drücke jetzt `Super + Shift + F`, um den Dateimanager zu öffnen. Du wirst ein hübsches Vierer-Setup haben:

![Vier gekachelte Fenster: Browser, Terminal, Activity Monitor und Dateimanager](images/navigation-fourway-tiling.webp)

### Sich bewegen

Das sind die Tastenkürzel, die du den ganzen Tag benutzen wirst. Die vollständige Liste ist in [Tastenkürzel](10-hotkeys.md), und `Super + K` zeigt sie auf dem Bildschirm.

| Hotkey | Function |
| --- | --- |
| `Super + Arrow` | Bewege den Fokus zum Fenster in dieser Richtung. Der Cursor bewegt sich in seine Mitte, und am Rand eines Bildschirms geht der Fokus weiter zum Monitor auf dieser Seite |
| `Super + Shift + Arrow` | Tausche das Fenster mit dem in dieser Richtung |
| `Super + 2` | Gehe zum zweiten Arbeitsbereich |
| `Super + Shift + 2` | Bewege das fokussierte Fenster zum zweiten Arbeitsbereich (`Super + Shift + 1` bewegt es zurück) |
| `Super + Shift + Alt + 2` | Bewege das fokussierte Fenster zum zweiten Arbeitsbereich, ohne zu ihm zu wechseln |
| `Super + W` or `Super + Q` | Schließe das Fenster |
| `Ctrl + Alt + Delete` | Schließe alle Fenster |
| `Super + F` | Vollbild |
| `Super + Alt + F` | Volle Breite, wobei die obere Leiste bleibt |
| `Super + Ctrl + F` | Vollbild innerhalb des Fensters (gut für YouTube!) |

Wenn du `Super` gedrückt hältst und mit der Maus auf ein Fenster klickst, kannst du neu anordnen, wo es sitzt. Wenn du `Super` gedrückt hältst und die rechte Maustaste benutzt, kannst du die Größe des Fensters frei ändern.

### Mehr als ein Monitor

Bei mehr als einem Monitor hat jeder Monitor seine eigenen Arbeitsbereiche 1 bis 10, und die obere Leiste jedes Monitors zeigt seine eigenen Arbeitsbereiche und den, den er gerade zeigt.

- `Super + 2` geht zum zweiten Arbeitsbereich des Monitors, auf dem du bist.
- `Super + Tab` wechselt durch die Arbeitsbereiche auf dem Monitor, auf dem du bist.
- `Super + Shift + Ctrl + Arrows` bewegt das Fenster, auf dem du bist, zum Monitor in dieser Richtung, auf den Arbeitsbereich, den er gerade zeigt.
- `Super + Shift + Alt + Arrows` bewegt den Arbeitsbereich, auf dem du bist, hinüber zum Monitor in dieser Richtung, wo er dieselbe Nummer nimmt, wenn sie frei ist.

Ein Monitor behält seine Arbeitsbereiche, wenn du ihn absteckst: Sie schließen sich denen eines anderen Bildschirms an, nummeriert nach denen, die er bereits hat, und gehen unter ihren alten Nummern zurück, wenn der Monitor zurückkehrt.

### Dwindle vs. Scroll-Layout

Omarchys Standardlayout heißt dwindle. Es hält alle Fenster, die du auf einem einzelnen Arbeitsbereich öffnest, jederzeit sichtbar, auch wenn es sie dafür verkleinern muss.

![Das dwindle-Layout mit drei Fenstern, die sich einen Arbeitsbereich teilen](images/navigation-dwindle-layout.webp)

Aber du kannst dich auch dafür entscheiden, einen Arbeitsbereich in das Scroll-Layout zu verwandeln, in dem Fenster nebeneinander aufgereiht sind, über die sichtbare Kante des Displays hinaus. Oder du kannst ihn schwebend machen, in dem Fenster sich frei überlappen und du sie selbst platzierst.

![Das Scroll-Layout mit zwei Fenstern in voller Höhe und einem Hinweis, dass das Arbeitsbereich-Layout auf Scrollen eingestellt ist](images/navigation-scrolling-layout.webp)

`Super + L` zu drücken verwandelt einen einzelnen Arbeitsbereich in schwebend, es erneut zu drücken verwandelt ihn in scrollend, und ein drittes Drücken bringt ihn zu dwindle zurück. `Super + Alt + L` geht sie in der anderen Richtung durch.

Die obere Leiste markiert den Arbeitsbereich, auf dem du bist, mit seinem Layout: ein Quadrat für dwindle, ein Dreieck für schwebend und ein Kreis für scrollend. Auf diese Markierung zu klicken wechselt das Layout auch, und ebenso die Display-Taste an Laptops, die eine haben.

Die Wahl gilt pro Arbeitsbereich, und sie bleibt. Du kannst also Arbeitsbereich 1 fürs Surfen auf dwindle und Arbeitsbereich 2 für Code auf Scrollen lassen, und sie kommen nach einem Neustart so zurück.

Ein Fenster, das sowieso schwebt (eines, das du mit `Super + T` herausgelöst hast, oder eine App, die immer schwebend öffnet), bleibt schwebend, wenn der Arbeitsbereich zum Kacheln zurückkehrt.

### Das Standardlayout

Neue Arbeitsbereiche und alle, denen du mit `Super + L` kein eigenes Layout gegeben hast, verwenden das Standardlayout. Wähle es unter _Darstellung > Arbeitsbereich-Layout_: Kacheln, Schwebend oder Scrollen. `omarchy hyprland workspace layout default scrolling` setzt es von einem Terminal aus.

Das Standardlayout zu ändern setzt jeden Arbeitsbereich ohne Fenster darauf zurück, während einer mit Fenstern darauf das Layout behält, das er hat. Ein in das Dock minimiertes Fenster zählt weiterhin als Fenster auf dem Arbeitsbereich, den es verlassen hat.

### Schwebende Arbeitsbereiche

Ein schwebender Arbeitsbereich funktioniert wie ein traditioneller Desktop: Fenster überlappen sich, und du bewegst und skalierst sie selbst. Jedes Fenster bekommt eine Titelleiste in den Farben deines Themes, mit Schaltflächen zum Minimieren, Maximieren, Kacheln und Schließen.

![Ein schwebender Arbeitsbereich mit überlappenden Fenstern, jedes mit einer Titelleiste und Schaltflächen zum Minimieren, Maximieren, Kacheln und Schließen](images/navigation-floating-workspace.webp)

- Klicke auf ein Fenster, um es nach vorne zu bringen.
- Ändere seine Größe von jeder Kante oder Ecke.
- Doppelklicke auf eine Titelleiste, um das Fenster zu maximieren, während die obere Leiste sichtbar bleibt, und erneut, um seine alte Größe zurückzubekommen.
- `Super + M` minimiert das fokussierte Fenster auch. Ein minimiertes Fenster wartet im Dock; klicke auf seine App, um es zurückzubringen.

Chrome und andere Chromium-basierte Browser bekommen dieselbe Titelleiste, weil Omarchy sie so einstellt, dass sie die System-Titelleiste verwenden. Ein Browser, den du auf seinen eigenen Rahmen zurückgeschaltet hast, überspringt die Titelleiste und verwendet stattdessen seine eigene Kopfzeile; `Super + Alt + F` maximiert ihn, und `Super + M` minimiert ihn.

### Das Dock

Jeder Arbeitsbereich hat ein Dock, mit deinen angehefteten Apps, allem, was gerade läuft, und einer Apps-Schaltfläche, die ein Raster mit jeder App öffnet. `Super + Alt + Space` und _Apps_ im Omarchy-Menü öffnen dieses Raster auch. Das Dock bleibt sichtbar, während ein Arbeitsbereich leer ist, und sobald der Arbeitsbereich ein Fenster hat, versteckt es sich, bis der Zeiger seine Kante erreicht. Ein Vollbildfenster versteckt es vollständig.

![Das Dock über zwei gekachelten Fenstern gezeigt, dem Dateimanager und Neovim](images/navigation-dock-windows.webp)

![Das Apps-Raster mit einem Suchfeld und einem Symbol für jede installierte App](images/navigation-apps-grid.webp)

| Do this | To |
| --- | --- |
| Klicke auf eine App | Öffne sie oder bringe ihr Fenster nach vorne. Klicke erneut, um durch ihre Fenster zu wechseln |
| Mittelklicke auf eine App | Öffne ein neues Fenster |
| Rechtsklicke auf eine App | Behalte sie im Dock, nimm sie heraus oder beende sie |
| Ziehe ein Symbol entlang des Docks | Bewege es. Eine laufende App zwischen die anderen zu ziehen behält sie dort |
| Ziehe die Apps-Schaltfläche zu einer anderen Kante des Bildschirms | Bewege das Dock dorthin |
| Rechtsklicke auf die Apps-Schaltfläche | Lege _Position_, _Layout_, _Visibility_ und _Background_ fest |
| Rechtsklicke auf eine App im Raster oder drücke `Delete` | Deinstalliere sie |

Einige Apps reagieren anders auf einen Klick. Files holt nur ein Fenster vom Arbeitsbereich, auf dem du bist, zurück und öffnet sonst ein neues. Terminal und Agent starten immer ein weiteres Fenster, wobei ein minimiertes Fenster zuerst zurückkommt. Apps, die du im Dock behältst, sind verblasst dargestellt, während sie nicht laufen.

Das Menü der Apps-Schaltfläche, _Darstellung_ im Omarchy-Menü und Befehle in einem Terminal ändern alle dieselben Einstellungen:

| Setting | What it does | In the Omarchy menu | From a terminal |
| --- | --- | --- | --- |
| _Position_ | Wählt die Kante des Bildschirms, an der das Dock sitzt | _Darstellung > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Legt [das Standardlayout](#the-default-layout) fest | _Darstellung > Arbeitsbereich-Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Lässt das Dock immer an, lässt die erste App es verstecken oder lässt es immer versteckt | _Darstellung > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Lässt die Symbole immer _Glassy_ oder _Clear_ | _Darstellung > Dock > Background_ | `omarchy dock background glassy` |

Wenn du keinen Hintergrund festlegst, stehen die Symbole auf einem leeren Arbeitsbereich blank da und auf einem glasigen Regal, das alles dahinter verwischt, sobald der Arbeitsbereich ein Fenster hat.

Um das Dock auszuschalten, benutze _Darstellung > Dock > Visibility > Disable_ oder `omarchy dock visibility off`.

### Desktop-Symbole

Der Desktop ist so, wie er kommt, leer. _Darstellung > Desktop-Symbole_ legt Symbole auf die linke oder rechte Seite davon, für deinen Computer, Home-Ordner, Dokumente, Laufwerk, Netzwerk, Browser, Terminal, Einstellungen und Papierkorb. Doppelklicke auf eines, um es zu öffnen.

Um nur einige davon zu haben, nenne die, die du willst, in Reihenfolge:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Fenster gruppieren

Eine Gruppe ist mehrere Fenster, die sich eine Kachel teilen, wie Tabs. Du gruppierst Fenster mit `Super + G`. Sobald du in einer Gruppe bist, gehört jedes Fenster, das du startest, während diese aktiv ist, zur Gruppe. Du kannst dich zwischen diesen gruppierten Fenstern mit `Super + Ctrl + Arrow Left/Right` oder `Super + Alt + 1/2/3/4` bewegen, um direkt zu gruppierten Fenstern in Reihenfolge zu gehen.

Du kannst ein Fenster mit `Super + Alt + G` aus der Gruppierung bewegen oder die gesamte Gruppe auflösen, indem du erneut `Super + G` drückst. Schließlich kannst du Fenster außerhalb der Gruppe mit `Super + Alt + Arrows` in sie hineinbewegen.

### Fenster herauslösen

Du kannst ein Fenster mit `Super + O` aus seiner Arbeitsbereich-Zuordnung herauslösen. Dadurch wird es als schwebendes Fenster angeheftet, das dir folgt, auf welchen Arbeitsbereich du auch gehst. Großartig für Videoplayer und dergleichen.

![Der Activity Monitor herausgelöst und über zwei gekachelten Fenstern schwebend](images/navigation-popped-window.webp)

### Scratchpad-Arbeitsbereich

Es gibt einen speziellen Scratchpad-Arbeitsbereich in voller Größe, der sich über den Arbeitsbereich legt, auf dem du dich gerade befindest. Du greifst mit `Super + S` auf das zu, was auf ihm ist, und du legst Fenster mit `Super + Alt + S` dort ab.

Er eignet sich gut für Steuerelemente oder ein Terminal, mit dem du schnell interagieren willst, ohne den aktuellen Arbeitsbereich zu verlassen.

### Quake-Konsole

Schließlich gibt es eine Quake-Konsole mit halber Höhe, die über den Arbeitsbereich herunterklappt, auf dem du dich gerade befindest. Schalte sie mit `Super + the key above Tab` um (Grave auf US-Layouts) und lege ein Fenster mit `Super + Shift + the key above Tab` dort ab.

Beim ersten Öffnen startet sie deinen Standard-[Agent](32-ai.md) oder bittet dich, einen zu wählen, wenn du noch keinen gewählt hast. Während die Konsole ein einzelnes Fenster enthält, klappt sie als zentriertes Panel herunter, statt sich über den Bildschirm zu spannen. Lege eine zweite App darauf und sie geht zur vollen Breite zurück, damit die beiden nebeneinander sitzen können.

Um ein Fenster entweder vom Scratchpad oder von der Konsole wegzubewegen, sende es direkt auf einen anderen Arbeitsbereich mit etwas wie `Super + Shift + 1`.

### Man muss sich erst daran gewöhnen!

Es dauert eine Weile, sich daran zu gewöhnen, deinen Desktop so zu navigieren, aber sobald du es tust, wird es schwer sein, zu einem traditionellen, mausgesteuerten Desktop-Erlebnis zurückzukehren!
