# Gaming

Omarchy ist nicht nur für _pRoDUcTiVItY_ da, sondern auch für Spaß, und was macht mehr Spaß als Gaming? Omarchy wird mit einer ganzen Suite an Gaming-Optionen ausgeliefert — Steam und RetroArch für natives und Retro-Spielen, der Epic Games Launcher, Battle.net, Lutris und Heroic für Nicht-Steam-Stores, Moonlight für PC-Streaming, Xbox Cloud Gaming + NVIDIA GeForce NOW für die Cloud, plus der Dauerbrenner Minecraft.

Dank Valves unglaublicher Arbeit an [der Proton-Kompatibilitätsschicht](https://en.wikipedia.org/wiki/Proton_(software)) gibt es inzwischen Zehntausende spielbarer moderner Spiele auf Linux. Oh, und wusstest du, dass das [Steam Deck](https://store.steampowered.com/steamdeck/) tatsächlich Arch ausführt!

Alle Gaming-Installer findest du unter _Installieren > Gaming_ im Omarchy-Menü (`Super + Space`). Wenn du einen davon jemals rückgängig machen willst, verwende _Entfernen > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris und Heroic werden nur auf x86-Rechnern angeboten.

Während ein Spiel den Fokus hat, geht der Mauszeiger aus dem Weg: Er versteckt sich nach ein paar Sekunden Stillstand und kommt zurück, wenn du die Maus bewegst. Praktisch, wenn du mit einem Controller spielst.

## Steam

Installiere [Steam](https://store.steampowered.com/), indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > Steam_ auswählst.

Nachdem du es installiert hast, kannst du Steam mit `Super + Space` starten.

Beachte, dass Steam 10-20 Sekunden zum Starten brauchen kann und keinerlei visuelles Feedback gibt, dass es gerade lädt.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installiere den [Epic Games Launcher](https://launcher.epicgames.com/), indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > Epic Games_ auswählst.

### Fortnite

Fortnite läuft auf Omarchy in Epics Linux-Beta, auf Intel- und AMD-PCs mit eingerichtetem Secure Boot:

1. Richte [Secure Boot](48-security.md#secure-boot) ein.
2. Installiere den Epic Games Launcher, melde dich an und installiere Fortnite.
3. Starte Fortnite und folge allen Easy Anti-Cheat-Aufforderungen.

Turniere sind in der Linux-Beta noch nicht verfügbar. Siehe [Epics FAQ zur Linux-Beta](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Installiere [RetroArch](https://www.retroarch.com/), indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > RetroArch_ auswählst. Es wird mit dem vollständigen Satz an libretro-Cores ausgeliefert, sodass alle klassischen Systeme abgedeckt sind.

RetroArch ist vollständig mit dem wunderschönen CRT Royale Shader für den perfekten Retro-Look vorkonfiguriert. Sein Menü ist ein Pixel-Art-Sonnenuntergang über einem Neon-Gitter, gezeichnet in den Farben deines aktuellen Themes, mit Box-Art neben jedem Spiel, sobald du deine ROMs gescannt hast. Wechsle das Theme, und das Menü folgt beim nächsten Start von RetroArch.

So legst du los:

1. Lege deine BIOS-Dateien in `~/Games/bios` und deine ROMs in `~/Games/roms` ab.
2. Starte RetroArch mit `Super + Space` und tippe `retro` ein.
3. Scanne das Verzeichnis `~/Games/roms`, und du bist bereit zu spielen.

Du kannst einem Lieblingsspiel auch einen eigenen Eintrag im App-Launcher geben, mit _Installieren > Gaming > RetroArch Game Launcher_; damit kannst du einen Core und ein ROM auswählen und direkt von `Super + Space` aus ins Spiel springen.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installiere die Xbox Cloud Gaming Web-App, indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > Xbox Cloud Gaming_ auswählst. Sie ist „nur“ eine Web-App für den Dienst, aber sie startet schnell und läuft großartig in 1080p.

Wo der Dienst verfügbar ist, streamt Fortnite kostenlos mit einem Microsoft-Konto, und Game-Pass-Pläne mit Cloud Play öffnen den Rest des Katalogs.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installiere den Cloud-Gaming-Dienst [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > NVIDIA GeForce NOW_ auswählst. Eine weitere großartige Möglichkeit, Titel zu spielen, die nativ auf Linux nicht verfügbar sind.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installiere Minecraft, indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > Minecraft_ auswählst.

Wie bei Steam beachte, dass es nach dem Anmelden oder Starten eine Weile dauern kann, bis der nächste Bildschirm erscheint, und du bekommst keinerlei Feedback, während du wartest.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-Controller

Xbox-Controller funktionieren einfach. Schließe einen mit einem USB-Kabel an, oder koppele ihn über Bluetooth (`Super + Ctrl + B`).

Wenn ein kabelloser Controller nach dem Koppeln weiter blinkt, führe im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > Xbox Controllers_ aus, falls es dort vorhanden ist, vergiss den Controller dann und koppele ihn erneut. Andere Bluetooth-Geräte müssen möglicherweise ebenfalls erneut gekoppelt werden.

Wenn du einen anderen Kernel installiert hast oder Omarchys Kernel von Updates zurückgehalten hast, fügt _Installieren > Gaming > Xbox Controllers_ Bluetooth-Unterstützung für die Verwendung mit ausgeschaltetem Secure Boot hinzu. Um zum signierten Treiber zu wechseln, kehre nur zu Omarchys Kernel zurück, lass ihn aktualisieren, und führe dann `omarchy install gaming xbox-controllers` aus.

## Gaming-Tools

Installiere MangoHud, Gamescope und GameMode in einem Rutsch, indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > Gaming Tools_ auswählst. Verwende sie aus den Startoptionen eines Spiels in Steam oder einem anderen Launcher: `MANGOHUD=1 %command%` zeigt ein Overlay mit FPS und Frame-Zeiten, `gamemoderun %command%` gibt dem Spiel CPU-Priorität, und `gamescope -f -- %command%` führt es in seinem eigenen Micro-Compositor aus. Melde dich nach der Installation ab und wieder an, damit GameMode seine Prioritäts-Boosts anwenden kann.

## Moonlight (Spiele-Streaming von einem PC)

Installiere den [Moonlight-Client](https://github.com/moonlight-stream/moonlight-qt), indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > Moonlight_ auswählst, und du kannst Spiele von einem Windows-PC streamen, auf dem [Sunshine](https://app.lizardbyte.dev/Sunshine/) läuft.

Wenn beide Rechner verkabelt sind, fühlt sich der Stream lokal an. Stelle native Auflösung, 120Hz und maximale Bitrate ein, und du kannst Windows-exklusive Spiele wie Valorant oder Call of Duty von deinem Omarchy-Desktop aus spielen.

Du kannst einen Omarchy-Rechner auch in den Host verwandeln, indem du `omarchy install service sunshine` ausführst; das installiert Sunshine und öffnet die Moonlight-Streaming-Ports für dein LAN und Tailscale.

## Battle.net

Installiere [Battle.net](https://eu.shop.battle.net/en-us), indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > Battle.net_ auswählst. Das gibt dir Titel wie Diablo, Starcraft und World of Warcraft als eigenständige Installation, die unter GE-Proton läuft — kein Steam, Lutris oder Heroic nötig.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-Spiele)

Installiere [Lutris](https://lutris.net/), indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > Lutris_ auswählst. Lutris ist der Weg, um Windows-Spiele aus Stores wie EA und Ubisoft Connect zu spielen, die oben keinen eigenen Installer haben.

Die Installation ist ein bisschen hakelig und sieht zeitweise so aus, als würde nichts passieren — hab einfach Geduld, im Hintergrund wird gearbeitet.

## Heroic Launcher

Installiere den [Heroic Launcher](https://heroicgameslauncher.com/), indem du im Omarchy-Menü (`Super + Space`) _Installieren > Gaming > Heroic Launcher_ auswählst. Heroic ist ein Open-Source-Launcher für Spiele von GOG und Amazon Prime Gaming, und er kann auch deine Epic-Games-Bibliothek ausführen.

Wie Lutris kann er sich beim Installieren von Spielen langsam und hakelig anfühlen. Gib ihm Zeit.
