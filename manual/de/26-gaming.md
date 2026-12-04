# Gaming

Omarchy ist nicht nur für _pRoDUKTiViTäT_, es ist auch zum Spaßhaben da, und was macht mehr Spaß als Gaming? Omarchy liefert eine ganze Reihe an Gaming-Optionen mit — Steam und RetroArch für natives und Retro-Spielen, den Epic Games Launcher, Battle.net, Lutris und Heroic für Nicht-Steam-Stores, Moonlight für PC-Streaming, Xbox Cloud Gaming + NVIDIA GeForce NOW für die Cloud, plus den Dauerbrenner Minecraft.

Dank Valves unglaublicher Arbeit an [der Proton-Kompatibilitätsschicht](https://en.wikipedia.org/wiki/Proton_(software)) gibt es inzwischen Zehntausende spielbarer moderner Spiele unter Linux. Oh, und wusstest du, dass das [Steam Deck](https://store.steampowered.com/steamdeck/) tatsächlich mit Arch läuft!

Alle Gaming-Installer liegen unter _Install > Gaming_ im Omarchy-Menü (`Super + Space`). Wenn du einen davon jemals rückgängig machen willst, nutze _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris und Heroic werden nur auf x86-Maschinen angeboten.

Solange ein Spiel den Fokus hat, geht der Mauszeiger aus dem Weg: Er blendet sich nach ein paar Sekunden Stillstand aus und kommt zurück, wenn du die Maus bewegst. Praktisch, wenn du mit einem Controller spielst.

## Steam

Installiere [Steam](https://store.steampowered.com/), indem du _Install > Gaming > Steam_ aus dem Omarchy-Menü (`Super + Space`) auswählst.

Nachdem du es installiert hast, kannst du Steam mit `Super + Space` starten.

Beachte, dass Steam 10-20 Sekunden zum Starten brauchen kann und keinerlei visuelles Feedback gibt, dass es lädt.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installiere den [Epic Games Launcher](https://launcher.epicgames.com/), indem du _Install > Gaming > Epic Games_ aus dem Omarchy-Menü (`Super + Space`) auswählst. Das ist Epics eigener nativer Linux-Launcher, noch in der Preview, und er richtet Proton beim ersten Mal, wenn ein Windows-Spiel es braucht, von selbst ein. Spiele, die auf Anti-Cheat angewiesen sind, wie Fortnite, laufen unter Linux noch nicht.

## RetroArch

Installiere [RetroArch](https://www.retroarch.com/), indem du _Install > Gaming > RetroArch_ aus dem Omarchy-Menü (`Super + Space`) auswählst. Es kommt mit dem vollständigen Satz an libretro-Cores, also sind alle klassischen Systeme abgedeckt.

RetroArch ist vollständig mit dem wunderschönen CRT Royale Shader für diesen perfekten Retro-Look vorkonfiguriert.

So geht es los:

1. Lege deine BIOS-Dateien in `~/Games/bios` und deine ROMs in `~/Games/roms` ab.
2. Starte RetroArch mit `Super + Space` und tippe `retro` ein.
3. Scanne das Verzeichnis `~/Games/roms` und du bist bereit zu spielen.

Du kannst einem Lieblingsspiel auch einen eigenen Eintrag im App-Launcher geben, mit _Install > Gaming > RetroArch Game Launcher_, womit du einen Core und ein ROM auswählen und direkt von `Super + Space` aus ins Spiel springen kannst.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installiere die Xbox Cloud Gaming-Web-App, indem du _Install > Gaming > Xbox Cloud Gaming_ aus dem Omarchy-Menü (`Super + Space`) auswählst. Sie ist „nur“ eine Web-App für den Dienst, aber sie startet schnell und läuft großartig in 1080p.

Wenn du bereits Xbox Game Pass hast, ist das eine solide Art, Fortnite und andere Titel zu spielen, die du unter Linux nicht nativ ausführen kannst.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installiere den Cloud-Gaming-Dienst [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), indem du _Install > Gaming > NVIDIA GeForce NOW_ aus dem Omarchy-Menü (`Super + Space`) auswählst. Eine weitere großartige Art, Titel zu spielen, die unter Linux nicht nativ verfügbar sind.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installiere Minecraft, indem du _Install > Gaming > Minecraft_ aus dem Omarchy-Menü (`Super + Space`) auswählst.

Wie bei Steam beachte, dass es nach dem Einloggen oder Starten eine Weile dauern kann, bis der nächste Bildschirm erscheint, und du bekommst keinerlei Feedback, während du wartest.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-Controller

Installiere die Unterstützung für Bluetooth-Xbox-Controller, indem du _Install > Gaming > Xbox Controllers_ aus dem Omarchy-Menü (`Super + Space`) auswählst. Kopple die Controller per Bluetooth (`Super + Ctrl + B`) und sie funktionieren in all deinen Spielen. Du brauchst das nicht, wenn du deinen Controller einfach per USB-C-Kabel fest anschließt.

## Moonlight (Spiele-Streaming von einem PC)

Installiere den [Moonlight-Client](https://github.com/moonlight-stream/moonlight-qt), indem du _Install > Gaming > Moonlight_ aus dem Omarchy-Menü (`Super + Space`) auswählst, und du kannst Spiele von einem Windows-PC streamen, auf dem [Sunshine](https://app.lizardbyte.dev/Sunshine/) läuft.

Wenn sowohl deine Omarchy-Maschine als auch der entfernte Gaming-PC fest verdrahtet sind, ist das Erlebnis nicht von lokalem Spielen zu unterscheiden. Drehe die Auflösung auf nativ hoch, stelle die Bildwiederholrate auf 120Hz ein und maximiere die Bitrate — das ist die beste Art, kompetitive Shooter wie Fortnite unter Linux zu spielen.

Du kannst eine Omarchy-Maschine auch zum Host machen, indem du `omarchy install service sunshine` ausführst, was Sunshine installiert und die Moonlight-Streaming-Ports für dein LAN und Tailscale öffnet.

## Battle.net

Installiere [Battle.net](https://eu.shop.battle.net/en-us), indem du _Install > Gaming > Battle.net_ aus dem Omarchy-Menü (`Super + Space`) auswählst. Das gibt dir Titel wie Diablo, Starcraft und World of Warcraft als eigenständige Installation, die unter GE-Proton läuft — kein Steam, Lutris oder Heroic nötig.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-Spiele)

Installiere [Lutris](https://lutris.net/), indem du _Install > Gaming > Lutris_ aus dem Omarchy-Menü (`Super + Space`) auswählst. Lutris ist die Art, Windows-Spiele von Stores wie EA und Ubisoft Connect zu spielen, die oben keinen eigenen Installer haben.

Die Installation ist etwas hakelig und sieht manchmal so aus, als würde nichts passieren — hab einfach Geduld, es arbeitet im Hintergrund.

## Heroic Launcher

Installiere den [Heroic Launcher](https://heroicgameslauncher.com/), indem du _Install > Gaming > Heroic Launcher_ aus dem Omarchy-Menü (`Super + Space`) auswählst. Heroic ist ein Open-Source-Launcher für Spiele von GOG und Amazon Prime Gaming und kann auch deine Epic Games-Bibliothek ausführen.

Wie Lutris kann es sich beim Installieren von Spielen langsam und hakelig anfühlen. Gib ihm Zeit.
