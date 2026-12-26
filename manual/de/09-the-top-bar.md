# Die obere Leiste

Der Streifen am oberen Bildschirmrand ist die obere Leiste. Sie zeigt deine Arbeitsbereiche, die Uhr und den Zustand von Ton, Netzwerk, Akku und dem Rest, und jedes Symbol darauf öffnet ein Panel, in dem du diese Dinge änderst. Sie ist der einzige Teil des Desktops, der immer auf dem Bildschirm ist, also lohnt es sich zu wissen, was all diese kleinen Glyphen tun.

Die obere Leiste ist Teil der Omarchy-Shell, des einzigen Programms, das auch das Menü, die Benachrichtigungen, die Popups für Lautstärke und Helligkeit und den Sperrbildschirm zeichnet. Deshalb passt sie thematisch perfekt zu allem anderen und deshalb öffnet sich ein Panel sofort, statt eine neue App zu starten.

## Was standardmäßig darauf ist

Die obere Leiste hat drei Bereiche:

- **Links:** das Omarchy-Logo (das das Omarchy-Menü öffnet) und die Arbeitsbereichsanzeigen.
- **Mitte:** die Status[indikatoren](#indicators), die Uhr, Elsewhen (eine Weltuhr), das Wetter und ein Omarchy-Update-Abzeichen.
- **Rechts:** der System-Tray (Symbole von laufenden Apps), das Tastaturlayout, Agenten, Bluetooth, Audio, Netzwerk, Anzeige und Energie.

![Die linke Seite der oberen Leiste: das Omarchy-Logo und die Arbeitsbereichsnummern](images/top-bar-left.webp)
![Die Mitte der oberen Leiste: Statusindikatoren, die Uhr, die Weltuhr und das Wetter](images/top-bar-center.webp)

![Die rechte Seite der oberen Leiste: der Tray, dann Agenten, Bluetooth, Audio, Anzeige, Netzwerk und Energie](images/top-bar-right.webp)

Ein paar davon tauchen nur auf, wenn sie etwas zu sagen haben:

- Das Tastaturlayout erscheint nur, wenn du mehr als ein Layout oder eine Eingabemethode konfiguriert hast.
- Das Update-Abzeichen erscheint nur, wenn ein Omarchy-Update wartet.
- Ein Kamera-Widget erscheint rechts, solange deine Webcam in Gebrauch ist, mit Gamma, Kontrast und Sättigung für ihr Bild.
- Ein Shure MV7+ Widget erscheint rechts, solange dieses Mikrofon eingesteckt ist.

## Herumklicken

Fast jedes Widget tut etwas bei Links-, Rechts- und Mittelklick, und mehrere reagieren auf Scrollen. Das ist der Teil, den die Leute übersehen: Unter der rechten und der mittleren Taste versteckt sich viel von dem guten Zeug.

| Widget | Links | Rechts | Mitte / Scrollen |
| --- | --- | --- | --- |
| Menü | Omarchy-Menü | Neues Terminal | — |
| Arbeitsbereiche | Diesen Arbeitsbereich auf diesem Monitor fokussieren | — | Scrollen: nächster/vorheriger Arbeitsbereich |
| Uhr | Kalender-Popup | Das Beschriftungsformat durchschalten | Mitte: Zeitzonenauswahl |
| Weltuhr | Weltuhr-Panel | Aktualisieren | Mitte: aktualisieren |
| Wetter | Vorhersage-Popup | Komplettes Wetter als Benachrichtigung | Mitte: aktualisieren |
| Audio | Audio-Panel | Stummschalten | Mitte: Panel · Scrollen: Lautstärke |
| Mikrofon | Mikrofon stummschalten | — | Mitte: Audio-Panel · Scrollen: Eingabelautstärke |
| Netzwerk | Netzwerk-Panel | — | — |
| Bluetooth | Bluetooth-Panel | Funk ein-/ausschalten | — |
| Anzeige | Anzeige-Panel | — | Scrollen: Helligkeit |
| Energie | Energie-Panel | Akkuprozente ein-/ausschalten | — |
| Medien | Wiedergabe/Pause | Cover-Art-Popup | Mitte: weiter · Scrollen: zurück/weiter |
| Agenten | Agenten-Panel | Deinen Agenten starten | Mitte: Nutzung aktualisieren |
| Tray | Darüberfahren, um die Schublade zu enthüllen | Rechts auf das Chevron zum Verwalten | — |
| Omarchy-Update | Das Update ausführen | — | — |

Nicht alles in dieser Tabelle ist von Haus aus auf deiner oberen Leiste. Das Medien-Widget (was gerade läuft, mit scrollendem Track und Künstler) und das Mikrofon-Widget sind beide eingebaut, aber standardmäßig aus. Füge sie hinzu, wenn du sie willst, wie unter [die Leiste neu anordnen](#rearranging-the-bar) beschrieben.

## Die Panels

Ein Symbol auf der oberen Leiste anzuklicken öffnet ein Panel, also ein richtiges Popup mit Schiebereglern, Listen und Tastaturnavigation statt eines Tooltips. Jedes hat auch einen Hotkey, sodass du nie auf eine 16-Pixel-Glyphe zielen musst:

| Hotkey | Panel |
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

Bluetooth, Audio, Anzeige und Energie sind auch im Omarchy-Menü unter _Setup > Hardware_, und Wi-Fi unter _Setup > Network_, jeweils solange ihr Symbol auf der Leiste ist.

Die Panels sind keine bloßen Anzeigen. In ihnen tust du tatsächlich das Ding:

- **Audio** hat einen Hauptlautstärkeregler, eine Ausgabegeräteauswahl und einen Mixer pro App, sodass du genau diesen einen Browser-Tab leiser machen kannst, ohne alles andere anzufassen.
- **Netzwerk** scannt nach Wi-Fi, zeigt Signalstärke, verbindet und lässt dich einen DNS-Anbieter wählen.
- **Bluetooth** listet deine Geräte mit Verbinden/Trennen und Akkuständen. Ein neues zu koppeln steht unter [Ton und Bluetooth](#sound-and-bluetooth).
- **Energie** zeigt Ladung, Größe und Gesundheit deines Akkus und wie viel Akku der letzte Ruhezustand verbraucht hat. Es stellt die letzten 24 Stunden von Akkustand und Zeit am Strom als Verlauf dar (fahre über eine Stunde, um zu sehen, was sie verbraucht hat), zusammen mit deiner Bildschirm-An-Zeit. Es begrenzt auch das Laden, um den Akku zu schonen (mit einer einmaligen Vollladung auf 100% für Reisen), und wechselt Energieprofile (es merkt sich eine separate Wahl für Akku und AC).
- **Anzeige** zeigt eine Anzeige auf einmal, mit ihrer Helligkeit, Textgröße, Skalierung, Auflösung und Bildwiederholrate. Mit mehr als einem Bildschirm zeigt eine Karte darunter alle in ihren relativen Größen: Ziehe einen neben einen anderen, um sie anzuordnen, rechtsklicke einen, um ihn zu drehen, oder schalte das ganze Setup zwischen Extend und Mirror um. Siehe [Monitore](34-monitors.md) für mehr.
- **Uhr** öffnet ein Monatsraster mit ISO-Wochennummern und Monatsschritten.
- **Weltuhr** führt eine Zeile pro Stadt, mit ihrem Wetter und wie ihr Tag so läuft. Die Suche findet Orte genauso wie Zeitzonen, also ist Fort Lauderdale Fort Lauderdale und nicht New York. Wenn die Zeile ganz oben die falsche Stadt nennt, klicke sie an und sage, wo du bist. Wähle irgendwo in einer anderen Zeitzone und die Systemuhr wandert auch dorthin, was auf Reisen praktisch ist. Fahre über eine Stadt und klicke auf die Personentaste, um zu sagen, wer dort lebt: schlichte Namen, oder `@` GitHub-Handles, um ihre Gesichter mitzubringen.

Jedes Panel nimmt genauso die Tastatur wie die Maus: Die Pfeile bewegen, `Return` aktiviert, `Tab` geht zum benachbarten Panel weiter, und `Esc` schließt.

`Super + Ctrl + 1-9` zählt Panels von links nach rechts im rechten Bereich und überspringt den Tray, da er kein eigenes Panel hat. Also entspricht die Nummer dem Symbol, auf das du zeigen würdest.

### Tailscale und Dropbox

Zwei weitere Widgets erscheinen auf der oberen Leiste erst, wenn du den passenden Dienst aus _Install > Service_ installierst, und beide tun mehr, als nur Status zu melden. Siehe [kommerzielle Apps & Dienste](22-commercial-apps-services.md) für die Dienste selbst.

Das **Tailscale**-Panel verbindet und trennt dein Tailnet (das private Netzwerk, das Tailscale aus deinen Maschinen macht), wechselt zwischen Accounts und wählt einen Exit Node, eine Maschine, durch die dein Internetverkehr herausgeht (deine eigenen Maschinen und Mullvad-Regionen tauchen beide in dieser Liste auf).

Es durchsucht auch deine Maschinen. Mit einer ausgewählten sendet `s` Dateien über Taildrop an sie, Tailscales Dateiübertragung, was die schnellste Art ist, eine Datei auf dein Telefon oder einen anderen Laptop zu bewegen. `c` kopiert die IP der Maschine, `n` ihren Namen und `d` ihren vollen DNS-Namen. Es gibt auch eine Sendetaste auf jeder Maschinenzeile, falls du lieber klickst. Das Gleiche vom Terminal aus ist `omarchy tailscale send <machine> [file...]`. Siehe [Netzwerk](36-networking.md) für mehr.

Das **Dropbox**-Panel erledigt den Login, zeigt, wie viel Speicher du verbraucht hast, und listet kürzlich synchronisierte Dateien.

Einen der beiden Dienste zu entfernen nimmt sein Widget wieder von der oberen Leiste.

## Ton und Bluetooth

Zwei Panels decken alles ab, was du hörst und was dich hört: Audio auf `Super + Ctrl + A` und Bluetooth auf `Super + Ctrl + B`. Beide öffnen sich auch von ihren Symbolen in der oberen Leiste.

### Bluetooth-Kopfhörer, -Lautsprecher, -Mäuse und -Tastaturen verbinden

1. Bringe das Gerät in den Pairing-Modus. Das ist meist ein langes Drücken auf seiner Power- oder Bluetooth-Taste, bis ein Licht blinkt.
2. Öffne das Bluetooth-Panel mit `Super + Ctrl + B`. Es scannt, sobald es sich öffnet. Wenn Bluetooth aus ist, schalte es zuerst im Panel ein.
3. Finde das Gerät unter _AVAILABLE_ und drücke _Pair_.

Das war's. Das Gerät wandert nach oben zu _CONNECTED_, und von da an verbindet es sich von selbst neu, wenn es in der Nähe eingeschaltet wird. Es bleibt im Panel unter _PAIRED_, solange es weg ist, wo du es von Hand _Connect_-en, _Disconnect_-en oder _Forget_-en kannst, um von vorn anzufangen.

Wenn der Ton nach dem Verbinden der Kopfhörer weiter aus dem Laptop kommt, wähle sie im Audio-Panel als Ausgabe.

### Auswählen, wo Ton herauskommt und hineingeht

Das Audio-Panel hat drei Teile:

- _OUTPUT_ hat die Lautstärke und jeden Ort, an den Ton gehen kann: Laptop-Lautsprecher, Kopfhörer, ein Monitor über HDMI, ein Bluetooth-Lautsprecher. Klicke einen an, um alles dorthin zu senden, auch das, was schon spielt. AirPods mit Geräuschunterdrückung zeigen hier auch ihren Akku und drei Hörmodi: _Noiseless_ schottet die Welt ab, _Adaptive_ passt sich an sie an, und _Transparent_ lässt sie hinein.
- _INPUT_ tut das Gleiche für Mikrofone.
- _SOURCES_ listet jede App, die gerade Ton macht, mit einer eigenen Lautstärke, sodass du einen Browser-Tab oder ein Spiel leiser machen kannst, ohne den Rest anzufassen. Es taucht nur auf, solange etwas spielt.

Auf der Tastatur tun die Lautstärke- und Stummschalttasten, was du erwarten würdest, und `Alt` mit Lautstärke hoch oder runter bewegt sich in feineren Schritten. `Shift + Mute` springt zur nächsten Ausgabe, was die schnelle Art ist, zwischen Lautsprechern und Kopfhörern zu wechseln. Die Mikrofon-Stummschalttaste schaltet das Mikrofon stumm.

### Vom Terminal aus

| Befehl | Was er tut |
| --- | --- |
| `omarchy bluetooth status` | Ob Bluetooth an ist und was verbunden ist |
| `omarchy bluetooth on`, `off`, `toggle` | Das Bluetooth-Funkgerät, über Neustarts hinweg gemerkt |
| `omarchy bluetooth scan` | Nach Geräten in der Nähe suchen |
| `omarchy bluetooth pair "AirPods Pro"` | Ein Gerät koppeln, ihm vertrauen und es verbinden, per Name oder Adresse |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Das Gleiche wie die Tasten im Panel |
| `omarchy audio output switch` | Zur nächsten Ausgabe springen |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Lautstärke, oder `+1` und `-1` für feine Schritte |
| `omarchy audio input mute` | Das Mikrofon stumm- oder laut schalten |

Wenn Ton oder Bluetooth ganz aufhört zu funktionieren, siehe [Fehlerbehebung](50-troubleshooting.md).

## Indikatoren

Der kleine Haufen in der Mitte ist das Indikatoren-Widget. Das sind Statusglyphen für Modi, die du eingeschaltet hast: Nicht stören, Nachtlicht, eine eingereihte [Erinnerung](13-reminders.md), eine aktive Bildschirmaufnahme und Wach bleiben, plus rote Warnungen, solange passwortloses sudo oder [passwortloser Login](49-security.md#passwordless-login) an ist. Sie leuchten, wenn der Modus aktiv ist, und bleiben sonst aus dem Weg. Fahre direkt neben sie, wo die inaktiven sitzen würden, und jene blenden gedimmt ein, sodass du einen anklicken kannst, um ihn einzuschalten, ohne seinen Hotkey zu kennen. Einen aktiven anzuklicken schaltet ihn wieder aus. Einer mehr ist nur Status: Eine Remote-Sitzung leuchtet rot, solange jemand über gliff mit dieser Maschine verbunden ist. Die Modi selbst stehen in [Schalter](16-toggles-idle-screensaver.md).

Wenn sie lieber immer sichtbar sein sollen, setze `alwaysShow` auf `true` beim Eintrag `omarchy.indicators` in [der Konfigurationsdatei](#the-config-file). Und wenn dich nur manche interessieren, liste die gewünschten in `items` auf: `["Dnd", "Reminder", "NightLight"]`. Du kannst mehr als ein Indikatoren-Widget haben, sodass verschiedene Bereiche verschiedene Teilmengen zeigen können.

## Die Leiste neu anordnen

Du musst keine Konfigurationsdatei öffnen, um Dinge zu verschieben. Du tust es mit der Maus:

- **Die Leiste verschieben.** Greife eine leere Stelle der Leiste um die Mitte herum und ziehe sie auf eine andere Bildschirmkante zu, und die Leiste wandert dorthin. Links, rechts, oben oder unten funktionieren alle, und jedes Widget passt sich an (vertikale Leisten fallen auf kompakte Nur-Symbol-Formen zurück). Ein Klicken-und-Halten startet den gleichen Zug.
- **Ihren Hintergrund ändern.** Doppel-Linksklicke dieselbe leere Stelle, um den Leistenhintergrund von durchsichtig über glasig zu undurchsichtig durchzuschalten.
- **Ein Widget verschieben.** Ziehe ein Widget, um es neu zu ordnen oder es in einen anderen Bereich zu werfen. Die anderen Widgets rutschen auseinander, um Platz zu machen, wo es landen wird.

Die Mitte der Leiste ist eine Box: Was in ihr ist, bleibt als eine Gruppe zentriert, und die Widgets auf beiden Seiten davon hängen an ihren Rändern. Während du ein Widget ziehst, zeigt sich die Box als Umriss, oder als Linie über die Leiste, wenn sie leer ist, und du kannst hinein oder daneben ablegen. Wenn ein Ablegen in der Box landen würde, wächst die Box, um das Widget aufzunehmen.

Ein Widget, das du in der Nähe haben, aber nicht immer sehen willst, kann in die Schublade des Trays: Ziehe es auf den Tray, und die Schublade öffnet sich, um es aufzunehmen. Es sitzt dort nach den App-Symbolen, taucht auf, wann immer die Schublade es tut, und hält seine Schublade offen, solange sein Panel oben ist. Ziehe es zurück hinaus auf die Leiste, um es zurückzulegen.

Wenn du lieber aus einem Menü wählst, hat _Appearance > Menu Bar_ die Position, und _Background_ wählt, wie die Leiste gezeichnet wird: _Opaque_, _Glassy_ (durchsichtig, mit verschwommenem Dahinter) oder _Clear_.

Die gleichen Dinge haben Befehle, was du für ein [Dotfiles](44-dotfiles.md)-Setup willst:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Um ein Widget ganz hinzuzufügen oder zu entfernen, benutze die Plugin-Befehle. `omarchy plugin list` druckt jedes Widget, das die Shell kennt, mit seiner id, und dann:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Die Leiste ausblenden

`Super + Shift + Space` schaltet die Leiste aus und wieder an. Panels und Hotkeys funktionieren weiter, du bekommst nur die Pixel zurück. Es ist auch im Menü unter _Appearance > Menu Bar > Hide_.

## Die Konfigurationsdatei

All das wird in `~/.config/omarchy/shell.json` gespeichert, unter dem Schlüssel `bar`. Hier ist eine gekürzte Version:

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

Jedes Widget ist ein Eintrag in einem der fünf Layout-Arrays, und seine Einstellungen sitzen inline auf diesem Eintrag. Es gibt keine separate Einstellungsdatei und kein `config`-Unterobjekt. Das `format`, `formatAlt` (wohin ein Rechtsklick durchschaltet) und `verticalFormat` der Uhr leben alle genau dort auf `{ "id": "omarchy.clock" }`.

`center` ist die Box in der Mitte der Leiste: Alles in ihr wird als eine Gruppe auf dem Bildschirm zentriert. `centerBegin` und `centerEnd` hängen an beiden Seiten der Box, was der Grund ist, warum die Uhr genau in der Mitte bleibt, selbst wenn Wetter und Update-Abzeichen kommen und gehen. Lege mehr als ein Widget in `center` und sie werden zusammen zentriert; lass ihn leer und `centerBegin` und `centerEnd` treffen sich in der Mitte der Leiste.

Eine Regel, die es wert ist, verinnerlicht zu werden: **Sobald du deine eigene `shell.json` hast, ist sie die, die zählt**. Bis du irgendetwas anpasst, liest die Shell Omarchys Standarddatei. In dem Moment, in dem du ein Widget ziehst, `omarchy bar` ausführst oder die Datei selbst bearbeitest, gehört sie dir. Omarchy führt seine Standards nicht in deine Datei zusammen, also tauchen neue Standard-Widgets in künftigen Omarchy-Versionen nicht automatisch auf deiner Leiste auf. `omarchy bar defaults` legt das mitgelieferte Layout zurück, wann immer du eine saubere Ausgangslage willst.

Dieselbe Datei hält auch deine Leerlaufzeiten auf der obersten Ebene, außerhalb des Schlüssels `bar`. Siehe [Leerlauf](16-toggles-idle-screensaver.md#idle).
