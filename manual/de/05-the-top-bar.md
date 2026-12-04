# Die obere Leiste

Der Streifen am oberen Rand deines Bildschirms ist die Omarchy-Leiste. Sie ist keine drangeschraubte Statusleiste, sondern Teil der Omarchy-Shell, des einen, langlaufenden Quickshell-Prozesses, der auch das Menü, die Benachrichtigungen, die OSD-Popups und den Sperrbildschirm zeichnet. Deshalb passt ihr Theme perfekt zu allem anderen und deshalb öffnet sich ein Panel sofort, statt eine neue App zu starten.

Sie ist auch das eine Stück des Desktops, das immer auf dem Bildschirm ist, also lohnt es sich zu wissen, was all diese kleinen Glyphen tun.

## Was standardmäßig darauf ist

Die Leiste hat drei Bereiche. Links sitzen das Omarchy-Logo (der Menü-Starter) und die Arbeitsbereichsanzeigen. In der Mitte bekommst du die Statusindikatoren, die Uhr, Elsewhen (eine Weltuhr), das Wetter und ein Omarchy-Update-Badge. Rechts: der System-Tray, das Tastaturlayout (wenn mehr als ein Layout oder eine Eingabemethode konfiguriert ist), Agenten, Bluetooth, Audio, Netzwerk, Anzeige und Energie.

Einige davon tauchen nur auf, wenn sie etwas zu sagen haben. Das Tastaturlayout erscheint nur, wenn du mehr als ein Layout oder eine Eingabemethode konfiguriert hast. Das Update-Badge erscheint nur, wenn ein Omarchy-Update wartet. Zwei weitere Widgets sitzen rechts und tauchen nur auf, wenn sie zutreffen: ein Kamera-Widget, solange deine Webcam in Benutzung ist, mit Gamma, Kontrast und Sättigung für ihr Bild, und ein Shure MV7+-Widget, solange dieses Mikrofon eingesteckt ist.

## Herumklicken

Fast jedes Widget tut etwas bei Links-, Rechts- und Mittelklick, und etliche reagieren auf Scrollen. Das ist der Teil, den die Leute verpassen — auf der rechten und mittleren Taste versteckt sich viel vom guten Zeug.

| Widget | Links | Rechts | Mitte / Scrollen |
| --- | --- | --- | --- |
| Menü | Omarchy-Menü | Neues Terminal | — |
| Arbeitsbereiche | Diesen Arbeitsbereich auf diesem Monitor fokussieren | — | Scrollen: nächster/vorheriger Arbeitsbereich |
| Uhr | Kalender-Popup | Anzeigeformat durchschalten | Mitte: Zeitzonen-Auswahl |
| Weltuhr | Weltuhr-Panel | Aktualisieren | Mitte: aktualisieren |
| Wetter | Vorhersage-Popup | Vollständiges Wetter als Benachrichtigung | Mitte: aktualisieren |
| Audio | Audio-Panel | Stummschalten | Mitte: Panel · Scrollen: Lautstärke |
| Mikrofon | Mikrofon stummschalten | — | Mitte: Audio-Panel · Scrollen: Eingabelautstärke |
| Netzwerk | Netzwerk-Panel | — | — |
| Bluetooth | Bluetooth-Panel | Funk ein-/ausschalten | — |
| Anzeige | Anzeige-Panel | — | Scrollen: Helligkeit |
| Energie | Energie-Panel | Akku-Prozentanzeige ein-/ausschalten | — |
| Medien | Abspielen/Pausieren | Cover-Art-Popup | Mitte: nächster · Scrollen: vorheriger/nächster |
| Agenten | Agenten-Panel | Deinen Agenten starten | Mitte: Nutzung aktualisieren |
| Tray | Darüberfahren, um die Schublade einzublenden | Rechtsklick auf den Chevron zum Verwalten | — |
| Omarchy-Update | Update ausführen | — | — |

Nicht alles in dieser Tabelle ist von Haus aus auf deiner Leiste. Das Medien-Widget (MPRIS-Now-Playing, mit scrollendem Track und Künstler) und das Mikrofon-Widget sind beide eingebaut, aber standardmäßig aus — füge sie hinzu, wenn du sie willst, wie unten beschrieben.

## Die Panels

Ein Klick auf ein Leistensymbol öffnet ein Panel, das ein richtiges Popup mit Schiebereglern, Listen und Tastaturnavigation ist statt eines Tooltips. Jedes hat auch eine Tastenkombination, sodass du nie auf eine 16-Pixel-Glyphe zielen musst:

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

Die Panels sind keine Anzeigen zum Ablesen. Sie sind der Ort, an dem du die Sache tatsächlich tust:

- **Audio** hat einen Haupt-Lautstärkeregler, eine Auswahl für das Ausgabegerät und einen Mixer pro App, sodass du diesen einen Browser-Tab leiser drehen kannst, ohne alles andere anzufassen.
- **Netzwerk** sucht nach Wi-Fi, zeigt die Signalstärke, stellt Verbindungen her und lässt dich einen DNS-Anbieter auswählen.
- **Bluetooth** listet deine Geräte mit Verbinden/Trennen und Akkuständen auf.
- **Energie** zeigt Ladung, Größe und Zustand deines Akkus, stellt die letzten 24 Stunden Akkustand und Zeit am Strom in Diagrammen dar (fahre mit der Maus über eine Stunde, um zu sehen, was sie verbraucht hat) zusammen mit deiner Zeit mit eingeschaltetem Bildschirm, zeigt, wie viel Akku der letzte Ruhemodus verbraucht hat, begrenzt das Laden, um den Akku zu schonen (mit einmaligem Auffüllen auf 100 % für den Fall, dass du verreist), und wechselt Energieprofile (es merkt sich eine getrennte Auswahl für Akku und AC).
- **Anzeige** zeigt jeweils eine Anzeige, mit ihrer Helligkeit, Textgröße, Skalierung, Auflösung und Bildwiederholrate. Bei mehr als einem Bildschirm zeigt eine Karte darunter alle in ihren relativen Größen: Ziehe eine neben eine andere, um sie anzuordnen, klicke mit rechts auf eine, um sie zu drehen, oder wechsle die gesamte Anordnung zwischen Erweitern und Spiegeln. Siehe [Monitore](33-monitors.md) für die Geschichte im Detail.
- **Uhr** öffnet ein Monatsraster mit ISO-Wochennummern und Wechseln zwischen Monaten.
- **Weltuhr** hält eine Zeile pro Stadt, mit ihrem Wetter und wie ihr Tag gerade läuft. Die Suche findet Orte ebenso wie Zeitzonen, also ist Fort Lauderdale Fort Lauderdale und nicht New York. Wenn die Zeile oben die falsche Stadt nennt, klicke sie an und sage, wo du bist; wähle einen Ort in einer anderen Zeitzone, und die Systemuhr zieht dorthin mit um, was auf Reisen praktisch ist. Fahre mit der Maus über eine Stadt und klicke auf die Personen-Schaltfläche, um zu sagen, wer dort lebt — einfache Namen oder `@`-GitHub-Handles, um ihre Gesichter mitzubringen.

Jedes Panel nimmt sowohl die Tastatur als auch die Maus: Die Pfeiltasten bewegen, Return aktiviert, Tab springt zum benachbarten Panel, und Escape schließt.

`Super + Ctrl + 1-9` zählt die Panels im rechten Bereich von links nach rechts und überspringt dabei den Tray, da er kein eigenes Panel hat. So entspricht die Zahl dem Symbol, auf das du zeigen würdest.

### Tailscale und Dropbox

Zwei weitere Widgets erscheinen erst auf der Leiste, wenn du den passenden Dienst aus **Installieren → Dienst** installierst, und beide sind es wert, gekannt zu werden, weil sie mehr tun, als nur Status zu melden.

Das **Tailscale**-Panel verbindet und trennt das Tailnet, wechselt zwischen Konten und wählt einen Exit-Knoten (deine eigenen Rechner und Mullvad-Regionen tauchen beide in dieser Liste auf). Es durchsucht auch deine Rechner — und wenn einer ausgewählt ist, sendet `s` Dateien per Taildrop an ihn, was der schnellste Weg ist, eine Datei auf dein Telefon oder einen anderen Laptop zu bewegen. `c` kopiert die IP des Rechners, `n` seinen Namen und `d` seinen vollständigen DNS-Namen. Auf jeder Rechnerzeile gibt es auch eine Senden-Schaltfläche, falls du lieber klickst. Dasselbe aus dem Terminal ist `omarchy tailscale send <machine> [file...]`.

Das **Dropbox**-Panel verwaltet die Anmeldung, zeigt, wie viel Speicher du verbraucht hast, und listet kürzlich synchronisierte Dateien auf.

Entfernst du einen der beiden Dienste, verschwindet sein Widget wieder von der Leiste.

## Indikatoren

Die kleine Gruppe in der Mitte ist das Indikatoren-Widget. Das sind Status-Glyphen für Modi, die du eingeschaltet hast: Nicht stören, Nachtlicht, eine eingereihte [Erinnerung](09-reminders.md), eine aktive Bildschirmaufnahme und Wachbleiben, plus rote Warnungen, solange passwortloses sudo oder [passwortlose Anmeldung](48-security.md#passwordless-login) aktiv ist. Sie leuchten auf, wenn der Modus aktiv ist, und halten sich sonst aus dem Weg — fahre mit der Maus knapp daneben, dorthin, wo die inaktiven sitzen würden, um einen Blick auf sie zu werfen. Ein Klick auf einen Indikator schaltet diesen Modus um. Einer ist nur Status: Eine Remote-Sitzung leuchtet rot, solange jemand über gliff mit diesem Rechner verbunden ist.

Wenn du sie lieber immer sichtbar hättest, setze `alwaysShow` beim Widget auf `true`. Und wenn dich nur einige von ihnen interessieren, liste die gewünschten in `items` auf: `["Dnd", "Reminder", "NightLight"]`. Du kannst mehr als ein Indikatoren-Widget haben, sodass verschiedene Bereiche verschiedene Teilmengen zeigen können.

## Die Leiste neu anordnen

Die Leiste konfiguriert sich selbst. Du musst keine Konfigurationsdatei öffnen, um Dinge zu verschieben.

Greife eine leere Stelle der Leiste um die Mitte herum und ziehe sie zu einer anderen Bildschirmkante, und die Leiste wandert dorthin — links, rechts, oben oder unten funktionieren alle, und jedes Widget passt sich an (vertikale Leisten fallen auf kompakte Formen nur mit Symbolen zurück). Klicken und Halten startet denselben Ziehvorgang. Doppelklicke mit links auf dieselbe leere Stelle, um den Hintergrund der Leiste von durchsichtig über glasig bis undurchsichtig durchzuschalten. Und ziehe jedes Widget, um es neu anzuordnen oder in einen anderen Bereich zu werfen; die anderen Widgets rücken auseinander, um dort Platz zu machen, wo es landen wird.

Die Mitte der Leiste ist eine Box: Was darin ist, bleibt als eine Gruppe zentriert, und die Widgets zu beiden Seiten hängen an ihren Rändern. Während du ein Widget ziehst, zeigt sich die Box als Umriss oder als Linie quer über die Leiste, wenn sie leer ist, und du kannst hinein oder daneben ablegen. Wenn ein Ablegen in der Box landen würde, wächst die Box, um das Widget aufzunehmen.

Ein Widget, das du in der Nähe, aber nicht immer im Blick haben willst, kann in die Schublade des Trays: Ziehe es auf den Tray, und die Schublade öffnet sich, um es aufzunehmen. Es sitzt dort hinter den App-Symbolen, taucht immer dann auf, wenn die Schublade es tut, und hält seine Schublade offen, solange sein Panel oben ist. Ziehe es zurück auf die Leiste, um es zurückzulegen.

Wenn du lieber aus einem Menü wählst, hat **Darstellung → Menüleiste** die Position, und **Leistenhintergrund** wählt, wie die Leiste gezeichnet wird: **Undurchsichtige Leiste**, **Glasige Leiste** (durchsichtig, mit dem, was dahinter verschwommen ist) oder **Durchsichtige Leiste**.

Dieselben Dinge haben Befehle, und das ist es, was du für ein [dotfiles](31-dotfiles.md)-Setup willst:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Um ein Widget ganz hinzuzufügen oder zu entfernen, nutze die Plugin-Befehle. `omarchy plugin list` gibt jedes Widget aus, das die Shell kennt, mit seiner ID, und dann:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Die Leiste ausblenden

`Super + Shift + Space` schaltet die Leiste aus und wieder ein, ohne die Shell zu beenden — Panels und Tastenkombinationen funktionieren weiter, du bekommst nur die Pixel zurück. Es steht auch im Menü unter **Darstellung → Menüleiste → Leiste ausblenden**.

## Die Konfigurationsdatei

Alles wird in `~/.config/omarchy/shell.json` gespeichert, unter dem Schlüssel `bar`. Hier ist eine gekürzte Version:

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

Jedes Widget ist ein Eintrag in einem der fünf Layout-Arrays, und seine Einstellungen sitzen inline an diesem Eintrag — es gibt keine separate Einstellungsdatei und kein `config`-Unterobjekt. `format`, `formatAlt` (wohin ein Rechtsklick durchschaltet) und `verticalFormat` der Uhr leben alle direkt dort an `{ "id": "omarchy.clock" }`.

`center` ist die Box in der Mitte der Leiste: Alles darin wird als eine Gruppe auf dem Bildschirm zentriert. `centerBegin` und `centerEnd` hängen an beiden Seiten der Box, und so bleibt die Uhr genau in der Mitte, selbst wenn Wetter und Update-Badge kommen und gehen. Stecke mehr als ein Widget in `center`, und sie werden gemeinsam zentriert; lass es leer, und `centerBegin` und `centerEnd` treffen sich in der Mitte der Leiste.

Eine Regel, die es wert ist, verinnerlicht zu werden: **Sobald du deine eigene `shell.json` hast, ist sie maßgeblich**. Bis du irgendetwas anpasst, liest die Shell Omarchys Standarddatei. In dem Moment, in dem du ein Widget ziehst, `omarchy bar` ausführst oder die Datei selbst bearbeitest, gehört sie dir — es gibt kein tiefes Zusammenführen, also werden neue Standard-Widgets in zukünftigen Omarchy-Versionen nicht automatisch auf deiner Leiste auftauchen. `omarchy bar defaults` stellt das ausgelieferte Layout wieder her, wann immer du einen sauberen Neuanfang willst.

Dieselbe Datei hält auch deine Leerlauf-Zeiten auf oberster Ebene, außerhalb des Schlüssels `bar`: `idle.screensaver` und `idle.lock`, beide in Sekunden, seit du inaktiv wurdest. Also setzt der Standard-Bildschirmschoner bei 150 Sekunden ein und die Sperre bei 300.
