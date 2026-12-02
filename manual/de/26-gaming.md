# Gaming

Omarchy ist nicht nur für _pRoDUcTiVItY_, sondern auch zum Spaßhaben, und was macht mehr Spaß als Gaming? Omarchy liefert eine ganze Suite an Gaming-Optionen mit — Steam und RetroArch für natives und Retro-Spielen, den Epic Games Launcher, Battle.net, Lutris und Heroic für Stores abseits von Steam, Moonlight für PC-Streaming, Xbox Cloud Gaming + NVIDIA GeForce NOW für die Cloud, plus den Dauerbrenner Minecraft.

Dank Valves unglaublicher Arbeit an [der Proton-Kompatibilitätsschicht](https://en.wikipedia.org/wiki/Proton_(software)) gibt es inzwischen Zehntausende spielbarer moderner Spiele unter Linux. Oh, und wusstest du, dass das [Steam Deck](https://store.steampowered.com/steamdeck/) tatsächlich Arch ausführt!

Alle Gaming-Installer befinden sich unter _Install > Gaming_ im Omarchy-Menü (`Super + Space`). Wenn du einen davon jemals rückgängig machen willst, nutze _Remove > Gaming_. Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris und Heroic werden nur auf x86-Rechnern angeboten.

## Steam

Installiere [Steam](https://store.steampowered.com/), indem du _Install > Gaming > Steam_ im Omarchy-Menü auswählst (`Super + Space`).

Nachdem du es installiert hast, kannst du Steam mit `Super + Space` starten.

Beachte, dass Steam 10-20 Sekunden zum Starten brauchen kann und keine visuelle Rückmeldung gibt, dass es lädt.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installiere den [Epic Games Launcher](https://launcher.epicgames.com/), indem du _Install > Gaming > Epic Games Launcher_ im Omarchy-Menü auswählst (`Super + Space`). Das ist Epics eigener nativer Linux-Launcher, noch in der Vorschau, und er richtet Proton beim ersten Mal, wenn ein Windows-Spiel es braucht, von selbst ein. Spiele, die auf Anti-Cheat angewiesen sind, wie Fortnite, laufen unter Linux noch nicht.

## RetroArch

Installiere [RetroArch](https://www.retroarch.com/), indem du _Install > Gaming > RetroArch_ im Omarchy-Menü auswählst (`Super + Space`). Es kommt mit dem vollständigen Satz an libretro-Cores, also sind alle klassischen Systeme abgedeckt.

RetroArch ist vollständig mit dem wunderschönen CRT Royale Shader für diesen perfekten Retro-Look vorkonfiguriert.

So geht es los:

1. Lege deine BIOS-Dateien in `~/Games/bios` und deine ROMs in `~/Games/roms` ab.
2. Starte RetroArch mit `Super + Space` und tippe `retro` ein.
3. Scanne das Verzeichnis `~/Games/roms` und du bist bereit zu spielen.

Du kannst einem Lieblingsspiel auch seinen eigenen Eintrag im App-Launcher geben, mit _Install > Gaming > RetroArch Game Launcher_, womit du einen Core und ein ROM auswählen und direkt von `Super + Space` ins Spiel springen kannst.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installiere die Xbox Cloud Gaming Web-App, indem du _Install > Gaming > Xbox Cloud Gaming_ im Omarchy-Menü auswählst (`Super + Space`). Es ist „nur“ eine Web-App für den Dienst, aber sie startet schnell und läuft großartig in 1080p.

Wenn du bereits Xbox Game Pass hast, ist das eine solide Möglichkeit, Fortnite und andere Titel zu spielen, die du nativ unter Linux nicht ausführen kannst.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installiere den Cloud-Gaming-Dienst [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), indem du _Install > Gaming > NVIDIA GeForce NOW_ im Omarchy-Menü auswählst (`Super + Space`). Eine weitere großartige Möglichkeit, Titel zu spielen, die nativ unter Linux nicht verfügbar sind.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installiere Minecraft, indem du _Install > Gaming > Minecraft_ im Omarchy-Menü auswählst (`Super + Space`).

Wie bei Steam beachte, dass es nach dem Einloggen oder Starten eine Weile dauern kann, bis der nächste Bildschirm erscheint, und du während des Wartens keine Rückmeldung bekommst.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Installiere die Unterstützung für Bluetooth Xbox-Controller, indem du _Install > Gaming > Xbox Controllers_ im Omarchy-Menü auswählst (`Super + Space`). Kopple die Controller über Bluetooth (`Super + Ctrl + B`) und sie funktionieren in all deinen Spielen. Du brauchst das nicht, wenn du deinen Controller einfach mit einem USB-C-Kabel verkabelst.

## Moonlight (Game streaming from a PC)

Installiere den [Moonlight-Client](https://github.com/moonlight-stream/moonlight-qt), indem du _Install > Gaming > Moonlight_ im Omarchy-Menü auswählst (`Super + Space`), und du kannst Spiele von einem Windows-PC streamen, auf dem [Sunshine](https://app.lizardbyte.dev/Sunshine/) läuft.

Wenn sowohl dein Omarchy-Rechner als auch der entfernte Gaming-PC verkabelt sind, ist das Erlebnis nicht von lokalem Spielen zu unterscheiden. Dreh die Auflösung auf nativ hoch, stelle die Bildwiederholrate auf 120Hz ein und maximiere die Bitrate — das ist die beste Art, kompetitive Shooter wie Fortnite unter Linux zu spielen.

Du kannst einen Omarchy-Rechner auch in den Host verwandeln, indem du `omarchy install service sunshine` ausführst, was Sunshine installiert und die Moonlight-Streaming-Ports für dein LAN und Tailscale öffnet.

## Battle.net

Installiere [Battle.net](https://eu.shop.battle.net/en-us), indem du _Install > Gaming > Battle.net_ im Omarchy-Menü auswählst (`Super + Space`). Das gibt dir Titel wie Diablo, Starcraft und World of Warcraft als eigenständige Installation, die unter GE-Proton läuft — kein Steam, Lutris oder Heroic nötig.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Installiere [Lutris](https://lutris.net/), indem du _Install > Gaming > Lutris_ im Omarchy-Menü auswählst (`Super + Space`). Lutris ist der Weg, um Windows-Spiele aus Stores wie EA und Ubisoft Connect zu spielen, die oben keinen eigenen Installer haben.

Die Installation ist ein wenig holprig und sieht zeitweise so aus, als würde nichts passieren — sei einfach geduldig, es arbeitet im Hintergrund.

## Heroic Launcher

Installiere den [Heroic Launcher](https://heroicgameslauncher.com/), indem du _Install > Gaming > Heroic Launcher_ im Omarchy-Menü auswählst (`Super + Space`). Heroic ist ein Open-Source-Launcher für Spiele von GOG und Amazon Prime Gaming, und er kann auch deine Epic Games-Bibliothek ausführen.

Wie bei Lutris kann es sich beim Installieren von Spielen langsam und holprig anfühlen. Gib ihm Zeit.
