# Desktop-Apps

Das sind die grafischen Apps, die bei Omarchy dabei sind, für die Dinge, die du lieber nicht in einem Terminal erledigst. Die meisten startest du aus dem Omarchy-Menü (`Super + Space`, dann tippst du den Namen ein), und die, die du täglich benutzt, haben eine eigene Tastenkombination. Browser haben [ihr eigenes Kapitel](18-browsers.md), genauso wie [Web-Apps](19-web-apps.md) und [Terminal-Apps](29-tuis.md).

## Dateien und Datenträger

### Files

Files (Folio) ist der grafische Dateimanager. `Super + Shift + F` öffnet ihn, und `Super + Shift + Alt + F` öffnet ihn in dem Verzeichnis, in dem dein Terminal gerade ist, was dir eine Menge Klicks erspart. Mit `Ctrl + L` kannst du einen Pfad eintippen, und wenn du bei einer beliebigen Datei `Space` drückst, siehst du sie in voller Größe als Vorschau, ohne sie zu öffnen.

![Files zeigt den Ordner Pictures in Spalten mit einer Vorschau und Details des ausgewählten Bildes](images/guis-folio.webp)

Steck einen USB-Stick oder eine SD-Karte ein und sie wird automatisch eingehängt, sodass sie einfach in der Seitenleiste auftaucht. Für alles Aufwändigere — ein Laufwerk formatieren, die SMART-Gesundheit prüfen, Partitionen erstellen — startest du _Disks_ aus dem Omarchy-Menü (`Super + Space`). SMART ist der Gesundheitsbericht des Laufwerks selbst.

Ein verschlüsseltes Laufwerk fragt beim Einstecken nach seinem Passwort. Damit sich eines von selbst entsperrt:

1. Füge ihm mit `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` eine Schlüsseldatei hinzu.
2. Finde die UUID der verschlüsselten Partition mit `lsblk -dno UUID /dev/sdX1`.
3. Lege die Schlüsseldatei unter `~/.config/omarchy/drive-keys/<UUID>` ab, nur für dich lesbar (`chmod 600`).

Fehlt diese Schlüsseldatei oder wird sie abgelehnt, wirst du wie üblich nach dem Passwort gefragt.

Ein Doppelklick folgt sinnvollen Standardwerten: Bilder, Videos und Musik öffnen sich in Omaview, PDFs in Document Viewer, Markdown in Omawrite und reiner Text in deinem Editor, Plain, sofern du unter _Setup > Defaults > Editor_ keinen anderen auswählst.

#### Andere Computer, Netzwerkfreigaben und Telefone

Rechner in deinem [Tailscale](36-networking.md#tailscale)-Netzwerk tauchen von selbst in der Seitenleiste von Files auf und öffnen sich über SFTP. Das ist der einfachste Weg, deine eigenen Computer zu erreichen.

Für eine Windows-Freigabe oder ein NAS brauchst du zuerst einen Befehl in einem Terminal. Omarchy bringt mit, was zum Einhängen nötig ist, aber Files hat dafür keinen Button:

```
gio mount smb://nas.local/photos
```

Es fragt nach einem Benutzernamen und Passwort, falls die Freigabe sie verlangt. Die Freigabe erscheint dann als Ordner unter `/run/user/$UID/gvfs/`, den du in Files öffnen kannst, indem du `Ctrl + L` drückst und diesen Pfad eintippst, und den du mit `Ctrl + P` anheftest, sodass es beim nächsten Mal ein Klick ist. NFS funktioniert genauso mit `nfs://server/path`. `gio mount -u smb://nas.local/photos` trennt sie wieder.

Ein Android-Telefon funktioniert genauso über ein USB-Kabel. Stelle das Telefon auf _File transfer_, wenn es fragt, wofür das Kabel ist, führe dann `gio mount -li` aus, um seine Adresse zu sehen (sie beginnt mit `mtp://`), hänge diese mit `gio mount` ein, und sein Speicher erscheint im selben Ordner.

iPhones werden über ein Kabel nicht unterstützt. Nutze stattdessen [LocalSend](#localsend), das mit jedem Telefon im selben Wi-Fi funktioniert und überhaupt kein Kabel braucht.

#### Eine Datei in einer anderen App öffnen

Um eine Datei in etwas anderem als der Standard-App zu öffnen, klicke in Files mit der rechten Maustaste darauf (oder drücke `Alt + Enter`) und wähle aus, sie mit einer anderen App zu öffnen.

Deinen Browser, dein Terminal und deinen Editor wählst du unter _Setup > Defaults_ im Omarchy-Menü aus, und jede App folgt dieser Auswahl.

Für jede andere Art von Datei änderst du den Standard über ein Terminal. Angenommen, du willst, dass PDFs in Chrome statt in Document Viewer geöffnet werden:

1. Frage, um welche Art von Datei es sich handelt: `xdg-mime query filetype ~/Documents/report.pdf` antwortet mit `application/pdf`.
2. Finde den Namen der App: `ls /usr/share/applications ~/.local/share/applications` listet jede App als `.desktop`-Datei auf, und die von Chrome ist `google-chrome.desktop`.
3. Füge beides zusammen: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` zeigt, was gerade eingestellt ist.

### Disktree

Wenn das Laufwerk voll läuft und du keine Ahnung hast, was es auffrisst, starte [Disktree](https://github.com/tobi/disktree) aus dem Omarchy-Menü (`Super + Space`). Es zeigt eine grafische Treemap deines Home-Verzeichnisses. Größere Blöcke nehmen mehr Platz ein; gehe mit Tastatur oder Maus in Verzeichnisse hinein, markiere, was weg soll, und überprüfe deine Auswahl, bevor du irgendetwas entfernst. Führe `disktree --disk` aus, um die ganze Festplatte zu scannen.

## Schreiben und Büro

### Plain

[Plain](https://github.com/omacom/plain) ist Omarchys eigener denkbar einfacher Texteditor für Konfigurationsdateien, mit normalen Tasten wie `Ctrl + S`, `Ctrl + Z` und `Ctrl + F`. Er ist der Standardeditor bei Neuinstallationen, also öffnet er Konfigurations- und Textdateien, sofern du unter _Setup > Defaults > Editor_ keinen anderen auswählst.

![Plain bearbeitet eine Lua-Konfigurationsdatei mit einer Dateiliste in der Seitenleiste](images/guis-plain.webp)

Du startest Plain mit `Super + Shift + N` oder als _Text Editor_ über das Omarchy-Menü (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) ist Omarchys eigene denkbar einfache Markdown-Schreib-App. Keine Vaults, keine Plugins, nur du und die Worte.

Du startest Omawrite mit `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) ist eine kostenlose und stark erweiterbare Notiz-App, die einfache Markdown-Dateien zur Speicherung verwendet.

Obsidian ist für alle Zwecke kostenlos, einschließlich privater, kommerzieller und gemeinnütziger Nutzung. Es bietet außerdem ein [kommerzielles Add-on zur Synchronisierung](https://obsidian.md/sync) mit mobilen Apps auf iOS und Android (siehe [Preise](https://obsidian.md/pricing)).

Du startest Obsidian mit `Super + Shift + O`. Damit es deinem Omarchy-Theme folgt, wählst du das Omarchy-Theme in der App über _Appearance > Themes_ aus.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) ist ein komplettes Office-Paket mit Textverarbeitung, Tabellenkalkulation, Präsentationen, Zeichenprogramm und mehr. Es ist mit Dateien aus Microsoft Office kompatibel, also ist das eine großartige Möglichkeit, diese Word-Dokumente öffnen zu können.

Du startest LibreOffice über das Omarchy-Menü (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) ist Omarchys eigene Präsentations-App. Deine Präsentation ist eine einzelne Markdown-Datei mit ihren Bildern und Videos daneben: Schreibe jede Folie unter einer Live-Vorschau, ziehe Folien in die richtige Reihenfolge, präsentiere dann im Vollbild oder exportiere nach PDF und PowerPoint. Es übernimmt sogar dein Omarchy-Theme.

![Hype bearbeitet eine Folie, mit Folien-Miniaturen auf der linken Seite und dem Markdown der Folie unter der Vorschau](images/guis-hype.webp)

Du startest Hype über das Omarchy-Menü (`Super + Space`). Drücke `?` darin, um alle Tastenkombinationen zu sehen.

### Signed

[Signed](https://github.com/omacom/signed) ist Omarchys eigene Möglichkeit, PDFs zu signieren und auszufüllen. Platziere deine gespeicherte Signatur, Text und das heutige Datum irgendwo auf einer Seite und speichere dann eine signierte Kopie neben dem Original. Siehe [PDFs ausfüllen](21-filling-out-pdfs.md), wie das geht.

![Signed mit einem Mietvertrag, der mit Daten und einer Unterschrift ausgefüllt ist](images/guis-signed.webp)

Du startest Signed über das Omarchy-Menü (`Super + Space`) oder öffnest ein PDF aus dem Dateimanager damit.

## Bilder, Video und Musik

### Omaview

[Omaview](https://github.com/omacom/omaview) ist Omarchys eigener Bildbetrachter und Medienplayer: ein Fenster für deine Fotos, Videos und Musik. Öffne ein Foto und die Pfeiltasten blättern durch den Rest seines Ordners, `N` und `P` tun das für alles, und `Ctrl + M` zeigt den ganzen Ordner als Raster. Es zeigt auch HEIC-, AVIF- und JPEG XL-Fotos und macht bei allem Langen dort weiter, wo du aufgehört hast.

![Omaview zeigt einen Ordner mit Bildern als Raster aus Miniaturen](images/guis-omaview.webp)

Drücke `F` für Vollbild, `E`, um ein Bild in Omasnap zu bearbeiten oder ein Video in Omacut zuzuschneiden, `Ctrl + P`, um ein Bild zu drucken, und `Delete`, um eine Datei in den Trash zu verschieben (`Ctrl + Z` holt sie zurück). Drücke `?` darin, um alle Tastenkombinationen zu sehen.

Du startest Omaview als _Media Viewer_ über das Omarchy-Menü (`Super + Space`) oder doppelklickst einfach auf ein Bild, ein Video oder einen Song im Dateimanager.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) ist Omarchys eigene App zum Zuschneiden von Videos. Wenn du nur Anfang und Ende eines Clips abschneiden musst, schlägt das, einen kompletten Video-Editor zu starten.

Du startest Omacut über das Omarchy-Menü (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) ist Omarchys eigener Webcam-Recorder. Wähle deine Kamera und dein Mikrofon einmal aus, drücke dann `Space`, um aufzunehmen, und noch einmal, um dieselbe Aufnahme zu pausieren und fortzusetzen. Es nimmt immer mit der höchsten Auflösung deiner Kamera auf, mit einer Live-Mikrofonanzeige, sodass du deine Pegel prüfen kannst, bevor du startest.

Beende die Aufnahme und sie öffnet sich sofort in einem eingebauten Editor. Doppelklicke auf einen Clip, um ihn zu teilen, ziehe an den Griffen, um jedes Stück zuzuschneiden, und entferne die Teile, die du nicht willst. Speichere ihn dann als MP4. Deine Originalaufnahme bleibt erhalten, bis du sie verwirfst, sodass du jederzeit zurückkommen und sie anders schneiden kannst.

Du startest Monologue über das Omarchy-Menü (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) erstellt Bilder, Videoclips und Songs auf deiner eigenen Maschine mit Omarchys [lokalen Modellen](32-ai.md#local-models). Beschreibe ein Bild und sieh zu, wie es erscheint, und ändere es dann, indem du sagst, was sich ändern soll.

![Fantasi zeigt ein generiertes Bild mit früheren Ergebnissen an der Seite](images/guis-fantasi.webp)

Du startest Fantasi über das Omarchy-Menü (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) spielt endlose Musik in dem Genre, das du auswählst, erstellt auf deiner eigenen Maschine vom lokalen Musikmodell.

![Flowtunes spielt einen Lo-Fi-Titel mit einer Wellenform und Wiedergabesteuerungen](images/guis-flowtunes.webp)

Du startest Flowtunes über das Omarchy-Menü (`Super + Space`).

## Teilen und Nachrichten

### LocalSend

[LocalSend](https://localsend.org/) lässt dich Dateien an andere Geräte im selben Netzwerk senden, auf denen die App läuft, wie Apples AirDrop. Es ist aber plattformübergreifend, sodass du Dateien an Windows, macOS, Android, iOS und natürlich Linux senden und von dort empfangen kannst.

Du kannst das Share-Menü mit `Super + Ctrl + S` oder unter _Trigger > Share_ im Omarchy-Menü öffnen. Es bietet dir vier Optionen:

- **Clipboard** sendet alles, was du kopiert hast, als Textdatei. Großartig, um einen Link oder einen Ausschnitt auf dein Telefon zu bekommen, ohne dir selbst eine E-Mail zu schicken.
- **File** öffnet eine Dateiauswahl, in der du mehrere auf einmal auswählen kannst.
- **Folder** sendet ein ganzes Verzeichnis.
- **Receive** öffnet LocalSend selbst, damit ein anderes Gerät dir etwas senden kann.

Dasselbe funktioniert vom Terminal aus mit `omarchy share clipboard`, `omarchy share file [path]` und `omarchy share folder [path]`. Lässt du den Pfad weg, bekommst du die Auswahl.

Du kannst auch direkt aus dem Dateimanager senden: Klicke mit der rechten Maustaste auf eine beliebige Auswahl in Files und teile sie mit LocalSend.

Omarchys Firewall ist standardmäßig geschlossen, außer für den Port von LocalSend, sodass das bei einer frischen Installation sofort funktioniert. Siehe [Sicherheit](49-security.md).

### Signal

[Signal](https://signal.org/) ist der Pionier der Ende-zu-Ende-verschlüsselten Nachrichten und eine großartige Kommunikationsoption für jeden, der lieber nicht über einen der großen Tech-Konzerne gehen möchte.

Du startest Signal mit `Super + Shift + G`. Es ist nicht Teil der Basisinstallation, sodass Omarchy dir beim ersten Drücken dieser Kombination anbieten wird, es für dich zu installieren (es steht auch unter _Install > Service_ im Omarchy-Menü).

## Dienstprogramme und Spiele

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) ist Omarchys eigener Taschenrechner, der sich in einem schwebenden Fenster öffnet.

Du startest Omacalc mit `Super + Shift + Q` (oder der Taschenrechner-Taste, falls deine Tastatur eine hat).

### Aether

[Aether](https://github.com/bjarneo/aether) ist eine Theme-App, die Farben aus einem Hintergrundbild extrahieren und sie in ein komplettes, zusammenhängendes Theme verwandeln kann. Es ist der einfachste Weg, [dein eigenes Theme zu erstellen](43-making-your-own-theme.md).

Du startest Aether über das Omarchy-Menü (`Super + Space`).

### Game Vibes

Game Vibes im Omarchy-Menü (`Super + Space`) ist der Ort, an dem Omarchys kleine Spiele leben. Jedes ist eine einzelne Webseite, die deinem Theme folgt:

![Der Game Vibes-Launcher mit ausgewähltem Cards und weiteren Spielen rechts](images/guis-game-vibes.webp)

- **Checkmate** ist ein 3D-Schachspiel gegen einen Freund oder den eingebauten Gegner.
- **Cards** ist Klondike-Solitaire.
- **Death Wish** ist ein pixelgenauer Platformer mit zehn Räumen voller Stacheln und Sägen.
- **Neon Swarm** ist ein Arcade-Shooter.

Game Vibes öffnet sich im Vollbild: `Super + F` macht es zu einem Fenster, und `Super + W` schließt es.

| Taste | Funktion |
| --- | --- |
| Pfeile und `Return` | Ein Spiel auswählen |
| `Esc` vom Titelbildschirm eines Spiels, oder `Q`, während es pausiert ist | Zur Liste zurückkehren |
| `N` in der Liste | Ein neues Spiel mit deinem [Agenten](32-ai.md) starten |
| `T` in der Liste | Das Theme des Launchers wechseln: Cracktro, Synthwave, Arcade oder Terminal |
| `V` bei einem Spiel | Es mit dem Agenten-Chat daneben öffnen und live daran weiterarbeiten |

Die Spiele, die du mit einem Agenten erstellst, tauchen auch hier auf: Wähle im Agenten-Panel _Vibe Studios > Game_ und beschreibe eines, oder nenne ein Spiel, das bereits in Game Vibes ist, um weiter daran zu arbeiten. Der Agent kopiert es nach `~/Games/vibes`, wo es dir gehört und du es ändern kannst, und öffnet es, wenn er fertig ist. Du kannst diese Kopie selbst mit `omarchy games vibes copy <game>` erstellen.

Ein Spiel, das jemand anderes teilt, lässt sich wie ein Theme installieren: Wähle _Install > Gaming > Game Vibes_ und füge seine Git-Adresse ein, oder führe `omarchy games vibes install <git-repo-url>` aus. _Remove > Gaming_ entfernt eines wieder, und _Update > Game Vibes Games_ holt neue Versionen. Spiele verwenden die Kopie von three.js, die bei Omarchy dabei ist, sodass sie ohne Verbindung funktionieren.
