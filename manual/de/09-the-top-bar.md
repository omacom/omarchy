# Die obere Leiste

Der Streifen am oberen Rand deines Bildschirms ist die obere Leiste. Sie zeigt deine Arbeitsbereiche, die Uhr und den Status von Ton, Netzwerk, Akku und dem Rest, und jedes Symbol darauf öffnet ein Panel, in dem du diese Dinge änderst. Es ist der einzige Teil des Desktops, der immer auf dem Bildschirm ist, also lohnt es sich zu wissen, was all diese kleinen Glyphen tun.

Die obere Leiste ist Teil der Omarchy-Shell, des einzigen Programms, das auch das Menü, die Benachrichtigungen, die Popups für Lautstärke und Helligkeit und den Sperrbildschirm zeichnet. Deshalb passt sie thematisch perfekt zu allem anderen und deshalb öffnet sich ein Panel sofort, statt eine neue App zu starten.

## Was standardmäßig darauf ist

Die obere Leiste hat drei Bereiche:

- **Links:** das Omarchy-Logo (das das Omarchy-Menü öffnet) und die Arbeitsbereichsanzeigen.
- **Mitte:** die Status-[Indikatoren](#indicators), die Uhr, Elsewhen (eine Weltuhr), das Wetter und ein Omarchy-Update-Abzeichen.
- **Rechts:** die Systemablage (Symbole von laufenden Apps), das Tastaturlayout, Agenten, Bluetooth, Audio, Netzwerk, Anzeige und Energie.

![Die linke Seite der oberen Leiste: das Omarchy-Logo und die Arbeitsbereichsnummern](images/top-bar-left.webp)
![Die Mitte der oberen Leiste: Statusindikatoren, die Uhr, die Weltuhr und das Wetter](images/top-bar-center.webp)

![Die rechte Seite der oberen Leiste: die Ablage, dann Agenten, Bluetooth, Audio, Anzeige, Netzwerk und Energie](images/top-bar-right.webp)

Ein paar davon tauchen nur auf, wenn sie etwas zu sagen haben:

- Das Tastaturlayout erscheint nur, wenn du mehr als ein Layout oder eine Eingabemethode konfiguriert hast.
- Das Update-Abzeichen erscheint nur, wenn ein Omarchy-Update wartet.
- Ein Kamera-Widget erscheint rechts, während deine Webcam in Gebrauch ist, mit Gamma, Kontrast und Sättigung für ihr Bild.
- Ein Shure MV7+-Widget erscheint rechts, während dieses Mikrofon eingesteckt ist.

## Herumklicken

Fast jedes Widget tut etwas bei Links-, Rechts- und Mittelklick, und mehrere reagieren auf Scrollen. Das ist der Teil, den die Leute übersehen: Hinter der rechten und mittleren Taste versteckt sich viel von dem guten Zeug.

| Widget | Links | Rechts | Mitte / Scrollen |
| --- | --- | --- | --- |
| Menü | Omarchy-Menü | Neues Terminal | — |
| Arbeitsbereiche | Diesen Arbeitsbereich auf diesem Monitor fokussieren | — | Scrollen: nächster/vorheriger Arbeitsbereich |
| Uhr | Kalender-Popup | Beschriftungsformat durchwechseln | Mitte: Zeitzonen-Auswahl |
| Weltuhr | Weltuhr-Panel | Aktualisieren | Mitte: aktualisieren |
| Wetter | Vorhersage-Popup | Vollständiges Wetter als Benachrichtigung | Mitte: aktualisieren |
| Audio | Audio-Panel | Stummschalten | Mitte: Panel · Scrollen: Lautstärke |
| Mikrofon | Mikrofon stummschalten | — | Mitte: Audio-Panel · Scrollen: Eingabelautstärke |
| Netzwerk | Netzwerk-Panel | — | — |
| Bluetooth | Bluetooth-Panel | Funk ein-/ausschalten | — |
| Anzeige | Anzeige-Panel | — | Scrollen: Helligkeit |
| Energie | Energie-Panel | Akkuprozentsatz ein-/ausblenden | — |
| Medien | Abspielen/Pausieren | Cover-Art-Popup | Mitte: weiter · Scrollen: zurück/weiter |
| Agenten | Agenten-Panel | Deinen Agenten starten | Mitte: Nutzung aktualisieren |
| Ablage | Darüberfahren, um die Schublade zu zeigen | Rechtsklick auf den Chevron zum Verwalten | — |
| Omarchy-Update | Update ausführen | — | — |

Nicht alles in dieser Tabelle ist von Haus aus auf deiner oberen Leiste. Das Medien-Widget (was gerade läuft, mit scrollendem Titel und Künstler) und das Mikrofon-Widget sind beide eingebaut, aber standardmäßig aus. Füge sie hinzu, wenn du sie willst, wie unter [die Leiste neu anordnen](#rearranging-the-bar) beschrieben.

## Die Panels

Ein Klick auf ein Symbol auf der oberen Leiste öffnet ein Panel, also ein richtiges Popup mit Schiebereglern, Listen und Tastaturnavigation statt eines Tooltips. Jedes hat auch eine Tastenkombination, sodass du nie auf eine 16-Pixel-Glyphe zielen musst:

| Tastenkombination | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Netzwerk |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Anzeige |
| `Super + Ctrl + P` | Energie |
| `Super + Ctrl + Alt + D` | Kalender |
| `Super + Ctrl + Alt + E` | Weltuhr |
| `Super + Ctrl + X` | Agenten |
| `Super + Ctrl + 1-9` | Das n-te Panel im rechten Bereich umschalten |

Bluetooth, Audio, Anzeige und Energie sind auch im Omarchy-Menü unter _Einrichtung > Hardware_, und Wi-Fi unter _Einrichtung > Netzwerk_, jeweils solange ihr Symbol auf der Leiste ist.

Die Panels sind keine Anzeigen. In ihnen tust du tatsächlich die Sache:

- **Audio** hat einen Hauptlautstärkeregler, eine Auswahl für Ausgabegeräte und einen Mixer pro App, sodass du diesen einen Browser-Tab leiser machen kannst, ohne alles andere anzufassen.
- **Netzwerk** sucht nach Wi-Fi, zeigt die Signalstärke, verbindet und lässt dich einen DNS-Anbieter wählen.
- **Bluetooth** listet deine Geräte mit Verbinden/Trennen und Akkuständen. Ein neues Gerät zu koppeln wird unter [Ton und Bluetooth](#sound-and-bluetooth) behandelt.
- **Energie** zeigt Ladung, Größe und Gesundheit deines Akkus und wie viel Akku der letzte Schlaf verbraucht hat. Es stellt die letzten 24 Stunden Akkustand und Zeit am Strom dar (fahre über eine Stunde, um zu sehen, was sie verbraucht hat) zusammen mit deiner Bildschirm-An-Zeit. Es begrenzt auch das Laden, um den Akku zu schonen (mit einmaligem Aufladen auf 100% für den Fall, dass du reist), und wechselt Energieprofile (es merkt sich eine separate Auswahl für Akku und AC).
- **Anzeige** zeigt jeweils eine Anzeige mit ihrer Helligkeit, Textgröße, Skalierung, Auflösung und Bildwiederholrate. Bei mehr als einem Bildschirm zeigt eine Karte darunter alle in ihren relativen Größen: Ziehe einen neben einen anderen, um sie anzuordnen, klicke mit rechts auf einen, um ihn zu drehen, oder wechsle die ganze Anordnung zwischen Erweitern und Spiegeln. Siehe [Monitore](34-monitors.md) für mehr.
- **Uhr** öffnet ein Monatsraster mit ISO-Wochennummern und Monatsschritten.
- **Weltuhr** hält eine Zeile pro Stadt, mit ihrem Wetter und wie ihr Tag läuft. Die Suche findet Städte ebenso wie Zeitzonen, sodass Fort Lauderdale Fort Lauderdale ist und nicht New York. Wenn die Zeile oben die falsche Stadt nennt, klicke sie an und sage, wo du bist. Wähle einen Ort in einer anderen Zeitzone und die Systemuhr zieht dorthin um, was praktisch ist, wenn du reist. Fahre über eine Stadt und klicke auf die Personen-Schaltfläche, um zu sagen, wer dort lebt: einfache Namen oder `@` GitHub-Handles, um ihre Gesichter mitzubringen.

Jedes Panel nimmt ebenso die Tastatur wie die Maus: Die Pfeile bewegen, `Return` aktiviert, `Tab` geht zum benachbarten Panel weiter und `Esc` schließt.

`Super + Ctrl + 1-9` zählt Panels von links nach rechts im rechten Bereich und überspringt die Ablage, da sie kein eigenes Panel hat. Also entspricht die Zahl dem Symbol, auf das du zeigen würdest.

### Tailscale und Dropbox

Zwei weitere Widgets erscheinen auf der oberen Leiste nur, sobald du den passenden Dienst aus _Installieren > Dienst_ installierst, und beide tun mehr, als nur den Status zu melden. Siehe [kommerzielle Apps & Dienste](22-commercial-apps-services.md) für die Dienste selbst.

Das **Tailscale**-Panel verbindet und trennt dein Tailnet (das private Netzwerk, das Tailscale aus deinen Maschinen macht), wechselt zwischen Konten und wählt einen Exit-Knoten, eine Maschine, über die dein Internetverkehr austritt (deine eigenen Maschinen und Mullvad-Regionen tauchen beide in dieser Liste auf).

Es durchsucht auch deine Maschinen. Mit einer ausgewählten sendet `s` Dateien per Taildrop an sie, Tailscales Dateiübertragung, was der schnellste Weg ist, eine Datei auf dein Telefon oder einen anderen Laptop zu bewegen. `c` kopiert die IP der Maschine, `n` ihren Namen und `d` ihren vollständigen DNS-Namen. Auf jeder Maschinenzeile gibt es auch eine Senden-Schaltfläche, wenn du lieber klickst. Dasselbe aus dem Terminal ist `omarchy tailscale send <machine> [file...]`. Siehe [Vernetzung](36-networking.md) für mehr.

Das **Dropbox**-Panel kümmert sich um die Anmeldung, zeigt, wie viel Speicher du verbraucht hast, und listet kürzlich synchronisierte Dateien.

Entfernst du einen der beiden Dienste, verschwindet sein Widget wieder von der oberen Leiste.

## Ton und Bluetooth

Zwei Panels decken alles ab, was du hörst und was dich hört: Audio auf `Super + Ctrl + A` und Bluetooth auf `Super + Ctrl + B`. Beide öffnen sich auch über ihre Symbole auf der oberen Leiste.

### Bluetooth-Kopfhörer, -Lautsprecher, -Mäuse und -Tastaturen verbinden

1. Versetze das Gerät in den Kopplungsmodus. Das ist normalerweise ein langer Druck auf seine Ein-/Aus- oder Bluetooth-Taste, bis ein Licht blinkt.
2. Öffne das Bluetooth-Panel mit `Super + Ctrl + B`. Es sucht, sobald es sich öffnet. Wenn Bluetooth aus ist, schalte es zuerst im Panel ein.
3. Finde das Gerät unter _VERFÜGBAR_ und drücke _Koppeln_.

Das war's. Das Gerät wandert nach oben zu _VERBUNDEN_, und von da an verbindet es sich von selbst wieder, wenn es in der Nähe eingeschaltet wird. Es bleibt im Panel unter _GEKOPPELT_, während es weg ist, wo du es von Hand _Verbinden_, _Trennen_ oder _Vergessen_ kannst, um von vorn anzufangen.

Wenn der Ton weiter aus dem Laptop kommt, nachdem sich Kopfhörer verbunden haben, wähle sie als Ausgabe im Audio-Panel.

### Auswählen, wo Ton herauskommt und hineingeht

Das Audio-Panel hat drei Teile:

- _AUSGABE_ hat die Lautstärke und jeden Ort, an den Ton gehen kann: Laptop-Lautsprecher, Kopfhörer, ein Monitor über HDMI, ein Bluetooth-Lautsprecher. Klicke einen an, um alles dorthin zu senden, auch was schon läuft. AirPods mit Geräuschunterdrückung zeigen hier auch ihren Akku und drei Hörmodi: _Geräuschlos_ sperrt die Welt aus, _Adaptiv_ passt sich an sie an und _Transparent_ lässt sie herein.
- _EINGABE_ tut dasselbe für Mikrofone.
- _QUELLEN_ listet jede App, die gerade Ton macht, mit eigener Lautstärke, sodass du einen Browser-Tab oder ein Spiel leiser machen kannst, ohne den Rest anzufassen. Sie taucht nur auf, während etwas läuft.

Auf der Tastatur tun die Lautstärke- und Stummschalttasten, was du erwartest, und `Alt` mit Lauter oder Leiser bewegt sich in feineren Schritten. `Shift + Mute` springt zur nächsten Ausgabe, was der schnelle Weg ist, um zwischen Lautsprechern und Kopfhörern zu wechseln. Die Mikrofon-Stummschalttaste schaltet das Mikrofon stumm.

### Vom Terminal aus

| Befehl | Was er tut |
| --- | --- |
| `omarchy bluetooth status` | Ob Bluetooth an ist und was verbunden ist |
| `omarchy bluetooth on`, `off`, `toggle` | Das Bluetooth-Funkmodul, über Neustarts hinweg gemerkt |
| `omarchy bluetooth scan` | Nach Geräten in der Nähe suchen |
| `omarchy bluetooth pair "AirPods Pro"` | Ein Gerät koppeln, ihm vertrauen und es verbinden, nach Name oder Adresse |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Dasselbe wie die Schaltflächen des Panels |
| `omarchy audio output switch` | Zur nächsten Ausgabe springen |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Lautstärke, oder `+1` und `-1` für feine Schritte |
| `omarchy audio input mute` | Mikrofon stummschalten oder Stummschaltung aufheben |

Wenn Ton oder Bluetooth ganz aufhört zu funktionieren, siehe [Fehlerbehebung](50-troubleshooting.md).

## Indikatoren

Die kleine Gruppe in der Mitte ist das Indikatoren-Widget. Das sind Statusglyphen für Modi, die du eingeschaltet hast: Nicht stören, Nachtlicht, eine anstehende [Erinnerung](13-reminders.md), eine aktive Bildschirmaufnahme und Wach bleiben, plus rote Warnungen, während passwortloses sudo oder [passwortlose Anmeldung](49-security.md#passwordless-login) an ist. Sie leuchten auf, wenn der Modus aktiv ist, und halten sich sonst zurück. Fahre knapp neben sie, wo die inaktiven sitzen würden, und jene blenden gedimmt ein, sodass du eine anklicken kannst, um sie einzuschalten, ohne ihre Tastenkombination zu kennen. Ein Klick auf eine aktive schaltet sie wieder aus. Eine weitere ist nur Status: Eine Remote-Sitzung leuchtet rot, während jemand über gliff mit dieser Maschine verbunden ist. Die Modi selbst werden in [Schalter](16-toggles-idle-screensaver.md) behandelt.

Wenn du sie lieber immer sichtbar hättest, setze `alwaysShow` auf `true` beim Eintrag `omarchy.indicators` in [der Konfigurationsdatei](#the-config-file). Und wenn dich nur einige davon interessieren, liste die gewünschten in `items` auf: `["Dnd", "Reminder", "NightLight"]`. Du kannst mehr als ein Indikatoren-Widget haben, sodass verschiedene Bereiche verschiedene Teilmengen zeigen können.

## Die Leiste neu anordnen

Du musst keine Konfigurationsdatei öffnen, um Dinge zu verschieben. Du tust es mit der Maus:

- **Die Leiste verschieben.** Greife eine leere Stelle der Leiste um die Mitte herum und ziehe sie zu einer anderen Bildschirmkante, und die Leiste wandert dorthin. Links, rechts, oben oder unten funktionieren alle, und jedes Widget passt sich an (vertikale Leisten fallen auf kompakte Formen nur mit Symbolen zurück). Ein Klicken-und-Halten startet denselben Zug.
- **Ihren Hintergrund ändern.** Doppelklicke mit links auf dieselbe leere Stelle, um den Hintergrund der Leiste von transparent zu glasartig zu undurchsichtig durchzuwechseln.
- **Ein Widget verschieben.** Ziehe ein beliebiges Widget, um es neu anzuordnen oder in einen anderen Bereich zu werfen. Die anderen Widgets rutschen auseinander, um Platz zu machen, wo es landen wird.

Die Mitte der Leiste ist ein Kasten: Was darin ist, bleibt als eine Gruppe zentriert, und die Widgets zu beiden Seiten davon hängen an seinen Kanten. Während du ein Widget ziehst, zeigt sich der Kasten als Umriss oder als Linie quer über die Leiste, wenn er leer ist, und du kannst hinein oder daneben ablegen. Wenn ein Ablagevorgang im Kasten landen würde, wächst der Kasten, um das Widget aufzunehmen.

Ein Widget, das du in der Nähe haben willst, aber nicht immer im Blick, kann in die Schublade der Ablage: Ziehe es auf die Ablage, und die Schublade öffnet sich, um es aufzunehmen. Es sitzt dort hinter den App-Symbolen, taucht auf, wann immer die Schublade es tut, und hält seine Schublade offen, während sein Panel oben ist. Ziehe es zurück auf die Leiste, um es zurückzulegen.

Wenn du lieber aus einem Menü wählst, hat _Darstellung > Menüleiste_ die Position, und _Hintergrund_ wählt, wie die Leiste gezeichnet wird: _Undurchsichtig_, _Glasartig_ (durchsichtig, mit verschwommenem Hintergrund) oder _Transparent_.

Dieselben Dinge haben Befehle, was du für ein [dotfiles](44-dotfiles.md)-Setup willst:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Um ein Widget ganz hinzuzufügen oder zu entfernen, verwende die Plugin-Befehle. `omarchy plugin list` gibt jedes Widget aus, das die Shell kennt, mit seiner id, und dann:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Eine Taskleiste oder eine Menüleiste

Drei weitere Widgets sind eingebaut und standardmäßig aus, für eine Leiste, die wie die auf dem Computer funktioniert, von dem du kommst. Sie zeigen sich auf einer Leiste oben oder unten.

| Widget | Was es ist | Einschalten |
| --- | --- | --- |
| Fensterliste | Die Fenster des Arbeitsbereichs nach Symbol und Titel. Klicke eines an, um es zu fokussieren oder das zu minimieren, in dem du bist; Mittelklick schließt es | `omarchy plugin enable omarchy.window-list` |
| Menüleiste | Menüs für die App, in der du bist, und ihre Fenster, und eines für das System, wenn das Omarchy-Menü nicht auf der Leiste ist | `omarchy plugin enable omarchy.menu-bar` |
| Bildschirmtitel | Die Omarchy-Version und der freie Speicher | `omarchy plugin enable omarchy.screen-title` |

Die Fensterliste und die Menüleiste bringen auch minimierte Fenster zurück. Ohne beide kommt ein ausgeschaltetes Dock heraus, während ein Fenster minimiert ist.

Das Omarchy-Menü kann ein Wort neben seinem Logo tragen, wie Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Die Leiste ausblenden

`Super + Shift + Space` schaltet die Leiste aus und wieder ein. Panels und Tastenkombinationen funktionieren weiter, du bekommst nur die Pixel zurück. Es steht auch im Menü unter _Darstellung > Menüleiste > Ausblenden_.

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

Jedes Widget ist ein Eintrag in einem der fünf Layout-Arrays, und seine Einstellungen sitzen inline an diesem Eintrag. Es gibt keine separate Einstellungsdatei und kein `config`-Unterobjekt. Das `format`, `formatAlt` (wohin ein Rechtsklick durchwechselt) und `verticalFormat` der Uhr leben alle genau dort an `{ "id": "omarchy.clock" }`.

`center` ist der Kasten in der Mitte der Leiste: Alles darin ist als eine Gruppe auf dem Bildschirm zentriert. `centerBegin` und `centerEnd` hängen zu beiden Seiten des Kastens, wodurch die Uhr exakt in der Mitte bleibt, auch wenn Wetter und Update-Abzeichen kommen und gehen. Lege mehr als ein Widget in `center` und sie werden zusammen zentriert; lasse es leer und `centerBegin` und `centerEnd` treffen sich in der Mitte der Leiste.

Eine Regel, die es wert ist, verinnerlicht zu werden: **Sobald du deine eigene `shell.json` hast, ist sie die, die zählt**. Bis du irgendetwas anpasst, liest die Shell Omarchys Standarddatei. In dem Moment, in dem du ein Widget ziehst, `omarchy bar` ausführst oder die Datei selbst bearbeitest, gehört sie dir. Omarchy führt seine Standards nicht in deine Datei zusammen, sodass neue Standard-Widgets in zukünftigen Omarchy-Versionen nicht automatisch auf deiner Leiste erscheinen. `omarchy bar defaults` legt das ausgelieferte Layout zurück, wann immer du eine saubere Ausgangslage willst.

Dieselbe Datei hält auch deine Leerlaufzeiten auf oberster Ebene, außerhalb des Schlüssels `bar`. Siehe [Leerlauf](16-toggles-idle-screensaver.md#idle).
