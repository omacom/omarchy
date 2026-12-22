# Gaming

Omarchy ist nicht nur für _pRoDUcTiVItY_, sondern auch für Spaß, und was macht mehr Spaß als Gaming? Dank Valves unglaublicher Arbeit an [der Proton-Kompatibilitätsschicht](https://en.wikipedia.org/wiki/Proton_(software)), die Windows-Spiele unter Linux laufen lässt, gibt es hier inzwischen Zehntausende spielbarer moderner Spiele. Oh, und wusstest du, dass das [Steam Deck](https://store.steampowered.com/steamdeck/) tatsächlich mit Arch läuft!

Jeder Gaming-Installer befindet sich unter _Install > Gaming_ im Omarchy-Menü (`Super + Space`), und _Remove > Gaming_ macht jeden davon wieder rückgängig. Nach der Installation startest du jeden davon, indem du dort seinen Namen eintippst, wie bei jeder anderen App.

| Installer | Wofür er ist | Maschinen |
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
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope und GameMode | Alle |
| [Xbox Controllers](#xbox-controllers) | Ein Fix für kabellose Controller, die sich nicht koppeln lassen | Alle |

Während ein Spiel den Fokus hat, macht sich der Mauszeiger aus dem Weg: Er versteckt sich nach ein paar Sekunden Stillstand und kommt zurück, wenn du die Maus bewegst. Praktisch, wenn du mit einem Controller spielst.

## Steam

Installiere [Steam](https://store.steampowered.com/) über _Install > Gaming > Steam_.

Beachte, dass Steam 10-20 Sekunden zum Starten brauchen kann und dass es keinerlei visuelles Feedback gibt, dass es lädt.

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

Installiere [Battle.net](https://eu.shop.battle.net/en-us) über _Install > Gaming > Battle.net_. Damit erhältst du Titel wie Diablo, Starcraft und World of Warcraft als eigenständige Installation, die unter GE-Proton (einem Community-Build von Proton) läuft, sodass weder Steam, Lutris noch Heroic benötigt werden.

![StarCraft läuft über Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows-Spiele)

Installiere [Lutris](https://lutris.net/) über _Install > Gaming > Lutris_. Mit Lutris spielst du Windows-Spiele von Stores wie EA und Ubisoft Connect, die hier keinen eigenen Installer haben.

Die Installation ist ein bisschen hakelig und sieht manchmal so aus, als würde nichts passieren. Hab einfach Geduld, im Hintergrund wird gearbeitet.

## Heroic Launcher

Installiere den [Heroic Launcher](https://heroicgameslauncher.com/) über _Install > Gaming > Heroic Launcher_. Heroic ist ein Open-Source-Launcher für Spiele von GOG und Amazon Prime Gaming und kann auch deine Epic Games-Bibliothek ausführen.

Wie Lutris kann er sich beim Installieren von Spielen langsam und hakelig anfühlen. Gib ihm Zeit.

## RetroArch

Installiere [RetroArch](https://www.retroarch.com/) über _Install > Gaming > RetroArch_. Es kommt mit dem vollständigen Satz an libretro-Cores (den eigentlichen Emulatoren), sodass alle klassischen Systeme abgedeckt sind.

RetroArch ist vollständig vorkonfiguriert mit dem wunderschönen CRT Royale-Shader für den perfekten Retro-Look. Sein Menü ist ein Pixel-Art-Sonnenuntergang über einem Neon-Gitter, gezeichnet in den Farben deines aktuellen Themes, mit Box Art neben jedem Spiel, sobald du deine ROMs gescannt hast. Wechsle das Theme und das Menü zieht beim nächsten Start von RetroArch mit.

Um loszulegen:

1. Lege deine BIOS-Dateien in `~/Games/bios` und deine ROMs in `~/Games/roms` ab.
2. Starte RetroArch, indem du `Super + Space` drückst und `retro` eintippst.
3. Scanne das Verzeichnis `~/Games/roms` und du bist bereit zum Spielen.

Du kannst einem Lieblingsspiel auch einen eigenen Eintrag im Omarchy-Menü geben, mit _Install > Gaming > RetroArch Game Launcher_, womit du einen Core und eine ROM auswählen und direkt über `Super + Space` ins Spiel springen kannst.

![Ein Arcade-Spiel läuft in RetroArch mit einem CRT-Filter](images/gaming-retroarch.webp)

## Minecraft

Installiere Minecraft über _Install > Gaming > Minecraft_.

Wie bei Steam kann es nach dem Anmelden oder Starten eine Weile dauern, bis der nächste Bildschirm erscheint, und du bekommst keinerlei Feedback, während du wartest.

![Der Minecraft-Launcher](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Installiere die Xbox Cloud Gaming-Webapp über _Install > Gaming > Xbox Cloud Gaming_. Sie ist „nur“ eine Webapp für den Dienst, startet aber schnell und läuft großartig in 1080p.

Wo der Dienst verfügbar ist, streamt Fortnite kostenlos mit einem Microsoft-Konto, und Game Pass-Abos mit Cloud Play öffnen den Rest des Katalogs.

![Die Xbox Cloud Gaming-Bibliothek](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Installiere den Cloud-Gaming-Dienst [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) über _Install > Gaming > NVIDIA GeForce NOW_. Eine weitere großartige Möglichkeit, Titel zu spielen, die nicht nativ unter Linux verfügbar sind.

![Die NVIDIA GeForce NOW-Spielebibliothek](images/gaming-geforce-now.webp)

## Moonlight (Game-Streaming von einem PC)

Installiere den [Moonlight-Client](https://github.com/moonlight-stream/moonlight-qt) über _Install > Gaming > Moonlight_, und du kannst Spiele von einem Windows-PC streamen, auf dem [Sunshine](https://app.lizardbyte.dev/Sunshine/) läuft.

Wenn beide Maschinen verkabelt sind, fühlt sich der Stream lokal an. Stelle native Auflösung, 120Hz und maximale Bitrate ein, und du kannst reine Windows-Spiele wie Valorant oder Call of Duty von deinem Omarchy-Desktop aus spielen.

Du kannst eine Omarchy-Maschine auch zum Host machen, indem du `omarchy install service sunshine` ausführst, was Sunshine installiert und die Moonlight-Streaming-Ports für dein LAN und Tailscale öffnet.

## Gaming Tools

Installiere MangoHud, Gamescope und GameMode in einem Rutsch über _Install > Gaming > Gaming Tools_. Du verwendest sie über die Startoptionen eines Spiels in Steam oder einem anderen Launcher:

| Startoption | Was sie tut |
| --- | --- |
| `MANGOHUD=1 %command%` | Zeigt ein Overlay mit FPS und Frame-Zeiten |
| `gamemoderun %command%` | Gibt dem Spiel CPU-Priorität |
| `gamescope -f -- %command%` | Führt das Spiel im Vollbild in seinem eigenen kleinen Compositor aus, isoliert vom Desktop |

Melde dich nach der Installation ab und wieder an, damit GameMode seine Prioritäts-Boosts anwenden kann.

## Laptops mit zwei GPUs

Manche Gaming-Laptops, wie das ASUS ROG Zephyrus G14, haben sowohl eine stromsparende integrierte GPU als auch eine dedizierte für Spiele. Auf diesen hat das Omarchy-Menü einen Schalter unter _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ verwendet nur die integrierte GPU und lässt die dedizierte aus. Das ist die Option für Akkulaufzeit.
- _Switch to dGPU_ geht zurück in den Hybrid-Modus, in dem die dedizierte GPU für Spiele verfügbar ist.

Nur die Option, in der du gerade nicht bist, wird angezeigt. Sie auszuwählen bittet dich um Bestätigung und startet dann neu, da die Änderung erst bei einem Neustart wirksam wird. Beim ersten Mal installiert sie auch das `supergfxctl`-Tool, das das Umschalten übernimmt.

Von einem Terminal aus macht `omarchy device gpu hybrid` dasselbe. Auf einer Maschine mit einer GPU erscheint der Eintrag gar nicht erst im Menü.

## Xbox Controllers

Xbox-Controller funktionieren einfach. Schließe einen mit einem USB-Kabel an oder koppele ihn über Bluetooth (`Super + Ctrl + B`).

Wenn ein kabelloser Controller nach dem Koppeln weiter blinkt, führe _Install > Gaming > Xbox Controllers_ aus, falls es dort ist, vergiss dann den Controller und koppele ihn erneut. Andere Bluetooth-Geräte müssen möglicherweise ebenfalls erneut gekoppelt werden.

Wenn du einen anderen Kernel installiert oder Omarchys Kernel von Updates zurückgehalten hast, fügt _Install > Gaming > Xbox Controllers_ Bluetooth-Unterstützung hinzu, die nur bei ausgeschaltetem [Secure Boot](49-security.md#secure-boot) funktioniert. Um zum signierten Treiber zu wechseln, gehe zurück zu nur Omarchys Kernel, lass ihn aktualisieren und führe dann `omarchy install gaming xbox-controllers` aus.
