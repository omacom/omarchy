# Gaming

Omarchy ist nicht nur für _pRoDuKtIvItÄt_, es ist auch zum Spaßhaben da, und was macht mehr Spaß als Gaming? Omarchy liefert gleich eine ganze Suite an Gaming-Optionen mit — Steam und RetroArch für natives und Retro-Spielen, den Epic Games Launcher, Battle.net, Lutris und Heroic für Stores abseits von Steam, Moonlight für PC-Streaming, Xbox Cloud Gaming + NVIDIA GeForce NOW für die Cloud, plus den Dauerbrenner Minecraft.

Dank Valves unglaublicher Arbeit an [der Proton-Kompatibilitätsschicht](https://en.wikipedia.org/wiki/Proton_(software)) gibt es inzwischen Zehntausende spielbare moderne Spiele auf Linux. Oh, und wusstest du, dass auf dem [Steam Deck](https://store.steampowered.com/steamdeck/) tatsächlich Arch läuft!

Alle Gaming-Installer findest du unter _Install > Gaming_ im Omarchy-Menü (`Super + Space`). Wenn du einen davon jemals rückgängig machen willst, nutze _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris und Heroic werden nur auf x86-Rechnern angeboten.

Solange ein Spiel den Fokus hat, geht der Mauszeiger aus dem Weg: Er versteckt sich nach ein paar Sekunden Stillstand und kommt zurück, wenn du die Maus bewegst. Praktisch, wenn du mit einem Controller spielst.

## Steam

Installiere [Steam](https://store.steampowered.com/), indem du _Install > Gaming > Steam_ aus dem Omarchy-Menü (`Super + Space`) auswählst.

Nachdem du es installiert hast, kannst du Steam mit `Super + Space` starten.

Beachte, dass Steam 10-20 Sekunden zum Starten brauchen kann und dir keinerlei visuelles Feedback gibt, dass es lädt.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installiere den [Epic Games Launcher](https://launcher.epicgames.com/), indem du _Install > Gaming > Epic Games_ aus dem Omarchy-Menü (`Super + Space`) auswählst.

### Fortnite

Fortnite läuft auf Omarchy in Epics Linux-Beta, auf Intel- und AMD-PCs mit eingerichtetem Secure Boot:

1. Richte [Secure Boot](48-security.md#secure-boot) ein.
2. Installiere den Epic Games Launcher, melde dich an und installiere Fortnite.
3. Starte Fortnite und folge allen Easy Anti-Cheat-Aufforderungen.

Turniere sind in der Linux-Beta noch nicht verfügbar. Siehe [Epics Linux-Beta-FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Installiere [RetroArch](https://www.retroarch.com/), indem du _Install > Gaming > RetroArch_ aus dem Omarchy-Menü (`Super + Space`) auswählst. Es kommt mit dem kompletten Satz an libretro-Cores, sodass alle klassischen Systeme abgedeckt sind.

RetroArch ist komplett vorkonfiguriert mit dem wunderschönen CRT Royale Shader für den perfekten Retro-Look. Sein Menü ist ein Pixel-Art-Sonnenuntergang über einem Neon-Raster, gezeichnet in den Farben deines aktuellen Themes, mit Box-Art neben jedem Spiel, sobald du deine ROMs gescannt hast. Wechsle das Theme, und das Menü zieht beim nächsten RetroArch-Start nach.

Um loszulegen:

1. Lege deine BIOS-Dateien in `~/Games/bios` und deine ROMs in `~/Games/roms` ab.
2. Starte RetroArch mit `Super + Space` und tippe `retro` ein.
3. Scanne das Verzeichnis `~/Games/roms`, und du bist bereit zum Spielen.

Du kannst einem Lieblingsspiel auch einen eigenen Eintrag im App-Launcher geben mit _Install > Gaming > RetroArch Game Launcher_, womit du einen Core und ein ROM auswählen und direkt von `Super + Space` ins Spiel springen kannst.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installiere die Xbox Cloud Gaming Web-App, indem du _Install > Gaming > Xbox Cloud Gaming_ aus dem Omarchy-Menü (`Super + Space`) auswählst. Es ist „nur“ eine Web-App für den Dienst, aber sie startet schnell und läuft großartig in 1080p.

Wo der Dienst verfügbar ist, streamt Fortnite kostenlos mit einem Microsoft-Konto, und Game Pass-Abos mit Cloud Play öffnen den Rest des Katalogs.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installiere den Cloud-Gaming-Dienst [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), indem du _Install > Gaming > NVIDIA GeForce NOW_ aus dem Omarchy-Menü (`Super + Space`) auswählst. Eine weitere großartige Möglichkeit, Titel zu spielen, die nativ auf Linux nicht verfügbar sind.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installiere Minecraft, indem du _Install > Gaming > Minecraft_ aus dem Omarchy-Menü (`Super + Space`) auswählst.

Wie bei Steam beachte, dass es nach dem Anmelden oder Starten eine Weile dauern kann, bis der nächste Bildschirm erscheint, und du bekommst keinerlei Feedback, während du wartest.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controller

Xbox Controller funktionieren einfach. Schließe einen per USB-Kabel an oder koppele ihn per Bluetooth (`Super + Ctrl + B`).

Wenn ein kabelloser Controller nach dem Koppeln weiter blinkt, führe _Install > Gaming > Xbox Controllers_ aus dem Omarchy-Menü (`Super + Space`) aus, falls vorhanden, vergiss dann den Controller und koppele ihn erneut. Andere Bluetooth-Geräte müssen möglicherweise ebenfalls erneut gekoppelt werden.

Wenn du einen anderen Kernel installiert hast oder Omarchys Kernel von Updates zurückgehalten hast, fügt _Install > Gaming > Xbox Controllers_ Bluetooth-Unterstützung für die Nutzung mit deaktiviertem Secure Boot hinzu. Um auf den signierten Treiber zu wechseln, kehre ausschließlich zu Omarchys Kernel zurück, lasse ihn aktualisieren und führe dann `omarchy install gaming xbox-controllers` aus.

## Moonlight (Game-Streaming von einem PC)

Installiere den [Moonlight Client](https://github.com/moonlight-stream/moonlight-qt), indem du _Install > Gaming > Moonlight_ aus dem Omarchy-Menü (`Super + Space`) auswählst, und du kannst Spiele von einem Windows-PC streamen, auf dem [Sunshine](https://app.lizardbyte.dev/Sunshine/) läuft.

Wenn beide Rechner verkabelt sind, fühlt sich der Stream lokal an. Stelle die native Auflösung, 120Hz und die maximale Bitrate ein, und du kannst Windows-exklusive Spiele wie Valorant oder Call of Duty von deinem Omarchy-Desktop aus spielen.

Du kannst auch einen Omarchy-Rechner in den Host verwandeln, indem du `omarchy install service sunshine` ausführst, was Sunshine installiert und die Moonlight-Streaming-Ports für dein LAN und Tailscale öffnet.

## Battle.net

Installiere [Battle.net](https://eu.shop.battle.net/en-us), indem du _Install > Gaming > Battle.net_ aus dem Omarchy-Menü (`Super + Space`) auswählst. Damit bekommst du Titel wie Diablo, Starcraft und World of Warcraft als eigenständige Installation, die unter GE-Proton läuft — kein Steam, Lutris oder Heroic nötig.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-Spiele)

Installiere [Lutris](https://lutris.net/), indem du _Install > Gaming > Lutris_ aus dem Omarchy-Menü (`Super + Space`) auswählst. Lutris ist der Weg, um Windows-Spiele von Stores wie EA und Ubisoft Connect zu spielen, die oben keinen eigenen Installer haben.

Die Installation ist ein bisschen wackelig und sieht manchmal so aus, als passiere nichts — hab einfach Geduld, es arbeitet im Hintergrund.

## Heroic Launcher

Installiere den [Heroic Launcher](https://heroicgameslauncher.com/), indem du _Install > Gaming > Heroic Launcher_ aus dem Omarchy-Menü (`Super + Space`) auswählst. Heroic ist ein Open-Source-Launcher für Spiele von GOG und Amazon Prime Gaming, und er kann auch deine Epic Games-Bibliothek ausführen.

Wie Lutris kann er sich beim Installieren von Spielen langsam und wackelig anfühlen. Gib ihm Zeit.
