# GUIs

## Files

Files (Folio) ist der grafische Dateimanager. `Super + Shift + F` öffnet ihn, und `Super + Shift + Alt + F` öffnet ihn in dem Verzeichnis, in dem dein Terminal gerade sitzt, was dir eine Menge Klicks spart. Mit `Ctrl + L` kannst du einen Pfad eintippen, und wenn du bei einer beliebigen Datei `Space` drückst, siehst du sie in voller Größe als Vorschau, ohne sie zu öffnen.

Stecke einen USB-Stick oder eine SD-Karte ein, und sie wird automatisch eingehängt, sodass sie einfach in der Seitenleiste auftaucht. Für alles Aufwendigere — ein Laufwerk formatieren, den SMART-Zustand prüfen, Partitionen erstellen — starte _Disks_ über den App-Launcher (`Super + Space`).

Ein verschlüsseltes Laufwerk fragt beim Einstecken nach seinem Passwort. Damit sich eines von selbst entsperrt, füge ihm mit `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` eine Schlüsseldatei hinzu und lege diese Schlüsseldatei unter `~/.config/omarchy/drive-keys/<UUID>` ab, benannt nach der UUID, die `lsblk -dno UUID /dev/sdX1` für die verschlüsselte Partition ausgibt, und nur für dich lesbar (`chmod 600`). Wenn diese Schlüsseldatei fehlt oder abgelehnt wird, wirst du wie üblich nach dem Passwort gefragt.

Doppelklicks folgen sinnvollen Voreinstellungen: Bilder, Videos und Musik öffnen sich in Omaview, PDFs in Document Viewer, Markdown in Omawrite und reiner Text in deinem Editor, Plain, sofern du unter _Setup > Defaults > Editor_ keinen anderen auswählst.

## Disktree

Wenn das Laufwerk vollläuft und du keine Ahnung hast, was es auffrisst, starte [Disktree](https://github.com/tobi/disktree) über den App-Launcher (`Super + Space`). Es zeigt eine grafische Treemap deines Home-Verzeichnisses. Größere Blöcke belegen mehr Platz; bewege dich mit Tastatur oder Maus in Verzeichnisse hinein, markiere, was weg soll, und überprüfe deine Auswahl, bevor du irgendetwas entfernst. Führe `disktree --disk` aus, um die gesamte Platte zu scannen.

## Obsidian

[Obsidian](https://obsidian.md/) ist eine kostenlose und hochgradig erweiterbare Notiz-App, die einfache Markdown-Dateien zur Speicherung verwendet.

Obsidian ist für alle Zwecke kostenlos, einschließlich persönlicher, kommerzieller und gemeinnütziger Nutzung.

Obsidian bietet außerdem ein [kommerzielles Add-on zum Synchronisieren](https://obsidian.md/sync) mit mobilen Apps auf iOS und Android. (https://obsidian.md/pricing).

Du startest Obsidian mit `Super + Shift + O`. Um die Theme-Synchronisierung zu nutzen, musst du in den Einstellungen das Theme `Omarchy` auswählen.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) ist Omarchys eigene, denkbar einfache Markdown-Schreib-App. Keine Vaults, keine Plugins, nur du und die Worte.

Du startest Omawrite mit `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) ist Omarchys eigener, denkbar einfacher Texteditor für Konfigurationsdateien, mit normalen Tasten wie `Ctrl + S`, `Ctrl + Z` und `Ctrl + F`. Er ist der Standardeditor auf neuen Installationen, also öffnet er Konfigurations- und Textdateien, sofern du unter _Setup > Defaults > Editor_ keinen anderen auswählst.

Du startest Plain mit `Super + Shift + N`, oder als _Text Editor_ über den App-Launcher (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) erzeugt Bilder, Videoclips und Songs auf deiner eigenen Maschine mit Omarchys [lokalen Modellen](17-ai.md#local-models). Beschreibe ein Bild und sieh zu, wie es erscheint, dann ändere es, indem du sagst, was sich ändern soll.

Du startest Fantasi über den App-Launcher (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) spielt endlose Musik in dem Genre, das du auswählst, erzeugt auf deiner eigenen Maschine vom lokalen Musikmodell.

Du startest Flowtunes über den App-Launcher (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) ist ein einfaches Bildbearbeitungstool, das sich hervorragend zum Zuschneiden, Ändern der Größe und für andere einfache Bearbeitungen eignet. Erwarte nur keine Photoshop-Alternative. Aber es hat immerhin einen Zauberstab und Ebenen!

Du startest Pinta über den App-Launcher (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) ist eine Theme-App, die Farben aus einem Hintergrundbild extrahieren und daraus ein komplettes, stimmiges Theme machen kann. Das ist der einfachste Weg, [dein eigenes Theme zu erstellen](43-making-your-own-theme.md).

Du startest Aether über den App-Launcher (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) lässt dich Dateien an andere Geräte im selben Netzwerk senden, auf denen die App läuft, wie Apples AirDrop. Es ist allerdings plattformübergreifend, sodass du Dateien von und nach Windows, macOS, Android, iOS und natürlich Linux senden kannst.

Du kannst das Share-Menü mit `Super + Ctrl + S` oder unter _Trigger > Share_ im Omarchy-Menü öffnen. Es bietet dir vier Optionen:

- **Clipboard** sendet alles, was du kopiert hast, als Textdatei. Großartig, um einen Link oder ein Snippet auf dein Handy zu bekommen, ohne dir selbst eine E-Mail zu schicken.
- **File** öffnet eine Dateiauswahl, in der du mehrere auf einmal auswählen kannst.
- **Folder** sendet ein gesamtes Verzeichnis.
- **Receive** öffnet LocalSend selbst, damit ein anderes Gerät dir etwas senden kann.

Dasselbe geht vom Terminal aus mit `omarchy share clipboard`, `omarchy share file [path]` und `omarchy share folder [path]`. Lass den Pfad weg, und du bekommst die Auswahl.

Du kannst auch direkt aus dem Dateimanager senden: Klicke mit der rechten Maustaste auf eine beliebige Auswahl in Files und teile sie mit LocalSend.

Omarchys Firewall ist standardmäßig geschlossen, außer für den Port von LocalSend, sodass das auf einer frischen Installation sofort funktioniert. Siehe [Sicherheit](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) ist ein komplettes Office-Paket mit Textverarbeitung, Tabellenkalkulation, Präsentationen, Zeichenprogramm und mehr. Es ist kompatibel mit Dateien aus Microsoft Office, also ist das eine großartige Möglichkeit, diese Word-Dokumente öffnen zu können.

Du startest LibreOffice über den App-Launcher (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) ist Omarchys eigene, denkbar einfache Präsentations-App. Dein Deck ist eine einzelne Markdown-Datei mit ihren Bildern und Videos daneben: Schreibe jede Folie unter einer Live-Vorschau, ziehe Folien in die richtige Reihenfolge, dann präsentiere im Vollbild oder exportiere nach PDF und PowerPoint. Es übernimmt sogar dein Omarchy-Theme.

Du startest Hype über den App-Launcher (`Super + Space`). Drücke `?` darin, um jedes Tastenkürzel zu sehen.

## Signed

[Signed](https://github.com/omacom/signed) ist Omarchys eigene, denkbar einfache Möglichkeit, PDFs zu signieren und auszufüllen. Platziere deine gespeicherte Unterschrift, Text und das heutige Datum irgendwo auf einer Seite, dann speichere eine signierte Kopie neben dem Original. Siehe [PDFs ausfüllen](27-filling-out-pdfs.md), wie das geht.

Du startest Signed über den App-Launcher (`Super + Space`), oder öffnest ein PDF damit aus dem Dateimanager.

## Game Vibes

Game Vibes, im App-Launcher (`Super + Space`), ist der Ort, an dem Omarchys kleine Spiele leben: Checkmate, ein 3D-Schachspiel gegen einen Freund oder den eingebauten Gegner; Cards, Klondike-Solitär; Death Wish, ein pixelgenauer Plattformer mit zehn Räumen voller Stacheln und Sägen; und Neon Swarm, ein Arcade-Shooter. Jedes ist eine einzelne Webseite, die deinem Theme folgt. Wähle eines mit den Pfeiltasten und `Enter` aus, und kehre mit `Esc` vom Titelbildschirm eines Spiels oder mit `Q`, während es pausiert ist, zur Liste zurück. Es öffnet sich im Vollbild: `Super + F` macht es zu einem Fenster, und `Super + W` schließt es. Drücke `N` in der Liste, um ein neues Spiel mit deinem Agenten zu starten, oder `V` bei einem Spiel, um es mit dem Agenten-Chat daneben zu öffnen und live weiter daran zu arbeiten.

Die Spiele, die du mit einem Agenten erstellst, tauchen auch hier auf: Wähle _Make something cool → Game_ im Agenten-Panel und beschreibe eines, oder nenne ein Spiel, das bereits in Game Vibes ist, um weiter daran zu arbeiten. Der Agent kopiert es nach `~/Games/vibes`, wo es dir gehört und du es ändern kannst, und öffnet es, wenn es fertig ist. Du kannst diese Kopie selbst mit `omarchy games vibes copy <game>` erstellen. Ein Spiel, das jemand anderes teilt, installiert sich wie ein Theme: Wähle _Install > Gaming > Game Vibes_ und füge seine Git-Adresse ein, oder führe `omarchy games vibes install <git-repo-url>` aus. _Remove > Gaming_ entfernt eines wieder, und _Update > Game Vibes Games_ holt neue Versionen. Spiele verwenden die Kopie von three.js, die mit Omarchy kommt, sodass sie ohne Verbindung funktionieren.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) ist Omarchys eigener, denkbar einfacher Taschenrechner, der in einem schwebenden Fenster öffnet.

Du startest Omacalc mit `Super + Shift + Q` (oder der Taschenrechner-Taste, falls deine Tastatur eine hat).

## Signal

[Signal](https://signal.org/) ist der Pionier der E2E-verschlüsselten Nachrichten und eine großartige Kommunikationsoption für alle, die lieber nicht über einen der großen Tech-Konzerne gehen würden.

Du startest Signal mit `Super + Shift + G`. Es ist nicht Teil der Basisinstallation, also wird Omarchy dir beim ersten Mal, wenn du das drückst, anbieten, es für dich zu installieren (es ist auch unter _Install > Service_ im Omarchy-Menü).

## Omaview

[Omaview](https://github.com/omacom/omaview) ist Omarchys eigener, denkbar einfacher Bildbetrachter und Medienplayer: ein Fenster für deine Fotos, Videos und Musik. Öffne ein Foto, und die Pfeiltasten blättern durch den Rest seines Ordners, `N` und `P` tun das für alles, und `Ctrl + M` zeigt den gesamten Ordner als Raster. Es zeigt auch HEIC-, AVIF- und JPEG XL-Fotos und macht bei allem Langen dort weiter, wo du aufgehört hast.

Drücke `F` für Vollbild, `E`, um ein Bild in Omasnap zu bearbeiten oder ein Video in Omacut zu trimmen, `Ctrl + P`, um ein Bild zu drucken, und `Delete`, um eine Datei in den Papierkorb zu verschieben (`Ctrl + Z` holt sie zurück). Drücke `?` darin, um jedes Tastenkürzel zu sehen.

Du startest Omaview als _Media Viewer_ über den App-Launcher (`Super + Space`), oder doppelklickst einfach auf ein Bild, ein Video oder einen Song im Dateimanager.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) ist Omarchys eigener, denkbar einfacher Video-Trimmer. Wenn du nur den Anfang und das Ende eines Clips abschneiden musst, schlägt das, einen kompletten Video-Editor zu starten.

Du startest Omacut über den App-Launcher (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) ist Omarchys eigener, denkbar einfacher Webcam-Rekorder. Wähle deine Kamera und dein Mikrofon einmal aus, dann drücke `Space`, um aufzunehmen, und noch einmal, um dieselbe Aufnahme zu pausieren und fortzusetzen. Es nimmt immer mit der höchsten Auflösung deiner Kamera auf, mit einer Live-Mikrofonanzeige, sodass du deine Pegel prüfen kannst, bevor du startest.

Stoppe die Aufnahme, und sie öffnet sich sofort in einem eingebauten Editor. Doppelklicke auf einen Clip, um ihn zu teilen, ziehe an den Griffen, um jedes Stück zu trimmen, und entferne die Teile, die du nicht willst. Speichere ihn dann als MP4. Deine Originalaufnahme wird aufbewahrt, bis du sie verwirfst, sodass du jederzeit zurückkommen und sie anders schneiden kannst.

Du startest Monologue über den App-Launcher (`Super + Space`).
