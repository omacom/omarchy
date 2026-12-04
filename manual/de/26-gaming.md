# Gaming

Omarchy ist nicht nur für _pRoDUcTiVItY_, sondern auch für Spaß, und was macht mehr Spaß als Gaming? Omarchy liefert eine ganze Reihe von Gaming-Optionen mit — Steam und RetroArch für natives Spielen und Retro-Spiele, den Epic Games Launcher, Battle.net, Lutris und Heroic für Stores außerhalb von Steam, Moonlight für PC-Streaming, Xbox Cloud Gaming + NVIDIA GeForce NOW für die Cloud, plus den Dauerbrenner Minecraft.

Dank Valves unglaublicher Arbeit an [der Proton-Kompatibilitätsschicht](https://en.wikipedia.org/wiki/Proton_(software)) gibt es inzwischen Zehntausende spielbare moderne Spiele unter Linux. Oh, und wusstest du, dass auf dem [Steam Deck](https://store.steampowered.com/steamdeck/) tatsächlich Arch läuft!

Alle Gaming-Installer findest du unter _Installieren > Gaming_ im Omarchy-Menü (`Super + Space`). Wenn du einen davon jemals rückgängig machen willst, nutze _Entfernen > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris und Heroic werden nur auf x86-Rechnern angeboten.

Während ein Spiel den Fokus hat, geht der Mauszeiger aus dem Weg: Er versteckt sich nach ein paar Sekunden Stillstand und kommt zurück, wenn du die Maus bewegst. Praktisch, wenn du mit einem Controller spielst.

## Steam

Installiere [Steam](https://store.steampowered.com/), indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > Steam_ auswählst.

Nach der Installation kannst du Steam mit `Super + Space` starten.

Beachte, dass Steam 10-20 Sekunden zum Starten brauchen kann und dir keinerlei visuelles Feedback gibt, dass es lädt.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installiere den [Epic Games Launcher](https://launcher.epicgames.com/), indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > Epic Games_ auswählst. Das ist Epics eigener nativer Linux-Launcher, noch in der Vorschau, und er richtet Proton von selbst ein, wenn ein Windows-Spiel es zum ersten Mal braucht. Spiele, die auf Anti-Cheat angewiesen sind, wie Fortnite, laufen unter Linux noch nicht.

## RetroArch

Installiere [RetroArch](https://www.retroarch.com/), indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > RetroArch_ auswählst. Es kommt mit dem vollständigen Satz an libretro-Cores, also sind alle klassischen Systeme abgedeckt.

RetroArch ist vollständig mit dem wunderschönen CRT-Royale-Shader für den perfekten Retro-Look vorkonfiguriert. Sein Menü ist ein Sonnenuntergang in Pixel-Art über einem Neon-Raster, gezeichnet in den Farben deines aktuellen Themes, mit Box-Art neben jedem Spiel, sobald du deine ROMs gescannt hast. Wechsle das Theme, und das Menü folgt beim nächsten Start von RetroArch.

So geht's los:

1. Lege deine BIOS-Dateien in `~/Games/bios` und deine ROMs in `~/Games/roms`.
2. Starte RetroArch mit `Super + Space` und tippe `retro` ein.
3. Scanne das Verzeichnis `~/Games/roms`, und schon kannst du spielen.

Du kannst einem Lieblingsspiel auch einen eigenen Eintrag im App-Launcher geben mit _Installieren > Gaming > RetroArch Game Launcher_, womit du einen Core und eine ROM auswählen und direkt aus `Super + Space` ins Spiel springen kannst.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installiere die Web-App für Xbox Cloud Gaming, indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > Xbox Cloud Gaming_ auswählst. Sie ist „nur“ eine Web-App für den Dienst, startet aber schnell und läuft großartig bei 1080p.

Wenn du bereits Xbox Game Pass hast, ist das eine solide Art, Fortnite und andere Titel zu spielen, die du unter Linux nicht nativ ausführen kannst.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installiere den Cloud-Gaming-Dienst [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > NVIDIA GeForce NOW_ auswählst. Eine weitere großartige Möglichkeit, Titel zu spielen, die unter Linux nicht nativ verfügbar sind.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installiere Minecraft, indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > Minecraft_ auswählst.

Wie bei Steam beachte, dass es nach dem Anmelden oder Starten eine Weile dauern kann, bis der nächste Bildschirm erscheint, und du bekommst keinerlei Feedback, während du wartest.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-Controller

Installiere die Unterstützung für Bluetooth-Xbox-Controller, indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > Xbox Controllers_ auswählst. Kopple die Controller per Bluetooth (`Super + Ctrl + B`), und sie funktionieren in all deinen Spielen. Du brauchst das nicht, wenn du deinen Controller einfach mit einem USB-C-Kabel verkabelst.

## Moonlight (Game-Streaming von einem PC)

Installiere den [Moonlight-Client](https://github.com/moonlight-stream/moonlight-qt), indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > Moonlight_ auswählst, und du kannst Spiele von einem Windows-PC streamen, auf dem [Sunshine](https://app.lizardbyte.dev/Sunshine/) läuft.

Wenn sowohl dein Omarchy-Rechner als auch der entfernte Gaming-PC per Kabel verbunden sind, ist das Erlebnis nicht von lokalem Spielen zu unterscheiden. Drehe die Auflösung auf nativ hoch, stelle die Bildwiederholrate auf 120Hz ein und maximiere die Bitrate — das ist die beste Art, kompetitive Shooter wie Fortnite unter Linux zu spielen.

Du kannst einen Omarchy-Rechner auch zum Host machen, indem du `omarchy install service sunshine` ausführst, was Sunshine installiert und die Moonlight-Streaming-Ports für dein LAN und Tailscale öffnet.

## Battle.net

Installiere [Battle.net](https://eu.shop.battle.net/en-us), indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > Battle.net_ auswählst. Das gibt dir Titel wie Diablo, Starcraft und World of Warcraft als eigenständige Installation, die unter GE-Proton läuft — kein Steam, Lutris oder Heroic nötig.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-Spiele)

Installiere [Lutris](https://lutris.net/), indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > Lutris_ auswählst. Lutris ist der Weg, um Windows-Spiele aus Stores wie EA und Ubisoft Connect zu spielen, die oben keinen eigenen Installer haben.

Die Installation ist etwas hakelig und sieht zeitweise so aus, als würde nichts passieren — hab einfach Geduld, es arbeitet im Hintergrund.

## Heroic Launcher

Installiere den [Heroic Launcher](https://heroicgameslauncher.com/), indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > Heroic Launcher_ auswählst. Heroic ist ein Open-Source-Launcher für Spiele von GOG und Amazon Prime Gaming, und er kann auch deine Epic-Games-Bibliothek ausführen.

Wie Lutris kann es sich beim Installieren von Spielen langsam und hakelig anfühlen. Gib ihm Zeit.
