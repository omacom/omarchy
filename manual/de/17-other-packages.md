# Software installieren und entfernen

Omarchy basiert auf Arch, das eine erstaunliche Fülle an Software bietet, die verpackt und bereit zur Installation ist. Es gibt zwei Quellen: die offiziellen Arch-Repositories und das Arch User Repository (AUR), in dem die Community nahezu alles andere verpackt.

Alles läuft über das Omarchy-Menü (`Super + Space`):

| Du willst | Menü | Terminal |
| --- | --- | --- |
| Ein offizielles Paket installieren | _Install > Package_ | `omarchy pkg add [package]` |
| Aus dem AUR installieren | _Install > AUR_ | |
| Ein Paket entfernen | _Remove > Package_ | `omarchy pkg drop [package]` |

Jeder Menüeintrag öffnet eine Liste von Paketen und filtert sie unscharf, während du tippst. Um eine App zu entfernen, die du im Apps-Raster siehst, gibt es einen schnelleren Weg: siehe [eine App deinstallieren](#uninstalling-an-app). Das Entfernen eines Pakets entfernt auch die systemweiten Konfigurationsdateien, die es installiert hat, und alle automatisch installierten Abhängigkeiten, die kein anderes Paket mehr braucht. Deine eigenen Einstellungen dafür, in deinem Home-Verzeichnis, bleiben erhalten.

Denk nur daran, dass das AUR nicht vom Arch-Team geprüft wird. Es ist wie RubyGems oder npm. Jeder kann etwas hochladen.

Das _Install_-Menü hat auch Ein-Klick-Installer für die gängigen Favoriten, so eingerichtet, dass sie zu Omarchy passen: siehe [Browser](18-browsers.md), [Entwicklungstools](31-development-tools.md), [AI](32-ai.md), [kommerzielle Apps und Dienste](22-commercial-apps-services.md), [Web-Apps](19-web-apps.md) und [Gaming](23-gaming.md). Um die Software auszumisten, mit der Omarchy ausgeliefert wurde, siehe [die FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy richtet Flatpak nicht von Haus aus ein, weil fast alles bereits als Arch- oder AUR-Paket verfügbar ist und diese über dasselbe Update aktuell gehalten werden wie der Rest des Systems. Aber manche Apps gibt es nur als Flatpak, und es hinzuzufügen braucht einen Befehl:

```
omarchy install flatpak
```

Danach funktioniert `flatpak install` wie überall sonst, und die Apps tauchen im Omarchy-Menü und im Apps-Raster neben allem anderen auf. Sie werden von Omarchys eigenen Updates nicht angefasst, also führe ab und zu selbst `flatpak update` aus. NVIDIA GeForce NOW, unter _Install > Gaming_, kommt als Flatpak und richtet das für dich ein.

## AppImages

Ein AppImage ist eine einzelne Datei, die die ganze App ist. Es gibt nichts zu installieren: Mach es ausführbar und führe es aus.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Wenn es sich über FUSE beschwert, führe es mit zusätzlich angegebenem `--appimage-extract-and-run` aus, oder installiere das fehlende Stück mit `omarchy pkg add fuse2`.

Es wird nicht im Omarchy-Menü oder im Apps-Raster sein, und es aktualisiert sich selbst oder gar nicht. Wenn dieselbe App im AUR ist, ist das meist der bessere Weg.

## Eine App deinstallieren

Der schnellste Weg, eine App zu entfernen, ist aus dem Apps-Raster (`Super + Alt + Space`): Rechtsklicke auf die App, oder wähle sie aus und drücke `Delete`. Das funktioniert, egal ob sie aus einem Paket oder einem Flatpak kam oder eine deiner [Web-Apps](19-web-apps.md) ist.

Das meiste, was du über das _Install_-Menü installierst, hat einen passenden Eintrag unter _Remove_, und _Remove > Package_ erledigt alles andere. Das Deinstallieren einer App fragt nach deinem Passwort und sagt dir, wenn sie weg ist.
