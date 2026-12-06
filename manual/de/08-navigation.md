# Fenster & Arbeitsbereiche

Omarchy ist ein Tiling-Desktop: Fenster ordnen sich so an, dass sie den Bildschirm füllen, statt sich zu überlappen, und du bewegst dich zwischen ihnen und zwischen Arbeitsbereichen (virtuellen Desktops) über die Tastatur. Alles in Omarchy passiert über die Tastatur. _ALLES!_

Wenn das System zum ersten Mal startet, bekommst du einen leeren Arbeitsbereich mit der oberen Leiste und dem Dock, und du kannst eine App im Dock oder das Omarchy-Logo in der oberen Leiste anklicken. Aber der schnelle Weg ist, `Super + Space` zu drücken, um das Omarchy-Menü einzublenden, und von hier aus kannst du so gut wie alles tun.

![Ein leerer Arbeitsbereich mit der oberen Leiste oben und dem Dock mit angehefteten Apps unten](images/navigation-dock.webp)

Aber das Omarchy-Menü ist nicht einmal als der hauptsächliche Weg gedacht, das System die meiste Zeit zu bedienen. Du kannst noch schneller sein! Alle wichtigsten Apps sind direkt an einzelne Tastenkombinationen gebunden. Du startest das Terminal mit `Super + Return` und einen Browser mit `Super + Shift + Return`. Versuch, eines nach dem anderen zu tun, und du wirst die Magie des Tiling von Hyprland in Aktion sehen:

![Ein Browser und ein Terminal nebeneinander gekachelt](images/navigation-browser-terminal.webp)

Du kannst dann `Super + J` drücken, um sie übereinander zu stapeln statt nebeneinander:

![Der Browser über dem Terminal gestapelt](images/navigation-stacked.webp)

Drück `Super + J` erneut, um sie in ihre Positionen nebeneinander zurückzubringen. Versuch dann `Super + Shift + Arrow Right`, während du im Browser bist, um die Fenster zu tauschen.

Versuch jetzt `Super + Shift + T`, um Activity Monitor zu starten. Das erscheint als schwebendes Fenster, mit einer Titelleiste, an der du es ziehen kannst, und Schaltflächen, um es zu minimieren, zu maximieren, zu kacheln und zu schließen. Jedes schwebende Fenster bekommt eine, wo auch immer es ist. Du kannst es mit seiner Kachel-Schaltfläche oder mit `Super + T` kacheln (und das erneut drücken, um es wieder schwebend zu machen, da ein gekacheltes Fenster keine Titelleiste hat). Drück jetzt `Super + Shift + F`, um den Dateimanager zu öffnen. Du wirst ein ordentliches Vierer-Setup haben:

![Vier gekachelte Fenster: Browser, Terminal, Activity Monitor und Dateimanager](images/navigation-fourway-tiling.webp)

### Sich bewegen

Das sind die Tastenkombinationen, die du den ganzen Tag benutzen wirst. Die vollständige Liste steht in [Tastenkombinationen](10-hotkeys.md), und `Super + K` zeigt sie auf dem Bildschirm.

| Tastenkombination | Funktion |
| --- | --- |
| `Super + Arrow` | Fokus auf das Fenster in dieser Richtung bewegen. Der Cursor bewegt sich in seine Mitte, und am Rand eines Bildschirms geht der Fokus weiter zum Monitor auf dieser Seite |
| `Super + Shift + Arrow` | Das Fenster mit dem in dieser Richtung tauschen |
| `Super + 2` | Zum zweiten Arbeitsbereich gehen |
| `Super + Shift + 2` | Das fokussierte Fenster auf den zweiten Arbeitsbereich bewegen (`Super + Shift + 1` bewegt es zurück) |
| `Super + Shift + Alt + 2` | Das fokussierte Fenster auf den zweiten Arbeitsbereich bewegen, ohne zu ihm zu wechseln |
| `Super + W` oder `Super + Q` | Das Fenster schließen |
| `Ctrl + Alt + Delete` | Alle Fenster schließen |
| `Super + F` | Vollbild |
| `Super + Alt + F` | Volle Breite, wobei die obere Leiste bleibt |
| `Super + Ctrl + F` | Vollbild innerhalb des Fensters (gut für YouTube!) |

Wenn du `Super` gedrückt hältst und mit der Maus auf ein Fenster klickst, kannst du neu anordnen, wo es sitzt. Wenn du `Super` gedrückt hältst und die rechte Maustaste benutzt, kannst du die Größe des Fensters frei ändern.

### Mehr als ein Monitor

Bei mehr als einem Monitor hat jeder Monitor seine eigenen Arbeitsbereiche 1 bis 10, und die obere Leiste jedes Monitors zeigt seine eigenen Arbeitsbereiche und den, den er gerade zeigt.

- `Super + 2` geht zum zweiten Arbeitsbereich des Monitors, auf dem du bist.
- `Super + Tab` wechselt durch die Arbeitsbereiche auf dem Monitor, auf dem du bist.
- `Super + Shift + Ctrl + Arrows` bewegt das Fenster, auf dem du bist, auf den Monitor in dieser Richtung, auf den Arbeitsbereich, den er gerade zeigt.
- `Super + Shift + Alt + Arrows` bewegt den Arbeitsbereich, auf dem du bist, hinüber auf den Monitor in dieser Richtung, wo er dieselbe Nummer nimmt, wenn sie frei ist.

Ein Monitor behält seine Arbeitsbereiche, wenn du ihn absteckst: Sie schließen sich denen eines anderen Bildschirms an, nummeriert nach denen, die er schon hat, und gehen unter ihren alten Nummern zurück, wenn der Monitor wieder da ist.

### Dwindle- vs. Scrolling-Layout

Das Standardlayout von Omarchy heißt dwindle. Es hält alle Fenster, die du auf einem einzelnen Arbeitsbereich öffnest, jederzeit sichtbar, selbst wenn es sie dafür schrumpfen muss.

![Das dwindle-Layout mit drei Fenstern, die sich einen Arbeitsbereich teilen](images/navigation-dwindle-layout.webp)

Aber du kannst dich auch dafür entscheiden, einen Arbeitsbereich in das Scrolling-Layout zu verwandeln, in dem Fenster nebeneinander aufgereiht sind, über den sichtbaren Rand des Displays hinaus. Oder du kannst ihn schwebend machen, wo Fenster sich frei überlappen und du sie selbst platzierst.

![Das Scrolling-Layout mit zwei Fenstern in voller Höhe und einem Hinweis, dass das Arbeitsbereichslayout auf scrolling gesetzt ist](images/navigation-scrolling-layout.webp)

`Super + L` zu drücken macht einen einzelnen Arbeitsbereich schwebend, es erneut zu drücken macht ihn scrolling, und ein drittes Drücken bringt ihn zu dwindle zurück. `Super + Alt + L` geht in der anderen Richtung durch sie.

Die obere Leiste markiert den Arbeitsbereich, auf dem du bist, mit seinem Layout: ein Quadrat für dwindle, ein Dreieck für schwebend und ein Kreis für scrolling. Auf diese Markierung zu klicken wechselt das Layout ebenfalls, und das tut auch die Display-Taste auf Laptops, die eine haben.

Die Wahl gilt pro Arbeitsbereich, und sie bleibt. So kannst du Arbeitsbereich 1 auf dwindle zum Surfen und Arbeitsbereich 2 auf scrolling für Code behalten, und sie werden nach einem Neustart so zurückkommen.

Ein Fenster, das sowieso schwebt (eines, das du mit `Super + T` herausgeholt hast, oder eine App, die immer schwebend öffnet), bleibt schwebend, wenn der Arbeitsbereich zum Kacheln zurückgeht.

### Das Standardlayout

Neue Arbeitsbereiche, und alle, denen du mit `Super + L` kein eigenes Layout gegeben hast, benutzen das Standardlayout. Wähle es unter _Appearance > Workspace Layout_: Tiling, Floating oder Scrolling. `omarchy hyprland workspace layout default scrolling` setzt es von einem Terminal aus.

Das Standardlayout zu ändern setzt jeden Arbeitsbereich ohne Fenster darauf zurück, während einer mit Fenstern darauf das Layout behält, das er hat. Ein ins Dock minimiertes Fenster zählt weiterhin als ein Fenster auf dem Arbeitsbereich, den es verlassen hat.

### Schwebende Arbeitsbereiche

Ein schwebender Arbeitsbereich funktioniert wie ein traditioneller Desktop: Fenster überlappen sich, und du bewegst und skalierst sie selbst. Jedes Fenster bekommt eine Titelleiste in den Farben deines Themas, mit Schaltflächen zum Minimieren, Maximieren, Kacheln und Schließen.

![Ein schwebender Arbeitsbereich mit überlappenden Fenstern, jedes mit einer Titelleiste und Schaltflächen zum Minimieren, Maximieren, Kacheln und Schließen](images/navigation-floating-workspace.webp)

- Klick ein Fenster an, um es nach vorne zu bringen.
- Ändere seine Größe von jeder Kante oder Ecke aus.
- Doppelklicke auf eine Titelleiste, um das Fenster zu maximieren, während die obere Leiste sichtbar bleibt, und erneut, um seine alte Größe zurückzubekommen.
- `Super + M` minimiert das fokussierte Fenster ebenfalls. Ein minimiertes Fenster wartet im Dock; klick seine App an, um es zurückzubringen.

Chrome und andere Browser auf Chromium-Basis bekommen dieselbe Titelleiste, weil Omarchy sie so einstellt, dass sie die System-Titelleiste benutzen. Ein Browser, den du auf seinen eigenen Rahmen zurückgeschaltet hast, überspringt die Titelleiste und benutzt stattdessen seine eigene Kopfzeile; `Super + Alt + F` maximiert ihn, und `Super + M` minimiert ihn.

### Das Dock

Jeder Arbeitsbereich hat ein Dock, mit deinen angehefteten Apps, allem, was gerade läuft, und einer Apps-Schaltfläche, die ein Raster mit jeder App öffnet. `Super + Alt + Space` und _Apps_ im Omarchy-Menü öffnen dieses Raster ebenfalls. Das Dock bleibt draußen, solange ein Arbeitsbereich leer ist, und sobald der Arbeitsbereich ein Fenster hat, versteckt es sich, bis der Zeiger seine Kante erreicht. Ein Vollbildfenster versteckt es ganz.

![Das Dock über zwei gekachelten Fenstern gezeigt, dem Dateimanager und Neovim](images/navigation-dock-windows.webp)

![Das Apps-Raster mit einem Suchfeld und einem Symbol für jede installierte App](images/navigation-apps-grid.webp)

| Tu dies | Um zu |
| --- | --- |
| Eine App anklicken | Sie öffnen oder ihr Fenster nach vorne bringen. Erneut klicken, um durch ihre Fenster zu wechseln |
| Eine App mittelklicken | Ein neues Fenster öffnen |
| Eine App rechtsklicken | Sie im Dock behalten, sie herausnehmen oder sie beenden |
| Ein Symbol entlang des Docks ziehen | Es bewegen. Eine laufende App zwischen die anderen zu ziehen behält sie dort |
| Die Apps-Schaltfläche zu einer anderen Kante des Bildschirms ziehen | Das Dock dorthin bewegen |
| Die Apps-Schaltfläche rechtsklicken | _Position_, _Layout_, _Visibility_ und _Background_ einstellen |
| Eine App auf dem Raster rechtsklicken oder `Delete` drücken | Sie deinstallieren |

Ein paar Apps reagieren anders auf einen Klick. Files bringt nur ein Fenster vom Arbeitsbereich zurück, auf dem du bist, und öffnet sonst ein neues. Terminal und Agent starten immer ein weiteres Fenster, wobei ein minimiertes Fenster allerdings zuerst zurückkommt. Apps, die du im Dock behältst, sind ausgeblichen, solange sie nicht laufen.

Das Menü der Apps-Schaltfläche, _Appearance_ im Omarchy-Menü und Befehle in einem Terminal ändern alle dieselben Einstellungen:

| Einstellung | Was sie tut | Im Omarchy-Menü | Von einem Terminal aus |
| --- | --- | --- | --- |
| _Position_ | Wählt die Kante des Bildschirms, an der das Dock sitzt | _Appearance > Dock > Dock Position_ | `omarchy dock position left` |
| _Layout_ | Setzt [das Standardlayout](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Behält das Dock immer an, lässt die erste App es verstecken oder behält es immer versteckt | _Appearance > Dock > Dock Visibility_ | `omarchy dock visibility always` |
| _Background_ | Behält die Symbole immer _Glassy_ oder _Clear_ | _Appearance > Dock > Dock Background_ | `omarchy dock background glassy` |

Sofern du keinen Hintergrund einstellst, stehen die Symbole blank auf einem leeren Arbeitsbereich und auf einer glasigen Ablage, die alles dahinter verschwimmen lässt, sobald der Arbeitsbereich ein Fenster hat.

Um das Dock auszuschalten, benutze _Appearance > Dock > Dock Visibility > Disable Dock_ oder `omarchy dock visibility off`.

### Fenster gruppieren

Eine Gruppe sind mehrere Fenster, die sich eine Kachel teilen, wie Tabs. Du gruppierst Fenster mit `Super + G`. Sobald du in einer Gruppe bist, wird jedes Fenster, das du startest, solange das aktiv ist, zur Gruppe gehören. Du kannst dich zwischen diesen gruppierten Fenstern mit `Super + Ctrl + Arrow Left/Right` bewegen oder mit `Super + Alt + 1/2/3/4`, um direkt zu gruppierten Fenstern in Reihenfolge zu gehen.

Du kannst ein Fenster mit `Super + Alt + G` aus der Gruppierung bewegen oder die ganze Gruppe zerlegen, indem du `Super + G` erneut drückst. Schließlich kannst du Fenster außerhalb der Gruppe mit `Super + Alt + Arrows` in sie hineinbewegen.

### Fenster herausspringen lassen

Du kannst ein Fenster mit `Super + O` aus seiner Arbeitsbereichszuweisung herausspringen lassen. Das wird es als ein schwebendes Fenster anheften, das dir folgt, auf welchen Arbeitsbereich du auch gehst. Großartig für Videoplayer und dergleichen.

![Der Activity Monitor herausgesprungen und über zwei gekachelten Fenstern schwebend](images/navigation-popped-window.webp)

### Scratchpad-Arbeitsbereich

Es gibt einen speziellen Scratchpad-Arbeitsbereich in voller Größe, der sich über den Arbeitsbereich legt, auf dem du gerade bist. Du greifst mit `Super + S` auf das zu, was auf ihm ist, und du platzierst Fenster mit `Super + Alt + S` dort.

Er funktioniert gut für Steuerungen oder ein Terminal, mit dem du schnell interagieren willst, ohne den aktuellen Arbeitsbereich zu verlassen.

### Quake-Konsole

Schließlich gibt es eine Quake-Konsole in halber Höhe, die über den Arbeitsbereich herunterklappt, auf dem du gerade bist. Schalte sie mit `Super + the key above Tab` um (Grave auf US-Layouts), und platziere ein Fenster mit `Super + Shift + the key above Tab` dort.

Beim ersten Mal, wenn sie sich öffnet, startet sie deinen Standard-[Agent](32-ai.md) oder bittet dich, einen zu wählen, wenn du noch keinen gewählt hast. Solange die Konsole ein einzelnes Fenster enthält, klappt sie als ein zentriertes Panel herunter, statt sich über den Bildschirm zu spannen. Leg eine zweite App auf sie und sie geht zur vollen Breite zurück, damit die beiden Platz haben, nebeneinander zu sitzen.

Um ein Fenster entweder vom Scratchpad oder von der Konsole wegzubewegen, sende es direkt auf einen anderen Arbeitsbereich mit etwas wie `Super + Shift + 1`.

### Man muss sich erst daran gewöhnen!

Es dauert eine Weile, sich daran zu gewöhnen, deinen Desktop so zu navigieren, aber sobald du es tust, wird es schwer sein, zu einem traditionellen mausgetriebenen Desktop-Erlebnis zurückzugehen!
