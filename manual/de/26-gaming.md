# Gaming

Omarchy ist nicht nur für _pRoDUcTiVItY_, es ist auch zum Spaßhaben da, und was macht mehr Spaß als Gaming? Omarchy liefert eine ganze Suite an Gaming-Optionen mit — Steam und RetroArch für natives Spielen und Retro-Spielen, den Epic Games Launcher, Battle.net, Lutris und Heroic für Stores außerhalb von Steam, Moonlight für PC-Streaming, Xbox Cloud Gaming + NVIDIA GeForce NOW für die Cloud, plus den Dauerbrenner Minecraft.

Dank Valves unglaublicher Arbeit an [der Proton-Kompatibilitätsschicht](https://en.wikipedia.org/wiki/Proton_(software)) gibt es inzwischen Zehntausende spielbarer moderner Spiele auf Linux. Oh, und wusstest du, dass das [Steam Deck](https://store.steampowered.com/steamdeck/) tatsächlich Arch ausführt!

Alle Gaming-Installer findest du unter _Install > Gaming_ im Omarchy-Menü (`Super + Space`). Wenn du einen davon jemals rückgängig machen willst, nutze _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris und Heroic werden nur auf x86-Maschinen angeboten.

## Steam

Installiere [Steam](https://store.steampowered.com/), indem du im Omarchy-Menü (`Super + Space`) _Install > Gaming > Steam_ auswählst.

Nachdem du es installiert hast, kannst du Steam mit `Super + Space` starten.

Beachte, dass Steam 10-20 Sekunden zum Starten brauchen kann und keinerlei visuelles Feedback gibt, dass es lädt.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installiere den [Epic Games Launcher](https://launcher.epicgames.com/), indem du im Omarchy-Menü (`Super + Space`) _Install > Gaming > Epic Games_ auswählst. Das ist Epics eigener nativer Linux-Launcher, noch in der Preview, und er richtet Proton beim ersten Mal, wenn ein Windows-Spiel es benötigt, von selbst ein. Spiele, die auf Anti-Cheat angewiesen sind, wie Fortnite, laufen auf Linux noch nicht.

## RetroArch

Installiere [RetroArch](https://www.retroarch.com/), indem du im Omarchy-Menü (`Super + Space`) _Install > Gaming > RetroArch_ auswählst. Es kommt mit dem vollständigen Satz an libretro-Cores, sodass alle klassischen Systeme abgedeckt sind.

RetroArch ist vollständig mit dem wunderschönen CRT Royale-Shader vorkonfiguriert, für diesen perfekten Retro-Look.

So legst du los:

1. Lege deine BIOS-Dateien in `~/Games/bios` und deine ROMs in `~/Games/roms` ab.
2. Starte RetroArch mit `Super + Space` und durch Eingeben von `retro`.
3. Scanne das Verzeichnis `~/Games/roms` und schon bist du spielbereit.

Du kannst einem Lieblingsspiel auch seinen eigenen Eintrag im App-Launcher geben, mit _Install > Gaming > RetroArch Game Launcher_, womit du einen Core und eine ROM auswählen und direkt von `Super + Space` aus ins Spiel springen kannst.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installiere die Xbox Cloud Gaming Web-App, indem du im Omarchy-Menü (`Super + Space`) _Install > Gaming > Xbox Cloud Gaming_ auswählst. Es ist "nur" eine Web-App für den Dienst, aber sie startet schnell und läuft großartig bei 1080p.

Wenn du bereits Xbox Game Pass hast, ist das eine solide Art, Fortnite und andere Titel zu spielen, die du auf Linux nicht nativ ausführen kannst.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installiere den Cloud-Gaming-Dienst [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), indem du im Omarchy-Menü (`Super + Space`) _Install > Gaming > NVIDIA GeForce NOW_ auswählst. Eine weitere großartige Art, Titel zu spielen, die auf Linux nicht nativ verfügbar sind.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installiere Minecraft, indem du im Omarchy-Menü (`Super + Space`) _Install > Gaming > Minecraft_ auswählst.

Wie bei Steam beachte, dass es eine Weile dauern kann, bis nach dem Einloggen oder Starten der nächste Bildschirm erscheint, und du bekommst keinerlei Feedback, während du wartest.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Installiere die Unterstützung für Bluetooth-Xbox-Controller, indem du im Omarchy-Menü (`Super + Space`) _Install > Gaming > Xbox Controllers_ auswählst. Koppele die Controller per Bluetooth (`Super + Ctrl + B`) und sie funktionieren in all deinen Spielen. Du brauchst das nicht, wenn du deinen Controller einfach per USB-C-Kabel fest verdrahtest.

## Moonlight (Game-Streaming von einem PC)

Installiere den [Moonlight-Client](https://github.com/moonlight-stream/moonlight-qt), indem du im Omarchy-Menü (`Super + Space`) _Install > Gaming > Moonlight_ auswählst, und du kannst Spiele von einem Windows-PC streamen, auf dem [Sunshine](https://app.lizardbyte.dev/Sunshine/) läuft.

Wenn sowohl deine Omarchy-Maschine als auch der entfernte Gaming-PC fest verdrahtet sind, ist das Erlebnis nicht von lokalem Spielen zu unterscheiden. Dreh die Auflösung auf nativ hoch, stelle die Bildwiederholung auf 120Hz und maximiere die Bitrate — das ist die beste Art, kompetitive Shooter wie Fortnite auf Linux zu spielen.

Du kannst eine Omarchy-Maschine auch zum Host machen, indem du `omarchy install service sunshine` ausführst, was Sunshine installiert und die Moonlight-Streaming-Ports für dein LAN und Tailscale öffnet.

## Battle.net

Installiere [Battle.net](https://eu.shop.battle.net/en-us), indem du im Omarchy-Menü (`Super + Space`) _Install > Gaming > Battle.net_ auswählst. Das gibt dir Titel wie Diablo, Starcraft und World of Warcraft als eigenständige Installation, die unter GE-Proton läuft — kein Steam, Lutris oder Heroic nötig.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-Spiele)

Installiere [Lutris](https://lutris.net/), indem du im Omarchy-Menü (`Super + Space`) _Install > Gaming > Lutris_ auswählst. Lutris ist die Art, Windows-Spiele von Stores wie EA und Ubisoft Connect zu spielen, die oben keinen eigenen Installer haben.

Die Installation ist etwas hakelig und sieht zeitweise so aus, als würde nichts passieren — hab einfach Geduld, es arbeitet im Hintergrund.

## Heroic Launcher

Installiere den [Heroic Launcher](https://heroicgameslauncher.com/), indem du im Omarchy-Menü (`Super + Space`) _Install > Gaming > Heroic Launcher_ auswählst. Heroic ist ein Open-Source-Launcher für Spiele von GOG und Amazon Prime Gaming, und er kann auch deine Epic Games-Bibliothek ausführen.

Wie Lutris kann er sich beim Installieren von Spielen langsam und hakelig anfühlen. Gib ihm Zeit.
