# Gaming

Omarchy ist nicht nur für _pRoDUcTiVItY_ da, es ist auch zum Spaßhaben da, und was macht mehr Spaß als Gaming? Dank Valves unglaublicher Arbeit an [der Proton-Kompatibilitätsschicht](https://en.wikipedia.org/wiki/Proton_(software)), mit der Windows-Spiele auf Linux laufen, gibt es hier inzwischen Zehntausende spielbarer moderner Spiele. Oh, und wusstest du, dass das [Steam Deck](https://store.steampowered.com/steamdeck/) tatsächlich auf Arch läuft!

Jeder Gaming-Installer liegt unter _Install > Gaming_ im Omarchy-Menü (`Super + Space`), und _Remove > Gaming_ macht jeden davon wieder rückgängig. Nach der Installation startest du jeden davon, indem du dort seinen Namen tippst, genau wie bei jeder anderen App.

| Installer | Wofür er da ist | Rechner |
| --- | --- | --- |
| [Steam](#steam) | Deine Steam-Bibliothek, mit Windows-Spielen, die über Proton laufen | Alle |
| [Epic Games](#epic-games) | Der Epic Games Launcher, inklusive Fortnite | nur x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | nur x86 |
| [Lutris](#lutris-windows-games) | Windows-Spiele von Stores wie EA und Ubisoft Connect | nur x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming und deine Epic-Bibliothek | nur x86 |
| [RetroArch](#retroarch) | Emulation der klassischen Systeme | Alle |
| [Minecraft](#minecraft) | Minecraft | nur x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Cloud-Streaming von Microsoft | Alle |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Cloud-Streaming von NVIDIA | nur x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streaming von deinem eigenen Gaming-PC | Alle |
| [Xbox Controllers](#xbox-controllers) | Ein Fix für drahtlose Controller, die sich nicht koppeln lassen | Alle |

Solange ein Spiel den Fokus hat, zieht sich der Mauszeiger zurück: Er versteckt sich nach ein paar Sekunden Stillstand und kommt zurück, wenn du die Maus bewegst. Praktisch, wenn du mit einem Controller spielst.

## Steam

Installiere [Steam](https://store.steampowered.com/) über _Install > Gaming > Steam_.

Beachte, dass Steam 10-20 Sekunden zum Starten brauchen kann und dir keinerlei visuelles Feedback gibt, dass es lädt.

![Der Steam-Store läuft auf Omarchy](images/gaming-steam.webp)

## Epic Games

Installiere den [Epic Games Launcher](https://launcher.epicgames.com/) über _Install > Gaming > Epic Games_.

### Fortnite

Fortnite läuft auf Omarchy in Epics Linux-Beta, auf Intel- und AMD-PCs mit eingerichtetem Secure Boot:

1. Richte [Secure Boot](49-security.md#secure-boot) ein.
2. Installiere den Epic Games Launcher, melde dich an und installiere Fortnite.
3. Starte Fortnite und folge allen Easy Anti-Cheat-Anweisungen.

Turniere sind in der Linux-Beta noch nicht verfügbar. Siehe [Epics FAQ zur Linux-Beta](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Installiere [Battle.net](https://eu.shop.battle.net/en-us) über _Install > Gaming > Battle.net_. Damit bekommst du Titel wie Diablo, Starcraft und World of Warcraft als eigenständige Installation, die unter GE-Proton (einem Community-Build von Proton) läuft, sodass weder Steam, Lutris noch Heroic nötig ist.

![StarCraft läuft über Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows-Spiele)

Installiere [Lutris](https://lutris.net/) über _Install > Gaming > Lutris_. Lutris ist der Weg, um Windows-Spiele von Stores wie EA und Ubisoft Connect zu spielen, die hier keinen eigenen Installer haben.

Die Installation ist ein bisschen hakelig und sieht zeitweise so aus, als würde nichts passieren. Hab einfach Geduld, im Hintergrund wird gearbeitet.

## Heroic Launcher

Installiere den [Heroic Launcher](https://heroicgameslauncher.com/) über _Install > Gaming > Heroic Launcher_. Heroic ist ein Open-Source-Launcher für Spiele von GOG und Amazon Prime Gaming, und er kann auch deine Epic-Games-Bibliothek ausführen.

Wie Lutris kann er sich beim Installieren von Spielen langsam und hakelig anfühlen. Gib ihm Zeit.

## RetroArch

Installiere [RetroArch](https://www.retroarch.com/) über _Install > Gaming > RetroArch_. Er kommt mit dem kompletten Satz libretro-Cores (den eigentlichen Emulatoren), sodass alle klassischen Systeme abgedeckt sind.

RetroArch ist komplett mit dem wunderschönen CRT-Royale-Shader für den perfekten Retro-Look vorkonfiguriert. Sein Menü ist ein Pixel-Art-Sonnenuntergang über einem Neon-Gitter, gezeichnet in den Farben deines aktuellen Themes, mit Box-Art neben jedem Spiel, sobald du deine ROMs eingescannt hast. Wechsle das Theme, und das Menü zieht beim nächsten Start von RetroArch mit.

So legst du los:

1. Leg deine BIOS-Dateien in `~/Games/bios` und deine ROMs in `~/Games/roms` ab.
2. Starte RetroArch, indem du `Super + Space` drückst und `retro` tippst.
3. Scanne das Verzeichnis `~/Games/roms`, und du kannst losspielen.

Du kannst einem Lieblingsspiel auch einen eigenen Eintrag im Omarchy-Menü geben, über _Install > Gaming > RetroArch Game Launcher_, womit du einen Core und eine ROM auswählen und direkt von `Super + Space` aus ins Spiel springen kannst.

![Ein Arcade-Spiel läuft in RetroArch mit einem CRT-Filter](images/gaming-retroarch.webp)

## Minecraft

Installiere Minecraft über _Install > Gaming > Minecraft_.

Wie bei Steam kann es nach dem Anmelden oder Starten eine Weile dauern, bis der nächste Bildschirm erscheint, und du bekommst keinerlei Feedback, während du wartest.

![Der Minecraft-Launcher](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Installiere die Xbox Cloud Gaming-Web-App über _Install > Gaming > Xbox Cloud Gaming_. Sie ist „nur“ eine Web-App für den Dienst, aber sie startet schnell und läuft großartig in 1080p.

Dort, wo der Dienst verfügbar ist, streamt Fortnite kostenlos mit einem Microsoft-Konto, und Game-Pass-Tarife mit Cloud-Spiel öffnen den Rest des Katalogs.

![Die Xbox Cloud Gaming-Bibliothek](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Installiere den Cloud-Gaming-Dienst [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) über _Install > Gaming > NVIDIA GeForce NOW_. Eine weitere großartige Möglichkeit, Titel zu spielen, die nativ auf Linux nicht verfügbar sind.

![Die NVIDIA GeForce NOW-Spielebibliothek](images/gaming-geforce-now.webp)

## Moonlight (Spiele-Streaming von einem PC)

Installiere den [Moonlight-Client](https://github.com/moonlight-stream/moonlight-qt) über _Install > Gaming > Moonlight_, und du kannst Spiele von einem Windows-PC streamen, auf dem [Sunshine](https://app.lizardbyte.dev/Sunshine/) läuft.

Wenn beide Rechner verkabelt sind, fühlt sich der Stream lokal an. Stelle native Auflösung, 120Hz und maximale Bitrate ein, und du kannst Windows-exklusive Spiele wie Valorant oder Call of Duty von deinem Omarchy-Desktop aus spielen.

Du kannst auch einen Omarchy-Rechner zum Host machen, indem du `omarchy install service sunshine` ausführst, was Sunshine installiert und die Moonlight-Streaming-Ports für dein LAN und Tailscale öffnet.

## Laptops mit zwei GPUs

Manche Gaming-Laptops, wie das ASUS ROG Zephyrus G14, haben sowohl eine stromsparende integrierte GPU als auch eine dedizierte für Spiele. Auf diesen hat das Omarchy-Menü unter _Trigger > Hardware_ (`Super + Ctrl + H`) einen Schalter:

- _Switch to iGPU_ nutzt nur die integrierte GPU und lässt die dedizierte aus. Das ist die Wahl für Akkulaufzeit.
- _Switch to dGPU_ wechselt zurück in den Hybridmodus, in dem die dedizierte GPU für Spiele verfügbar ist.

Es wird nur der Modus angezeigt, in dem du gerade nicht bist. Wenn du ihn auswählst, wirst du um Bestätigung gebeten, dann startet der Rechner neu, da die Änderung erst bei einem frischen Start wirksam wird. Beim ersten Mal installiert er auch das Tool `supergfxctl`, das das Umschalten erledigt.

Von einem Terminal aus macht `omarchy device gpu hybrid` dasselbe. Auf einem Rechner mit nur einer GPU ist der Eintrag im Menü gar nicht vorhanden.

## Xbox Controllers

Xbox-Controller funktionieren einfach. Schließe einen mit einem USB-Kabel an oder kopple ihn über Bluetooth (`Super + Ctrl + B`).

Wenn ein drahtloser Controller nach dem Koppeln weiter blinkt, führe _Install > Gaming > Xbox Controllers_ aus, falls vorhanden, vergiss den Controller dann und kopple ihn erneut. Andere Bluetooth-Geräte müssen möglicherweise ebenfalls erneut gekoppelt werden.

Wenn du einen anderen Kernel installiert hast oder Omarchys Kernel von Updates zurückgehalten hast, fügt _Install > Gaming > Xbox Controllers_ Bluetooth-Unterstützung hinzu, die nur mit ausgeschaltetem [Secure Boot](49-security.md#secure-boot) funktioniert. Um zum signierten Treiber zu wechseln, kehre zu nur Omarchys Kernel zurück, lass ihn aktualisieren, und führe dann `omarchy install gaming xbox-controllers` aus.
