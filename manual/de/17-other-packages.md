# Software installieren und entfernen

Omarchy basiert auf Arch, das eine unglaubliche Fülle an Software bereithält, verpackt und bereit zur Installation. Es gibt zwei Quellen: die offiziellen Arch-Repositories und das Arch User Repository (AUR), wo die Community fast alles andere verpackt.

Alles läuft über das Omarchy-Menü (`Super + Space`):

| Du willst | Menü | Terminal |
| --- | --- | --- |
| Ein offizielles Paket installieren | _Install > Package_ | `omarchy pkg add [package]` |
| Aus dem AUR installieren | _Install > AUR_ | |
| Ein Paket entfernen | _Remove > Package_ | `omarchy pkg drop [package]` |

Jeder Menüeintrag öffnet eine Liste von Paketen und filtert sie unscharf, während du tippst. Um eine App zu entfernen, die du in der App-Übersicht siehst, gibt es einen schnelleren Weg: siehe [eine App deinstallieren](#uninstalling-an-app). Beim Entfernen eines Pakets werden auch die systemweiten Konfigurationsdateien entfernt, die es installiert hat, sowie alle automatisch installierten Abhängigkeiten, die kein anderes Paket mehr braucht. Deine eigenen Einstellungen dafür in deinem Home-Verzeichnis bleiben erhalten.

Denk nur daran, dass das AUR nicht vom Arch-Team geprüft wird. Es ist wie RubyGems oder npm. Jeder kann etwas hochladen.

Das Menü _Install_ bietet auch Ein-Klick-Installer für die gängigen Optionen, passend zu Omarchy eingerichtet: siehe [Browser](18-browsers.md), [Entwicklungstools](31-development-tools.md), [AI](32-ai.md), [kommerzielle Apps und Dienste](22-commercial-apps-services.md), [Web-Apps](19-web-apps.md) und [Gaming](23-gaming.md). Um die Software zu entfernen, mit der Omarchy ausgeliefert wird, siehe [die FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy richtet Flatpak nicht von Haus aus ein, weil fast alles bereits als Arch- oder AUR-Paket verfügbar ist und diese mit demselben Update wie der Rest des Systems aktuell gehalten werden. Aber manche Apps gibt es nur als Flatpak, und das Hinzufügen dauert einen Befehl:

```
omarchy install flatpak
```

Danach funktioniert `flatpak install` wie überall sonst, und die Apps erscheinen im Omarchy-Menü und in der App-Übersicht neben allem anderen. Sie werden von Omarchys eigenen Updates nicht angetastet, also führe ab und zu selbst `flatpak update` aus. NVIDIA GeForce NOW unter _Install > Gaming_ wird als Flatpak geliefert und richtet das für dich ein.

## AppImages

Ein AppImage ist eine einzelne Datei, die die ganze App ist. Es gibt nichts zu installieren: Mache sie ausführbar und führe sie aus.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Wenn es sich über FUSE beschwert, führe es mit zusätzlichem `--appimage-extract-and-run` aus oder installiere das fehlende Stück mit `omarchy pkg add fuse2`.

Sie wird nicht im Omarchy-Menü oder in der App-Übersicht sein, und sie aktualisiert sich selbst oder gar nicht. Wenn dieselbe App im AUR ist, ist das meist der bessere Weg.

## Eine App deinstallieren

Am schnellsten entfernst du eine App aus der App-Übersicht (`Super + Alt + Space`): Klicke mit der rechten Maustaste auf die App oder wähle sie aus und drücke `Delete`. Das funktioniert, egal ob sie aus einem Paket oder einem Flatpak stammt oder eine deiner [Web-Apps](19-web-apps.md) ist.

Für das meiste, was du über das Menü _Install_ installierst, gibt es einen passenden Eintrag unter _Remove_, und _Remove > Package_ erledigt alles andere.
