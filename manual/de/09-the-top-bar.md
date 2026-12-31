# Die obere Leiste

Die Leiste am oberen Rand deines Bildschirms ist die obere Leiste. Sie zeigt deine Workspaces, die Uhr und den Status von Ton, Netzwerk, Akku und dem Rest, und jedes Symbol darauf öffnet ein Panel, in dem du diese Dinge änderst. Es ist der eine Teil des Desktops, der immer auf dem Bildschirm ist, also lohnt es sich zu wissen, was all diese kleinen Glyphen tun.

Die obere Leiste ist Teil der Omarchy-Shell, des einen Programms, das auch das Menü, die Benachrichtigungen, die Popups für Lautstärke und Helligkeit und den Sperrbildschirm zeichnet. Darum passt sie thematisch perfekt zu allem anderen und darum öffnet sich ein Panel sofort, statt eine neue App zu starten.

## Was standardmäßig darauf ist

Die obere Leiste hat drei Bereiche:

- **Links:** das Omarchy-Logo (das das Omarchy-Menü öffnet) und die Workspace-Indikatoren.
- **Mitte:** die Status-[Indikatoren](#indicators), die Uhr, Elsewhen (eine Weltuhr), das Wetter und ein Omarchy-Update-Abzeichen.
- **Rechts:** die Systemablage (Symbole von laufenden Apps), das Tastaturlayout, Agents, Bluetooth, Audio, Netzwerk, Anzeige und Stromversorgung.

![Die linke Seite der oberen Leiste: das Omarchy-Logo und die Workspace-Nummern](images/top-bar-left.webp)
![Die Mitte der oberen Leiste: Statusindikatoren, die Uhr, die Weltuhr und das Wetter](images/top-bar-center.webp)

![Die rechte Seite der oberen Leiste: die Ablage, dann Agents, Bluetooth, Audio, Anzeige, Netzwerk und Stromversorgung](images/top-bar-right.webp)

Ein paar davon tauchen nur auf, wenn sie etwas zu sagen haben:

- Das Tastaturlayout erscheint nur, wenn du mehr als ein Layout oder eine Eingabemethode konfiguriert hast.
- Das Update-Abzeichen erscheint nur, wenn ein Omarchy-Update wartet.
- Ein Kamera-Widget erscheint rechts, während deine Webcam in Verwendung ist, mit Gamma, Kontrast und Sättigung für ihr Bild.
- Ein Shure MV7+ Widget erscheint rechts, während dieses Mikrofon eingesteckt ist.

## Herumklicken

Fast jedes Widget tut etwas bei Links-, Rechts- und Mittelklick, und mehrere reagieren auf Scrollen. Das ist der Teil, den die Leute übersehen: In der rechten und der mittleren Taste versteckt sich viel von dem guten Zeug.

| Widget | Links | Rechts | Mitte / Scrollen |
| --- | --- | --- | --- |
| Menü | Omarchy-Menü | Neues Terminal | — |
| Workspaces | Diesen Workspace auf diesem Monitor fokussieren | — | Scrollen: nächster/vorheriger Workspace |
| Uhr | Kalender-Popup | Das Beschriftungsformat durchschalten | Mitte: Zeitzonen-Auswahl |
| Weltuhr | Weltuhr-Panel | Aktualisieren | Mitte: aktualisieren |
| Wetter | Vorhersage-Popup | Vollständiges Wetter als Benachrichtigung | Mitte: aktualisieren |
| Audio | Audio-Panel | Stummschalten | Mitte: Panel · Scrollen: Lautstärke |
| Mikrofon | Das Mikrofon stummschalten | — | Mitte: Audio-Panel · Scrollen: Eingabelautstärke |
| Netzwerk | Netzwerk-Panel | — | — |
| Bluetooth | Bluetooth-Panel | Den Funk umschalten | — |
| Anzeige | Anzeige-Panel | — | Scrollen: Helligkeit |
| Stromversorgung | Stromversorgungs-Panel | Die Akku-Prozentanzeige umschalten | — |
| Medien | Abspielen/pausieren | Cover-Art-Popup | Mitte: weiter · Scrollen: zurück/weiter |
| Agents | Agents-Panel | Deinen Agent starten | Mitte: Nutzung aktualisieren |
| Ablage | Darüberfahren, um die Schublade zu enthüllen | Rechtsklick auf das Chevron zum Verwalten | — |
| Omarchy-Update | Das Update ausführen | — | — |

Nicht alles in dieser Tabelle ist von Haus aus auf deiner oberen Leiste. Das Medien-Widget (was gerade läuft, mit durchlaufendem Titel und Künstler) und das Mikrofon-Widget sind beide eingebaut, aber standardmäßig aus. Füge sie hinzu, wenn du sie willst, wie unter [Die Leiste umordnen](#rearranging-the-bar) beschrieben.

## Die Panels

Ein Klick auf ein Symbol auf der oberen Leiste öffnet ein Panel, also ein richtiges Popup mit Schiebereglern, Listen und Tastaturnavigation statt eines Tooltips. Jedes hat auch ein Tastenkürzel, sodass du nie auf eine 16-Pixel-Glyphe zielen musst:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Das n-te Panel im rechten Bereich umschalten |

Bluetooth, Audio, Display und Power stehen auch im Omarchy-Menü unter _Setup > Hardware_, und Wi-Fi unter _Setup > Network_, jeweils solange ihr Symbol auf der Leiste ist.

Die Panels sind keine reinen Anzeigen. In ihnen tust du tatsächlich die Sache:

- **Audio** hat einen Master-Lautstärkeregler, eine Auswahl für das Ausgabegerät und einen Mixer pro App, sodass du diesen einen Browser-Tab herunterdrehen kannst, ohne alles andere anzufassen.
- **Network** sucht nach Wi-Fi, zeigt die Signalstärke, verbindet und lässt dich einen DNS-Anbieter auswählen.
- **Bluetooth** listet deine Geräte mit Verbinden/Trennen und Akkuständen. Ein neues Gerät zu koppeln steht unter [Ton und Bluetooth](#sound-and-bluetooth).
- **Power** zeigt Ladung, Größe und Gesundheit deines Akkus und wie viel Akku der letzte Schlaf verbraucht hat. Es zeichnet die letzten 24 Stunden Akkustand und Zeit am Netz auf (fahre über eine Stunde, um zu sehen, was sie verbraucht hat), neben deiner Bildschirm-An-Zeit. Es begrenzt auch das Laden, um den Akku zu schonen (mit einer einmaligen Vollladung auf 100% für Reisen), und wechselt Energieprofile (es merkt sich eine separate Wahl für Akku und AC).
- **Display** zeigt eine Anzeige auf einmal, mit ihrer Helligkeit, Textgröße, Skalierung, Auflösung und Bildwiederholrate. Mit mehr als einem Bildschirm zeigt eine Karte darunter alle in ihren relativen Größen: Ziehe einen neben einen anderen, um sie anzuordnen, klicke mit rechts auf einen, um ihn zu drehen, oder schalte das ganze Setup zwischen Extend und Mirror um. Mehr dazu unter [Monitore](34-monitors.md).
- **Clock** öffnet ein Monatsraster mit ISO-Wochennummern und Monatsschritten.
- **World clock** hält eine Zeile pro Stadt, mit ihrem Wetter und wie ihr Tag läuft. Die Suche findet Orte ebenso wie Zeitzonen, also ist Fort Lauderdale Fort Lauderdale und nicht New York. Wenn die Zeile oben die falsche Stadt nennt, klicke sie an und sage, wo du bist. Wähle einen Ort in einer anderen Zeitzone, und die Systemuhr zieht auch dorthin um, was praktisch ist, wenn du reist. Fahre über eine Stadt und klicke auf den Personen-Button, um zu sagen, wer dort lebt: einfache Namen oder `@` GitHub-Handles, um ihre Gesichter mitzubringen.

Jedes Panel nimmt ebenso die Tastatur wie die Maus: Die Pfeile bewegen, `Return` aktiviert, `Tab` geht zum benachbarten Panel weiter, und `Esc` schließt.

`Super + Ctrl + 1-9` zählt Panels im rechten Bereich von links nach rechts und überspringt die Ablage, da sie kein eigenes Panel hat. Also passt die Zahl zu dem Symbol, auf das du zeigen würdest.

### Tailscale und Dropbox

Zwei weitere Widgets erscheinen auf der oberen Leiste erst, wenn du den passenden Dienst aus _Install > Service_ installierst, und beide tun mehr, als nur Status zu melden. Zu den Diensten selbst siehe [kommerzielle Apps & Dienste](22-commercial-apps-services.md).

Das **Tailscale**-Panel verbindet und trennt dein Tailnet (das private Netzwerk, das Tailscale aus deinen Maschinen macht), wechselt zwischen Konten und wählt einen Exit Node, eine Maschine, durch die dein Internetverkehr austritt (deine eigenen Maschinen und Mullvad-Regionen tauchen beide in dieser Liste auf).

Es durchsucht auch deine Maschinen. Ist eine ausgewählt, sendet `s` Dateien an sie über Taildrop, den Dateitransfer von Tailscale, was der schnellste Weg ist, eine Datei auf dein Telefon oder einen anderen Laptop zu bewegen. `c` kopiert die IP der Maschine, `n` ihren Namen und `d` ihren vollständigen DNS-Namen. Auf jeder Maschinenzeile gibt es auch einen Senden-Button, wenn du lieber klickst. Dasselbe aus dem Terminal ist `omarchy tailscale send <machine> [file...]`. Mehr dazu unter [Netzwerk](36-networking.md).

Das **Dropbox**-Panel erledigt den Login, zeigt, wie viel Speicher du verbraucht hast, und listet zuletzt synchronisierte Dateien.

Das Entfernen eines der beiden Dienste nimmt sein Widget wieder von der oberen Leiste.

## Ton und Bluetooth

Zwei Panels decken alles ab, was du hörst und was dich hört: Audio auf `Super + Ctrl + A` und Bluetooth auf `Super + Ctrl + B`. Beide öffnen sich auch über ihre Symbole in der oberen Leiste.

### Bluetooth-Kopfhörer, -Lautsprecher, -Mäuse und -Tastaturen verbinden

1. Versetze das Gerät in den Kopplungsmodus. Das ist meist ein langes Drücken auf seine Power- oder Bluetooth-Taste, bis ein Licht blinkt.
2. Öffne das Bluetooth-Panel mit `Super + Ctrl + B`. Es sucht, sobald es sich öffnet. Wenn Bluetooth aus ist, schalte es zuerst im Panel ein.
3. Finde das Gerät unter _AVAILABLE_ und drücke _Pair_.

Das war's. Das Gerät rückt nach oben zu _CONNECTED_, und von da an verbindet es sich von selbst wieder, wenn es in der Nähe eingeschaltet wird. Während es weg ist, bleibt es im Panel unter _PAIRED_, wo du es von Hand _Connect_-en, _Disconnect_-en oder _Forget_-en kannst, um von vorn anzufangen.

Wenn nach dem Verbinden der Kopfhörer der Ton weiter aus dem Laptop kommt, wähle sie im Audio-Panel als Ausgang.

### Auswählen, wo Ton herauskommt und hineingeht

Das Audio-Panel hat drei Teile:

- _OUTPUT_ hat die Lautstärke und jeden Ort, an den Ton gehen kann: Laptop-Lautsprecher, Kopfhörer, einen Monitor über HDMI, einen Bluetooth-Lautsprecher. Klicke einen an, um alles dorthin zu senden, auch das, was schon läuft. AirPods mit Geräuschunterdrückung zeigen hier auch ihren Akku und drei Hörmodi: _Noiseless_ blendet die Welt aus, _Adaptive_ passt sich an sie an, und _Transparent_ lässt sie herein.
- _INPUT_ tut dasselbe für Mikrofone.
- _SOURCES_ listet jede App, die gerade Ton macht, mit einer eigenen Lautstärke, sodass du einen Browser-Tab oder ein Spiel herunterdrehen kannst, ohne den Rest anzufassen. Es taucht nur auf, während etwas läuft.

Auf der Tastatur tun die Lautstärke- und Stummschalttasten, was du erwartest, und `Alt` mit lauter oder leiser bewegt sich in feineren Schritten. `Shift + Mute` springt zum nächsten Ausgang, was der schnelle Weg ist, zwischen Lautsprechern und Kopfhörern zu wechseln. Die Mikrofon-Stummschalttaste schaltet das Mikrofon stumm.

### Aus dem Terminal

| Befehl | Was er tut |
| --- | --- |
| `omarchy bluetooth status` | Ob Bluetooth an ist und was verbunden ist |
| `omarchy bluetooth on`, `off`, `toggle` | Der Bluetooth-Funk, über Neustarts hinweg gemerkt |
| `omarchy bluetooth scan` | Nach Geräten in der Nähe suchen |
| `omarchy bluetooth pair "AirPods Pro"` | Ein Gerät koppeln, ihm vertrauen und es verbinden, per Name oder Adresse |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Dasselbe wie die Buttons des Panels |
| `omarchy audio output switch` | Zum nächsten Ausgang springen |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Lautstärke, oder `+1` und `-1` für feine Schritte |
| `omarchy audio input mute` | Das Mikrofon stummschalten oder die Stummschaltung aufheben |

Wenn Ton oder Bluetooth ganz aufhören zu funktionieren, siehe [Fehlerbehebung](50-troubleshooting.md).

## Indikatoren

Das kleine Bündel in der Mitte ist das Indikatoren-Widget. Das sind Statusglyphen für Modi, die du eingeschaltet hast: Nicht stören, Nachtlicht, eine eingereihte [Erinnerung](13-reminders.md), eine aktive Bildschirmaufnahme und Wach bleiben, plus Warnungen, rot in den meisten Themes, während passwortloses sudo oder [passwortloser Login](49-security.md#passwordless-login) an ist. Sie leuchten auf, wenn der Modus aktiv ist, und bleiben sonst aus dem Weg. Fahre knapp neben sie, wo die inaktiven sitzen würden, und jene blenden gedimmt ein, sodass du einen anklicken kannst, um ihn einzuschalten, ohne sein Tastenkürzel zu kennen. Ein Klick auf einen aktiven schaltet ihn wieder aus. Einer mehr zeigt nur Status: Eine Remote-Sitzung leuchtet rot, während sich jemand über gliff mit dieser Maschine verbunden hat. Die Modi selbst stehen in [Schalter](16-toggles-idle-screensaver.md).

Während [Omarchy Dictation](15-text-extraction-dictation.md) zuhört, erscheint ein Mikrofon in der Leiste. Klicke es, um die Aufnahme zu stoppen und den Text einzufügen.

Wenn sie dir lieber immer sichtbar wären, setze `alwaysShow` auf `true` beim Eintrag `omarchy.indicators` in [der Konfigurationsdatei](#the-config-file). Und wenn dich nur einige davon interessieren, liste die gewünschten in `items` auf: `["Dnd", "Reminder", "NightLight"]`. Du kannst mehr als ein Indikatoren-Widget haben, sodass verschiedene Bereiche verschiedene Teilmengen zeigen können.

## Die Leiste umordnen

Du musst keine Konfigurationsdatei öffnen, um Dinge zu verschieben. Du tust es mit der Maus:

- **Die Leiste verschieben.** Schnappe dir eine leere Stelle der Leiste um die Mitte herum und ziehe sie zu einem anderen Bildschirmrand, und die Leiste zieht dorthin um. Links, rechts, oben oder unten funktionieren alle, und jedes Widget passt sich an (vertikale Leisten fallen auf kompakte Nur-Symbol-Formen zurück). Ein Klicken-und-Halten startet denselben Ziehvorgang.
- **Ihren Hintergrund ändern.** Doppelklicke mit links auf dieselbe leere Stelle, um den Hintergrund der Leiste von klar über glasig zu undurchsichtig durchzuschalten.
- **Ein Widget verschieben.** Ziehe ein beliebiges Widget, um es umzuordnen oder in einen anderen Bereich zu werfen. Die anderen Widgets rutschen auseinander, um Platz zu machen, wo es landen wird.

Die Mitte der Leiste ist eine Box: Was darin ist, bleibt als eine Gruppe zentriert, und die Widgets auf beiden Seiten davon hängen an ihren Rändern. Während du ein Widget ziehst, zeigt sich die Box als Umriss, oder als Linie quer über die Leiste, wenn sie leer ist, und du kannst hinein oder daneben ablegen. Wenn ein Ablegen in der Box landen würde, wächst die Box, um das Widget aufzunehmen.

Ein Widget, das du in der Nähe, aber nicht immer im Blick haben willst, kann in die Schublade der Ablage: Ziehe es auf die Ablage, und die Schublade öffnet sich, um es aufzunehmen. Es sitzt dort nach den App-Symbolen, taucht auf, wann immer die Schublade es tut, und hält seine Schublade offen, während sein Panel oben ist. Ziehe es zurück auf die Leiste, um es zurückzulegen.

Wenn du lieber aus einem Menü wählst, hat _Appearance > Menu Bar_ die Position, und _Background_ wählt, wie die Leiste gezeichnet wird: _Opaque_, _Glassy_ (durchsichtig, mit verschwommenem Hintergrund) oder _Clear_.

Dieselben Dinge haben Befehle, was du für ein [Dotfiles](44-dotfiles.md)-Setup willst:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Um ein Widget ganz hinzuzufügen oder zu entfernen, nutze die Plugin-Befehle. `omarchy plugin list` druckt jedes Widget, das die Shell kennt, mit seiner ID, und dann:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Eine Taskleiste oder eine Menüleiste

Drei weitere Widgets sind eingebaut und standardmäßig aus, für eine Leiste, die funktioniert wie die auf dem Computer, von dem du kommst. Sie zeigen sich auf einer Leiste oben oder unten.

| Widget | Was es ist | Einschalten |
| --- | --- | --- |
| Fensterliste | Die Fenster des Workspaces nach Symbol und Titel. Klicke eins an, um es zu fokussieren, oder um das zu minimieren, in dem du gerade bist; Mittelklick schließt es | `omarchy plugin enable omarchy.window-list` |
| Menüleiste | Menüs für die App, in der du bist, und ihre Fenster, und eins für das System, wenn das Omarchy-Menü nicht auf der Leiste ist | `omarchy plugin enable omarchy.menu-bar` |
| Bildschirmtitel | Die Omarchy-Version und der freie Speicher | `omarchy plugin enable omarchy.screen-title` |

Die Fensterliste und die Menüleiste bringen auch minimierte Fenster zurück. Ohne beide kommt ein ausgeschaltetes Dock heraus, während ein Fenster minimiert ist.

Das Omarchy-Menü kann ein Wort neben seinem Logo tragen, etwa Start:

```bash
omarchy bar set omarchy.menu label Start
```

Das Menü öffnet sich in der Mitte des Bildschirms. Damit es stattdessen an seinem Button öffnet, wie ein Startmenü es tut:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Die Leiste ausblenden

`Super + Shift + Space` schaltet die Leiste aus und wieder ein. Panels und Tastenkürzel funktionieren weiter, du bekommst nur die Pixel zurück. Es steht auch im Menü unter _Appearance > Menu Bar > Hide_.

## Die Konfigurationsdatei

All das ist in `~/.config/omarchy/shell.json` gespeichert, unter dem Schlüssel `bar`. Hier ist eine gekürzte Version:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Jedes Widget ist ein Eintrag in einem der fünf Layout-Arrays, und seine Einstellungen sitzen inline an diesem Eintrag. Es gibt keine separate Einstellungsdatei und kein `config`-Unterobjekt. Das `format`, `formatAlt` (wohin Rechtsklick durchschaltet) und `verticalFormat` der Uhr leben alle direkt dort an `{ "id": "omarchy.clock" }`.

`center` ist die Box in der Mitte der Leiste: Alles darin wird als eine Gruppe auf dem Bildschirm zentriert. `centerBegin` und `centerEnd` hängen an beiden Seiten der Box, so bleibt die Uhr exakt in der Mitte, selbst wenn Wetter und Update-Abzeichen kommen und gehen. Lege mehr als ein Widget in `center`, und sie werden gemeinsam zentriert; lasse es leer, und `centerBegin` und `centerEnd` treffen sich in der Mitte der Leiste.

Eine Regel, die es wert ist, verinnerlicht zu werden: **Sobald du deine eigene `shell.json` hast, ist sie die, die zählt**. Bis du irgendetwas anpasst, liest die Shell Omarchys Standarddatei. In dem Moment, in dem du ein Widget ziehst, `omarchy bar` ausführst oder die Datei selbst bearbeitest, gehört sie dir. Omarchy mischt seine Standards nicht in deine Datei, also erscheinen neue Standard-Widgets in zukünftigen Omarchy-Veröffentlichungen nicht automatisch auf deiner Leiste. `omarchy bar defaults` legt das ausgelieferte Layout zurück, wann immer du eine saubere Ausgangslage willst.

Dieselbe Datei hält auch deine Ruhezustands-Zeiten auf der obersten Ebene, außerhalb des Schlüssels `bar`. Siehe [Ruhezustand](16-toggles-idle-screensaver.md#idle).
