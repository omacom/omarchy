# Netzwerk

Um ins Wi-Fi zu kommen, klicke auf das Netzwerksymbol in der [oberen Leiste](09-the-top-bar.md) oder drücke `Super + Ctrl + N`. Dieses Panel sucht nach Wi-Fi-Netzwerken, zeigt die Signalstärke an und stellt die Verbindung her. Ethernet braucht überhaupt nichts: einstecken, und es funktioniert.

Wenn du lieber im Terminal bleibst, bietet dir `nmtui` dieselben Bedienelemente, und es gibt auch eine Befehlsgruppe `omarchy network`, die [weiter unten](#networking-from-the-terminal) behandelt wird. Dahinter läuft NetworkManager, der Standarddienst für Netzwerke unter Linux.

## Anmeldung in Hotel- und Flughafen-Wi-Fi

Hotels, Flughäfen und Cafés lassen dich oft ihrem Wi-Fi beitreten, blockieren aber das Internet, bis du dich angemeldet oder ihre Bedingungen auf einer Webseite akzeptiert hast. Omarchy erkennt, wenn ein Netzwerk das tut.

1. Verbinde dich wie gewohnt über das Netzwerk-Panel (`Super + Ctrl + N`) mit dem Netzwerk.
2. Das Netzwerk ist als _Sign-in required_ gekennzeichnet, und das Panel zeigt eine Schaltfläche _Sign into network_. Klicke darauf.
3. Die Anmeldeseite des Netzwerks öffnet sich in einem kleinen schwebenden Fenster. Melde dich an oder akzeptiere die Bedingungen.
4. Das Fenster schließt sich von selbst, sobald du online bist.

Wenn du einen Exit-Node von [Tailscale](#tailscale) nutzt, pausiert Omarchy ihn, während du dich anmeldest, da die Anmeldeseite durch den Tunnel nicht erreicht werden kann, und schaltet denselben Exit-Node wieder ein, sobald du online bist. Eine Benachrichtigung informiert dich über beides.

Wenn das Panel stattdessen _Limited internet access_ anzeigt, hat das Netzwerk keine Anmeldeseite anzubieten. Es ist verbunden, aber das Internet dahinter antwortet nicht.

## Dein Wi-Fi teilen

Anstatt ein langes Passwort laut vorzulesen, führe _Setup > Network > QR Code_ im Omarchy-Menü (`Super + Space`) aus, während du im Wi-Fi bist. Dadurch erscheint ein QR Code auf dem Bildschirm, den jede Handykamera scannen kann, um beizutreten. Es ist eines dieser Dinge, die du öfter nutzen wirst, als du erwartest, sobald du weißt, dass es da ist.

Wenn du das Passwort selbst brauchst, gibt `omarchy network password <interface>` es aus.

## Wi-Fi bei der Arbeit und an der Universität

Für eduroam oder Wi-Fi bei der Arbeit befolge die Linux-Einrichtungsanleitung deiner Institution. Verwende das Verbindungsprofil, das sie bereitstellt, oder konfiguriere die Authentifizierungsmethode, das vertrauenswürdige Zertifikat und den Servernamen, die sie angibt, in NetworkManager.

Das Netzwerk-Panel von Omarchy und sein Wi-Fi-Befehl können aus einem Benutzernamen und einer Passphrase ein PEAP/MSCHAPv2-Profil erstellen. Beide lassen die Einstellungen für das Serverzertifikat leer, sodass dein Computer nicht überprüfen kann, ob das Netzwerk zu deiner Institution gehört.

## Versteckte Netzwerke

Ein Netzwerk, das seinen Namen nicht sendet, wird nicht in der Liste stehen, also trittst du ihm über das Terminal per Name bei:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Falls du dazu aufgefordert wirst, gib das Wi-Fi-Passwort ein. NetworkManager speichert die Verbindung für das nächste Mal.

## Eine statische IP über Ethernet

Ethernet erhält seine Adresse automatisch. Wenn du eine feste brauchst, etwa für einen Server oder ein Netzwerk ohne DHCP, lege sie über das Terminal fest:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` stellt die automatische Adressierung wieder her, und `omarchy network ethernet status` zeigt die Verbindungsgeschwindigkeit und die aktuelle Adresse an. Wenn du DNS mit `--dns` festlegst, behält das kabelgebundene Profil diese Einstellung bei. Um DNS systemweit wieder automatisch zu beziehen, wähle _Setup > Network > DNS > DHCP_.

## Netzwerke über das Terminal

Alles, was das Netzwerk-Panel kann, gibt es auch als Befehl, und das nutzt auch dein Agent:

| Befehl | Was er macht |
| --- | --- |
| `omarchy network wifi status` | Funk, Verbindung, Signal, Band und IP |
| `omarchy network wifi list --rescan` | Netzwerke in der Nähe (`--known` für gespeicherte) |
| `omarchy network wifi connect <ssid>` | Einem Netzwerk beitreten |
| `omarchy network wifi disconnect` | Das aktuelle Netzwerk verlassen |
| `omarchy network wifi forget <ssid>` | Ein gespeichertes Netzwerk löschen |
| `omarchy network wifi on`, `off`, `toggle` | Der Wi-Fi-Funk |
| `omarchy network ethernet status` | Kabelgebundene Schnittstellen, Verbindungsgeschwindigkeit und IP |
| `omarchy network ethernet static`, `dhcp` | Feste oder automatische Adresse |

Füge den meisten davon `--json` hinzu, um eine Ausgabe zu erhalten, die ein Skript lesen kann.

## DNS

Omarchy nutzt den DNS, den dein Netzwerk über DHCP bereitstellt. Du kannst das für die gesamte Maschine unter _Setup > Network > DNS_ überschreiben, wo Cloudflare und Google einen Klick entfernt sind. Wähle _Custom_, um deine eigenen Server einzugeben.

Über das Terminal gibt `omarchy dns` den aktuellen Anbieter aus, und `omarchy dns Cloudflare` legt einen fest.

## Das Wi-Fi-Band fixieren

Wenn dein Router 2.4GHz, 5GHz und 6GHz unter demselben Netzwerknamen zusammenfasst, klammert sich dein Laptop manchmal an das langsame Band. `omarchy network band` zeigt, auf welchem Band du bist, und `omarchy network band 5` fixiert es. Verwende `auto`, damit wieder automatisch gewählt wird.

Dadurch wird das Band fixiert und nicht ein bestimmter Access Point, sodass du weiterhin normal zwischen APs wechseln kannst.

## Wie schnell ist es?

_Trigger > Speed Test > Network Speed Test_ misst deine tatsächliche Upload- und Download-Geschwindigkeit mit zwei Anzeigen. Über das Terminal geht das mit `omarchy network speedtest down` oder `up`. Es misst gegen Omarchys eigenen Dienst und zählt nur seine eigenen Testübertragungen, sodass andere Downloads, die gleichzeitig laufen, das Ergebnis verlangsamen können, aber nicht dazu addiert werden. (Direkt daneben sitzt in diesem Menü ein Festplatten-Geschwindigkeitstest, falls du den anderen Engpass messen willst.)

## Deinen Computer umbenennen

Der Name deines Computers ist das, was andere Maschinen im Netzwerk und in Tailscale sehen. Du hast ihn bei der Einrichtung ausgewählt, und du änderst ihn mit _Setup > Network > Hostname_ im Omarchy-Menü oder mit `omarchy setup hostname workshop` in einem Terminal.

Ein Name kann Buchstaben, Zahlen und Bindestriche verwenden, bis zu 63 Zeichen lang sein und darf nicht mit einem Bindestrich beginnen oder enden.

## Die Firewall

Die Firewall ist standardmäßig eingeschaltet und blockiert den gesamten eingehenden Datenverkehr, mit einer Ausnahme: Port 53317, damit die Dateifreigabe mit LocalSend (siehe [GUIs](20-guis.md)) sofort funktioniert.

SSH, um dich remote auf dieser Maschine anzumelden, ist ausgeschaltet, bis du es mit _Setup > Security > SSH > Allow SSH Logins_ einschaltest, was den Dienst startet, Port 22 ratenbegrenzt gegen Brute-Force-Angriffe öffnet und einen Schlüssel autorisiert. Docker ist ebenfalls abgeriegelt, sodass Container sich nicht versehentlich der Welt aussetzen können. Siehe [Sicherheit](49-security.md#the-firewall) für die ganze Geschichte.

## Tailscale

[Tailscale](https://tailscale.com/) ist ein Mesh-VPN, das es einfach und sicher macht, alle deine Computer und Server über das Internet zu erreichen. Installiere es mit _Install > Service > Tailscale_.

Damit erhältst du ein Tailscale-Panel in der oberen Leiste, das dein Tailnet (Tailscales Bezeichnung für dein privates Netzwerk aus Maschinen) verbindet und trennt, Konten wechselt und einen Exit-Node auswählt. Deine eigenen Maschinen und Mullvad-Regionen erscheinen beide in dieser Liste.

Das Panel durchsucht auch deine Maschinen, und dort befindet sich Taildrop, Tailscales Funktion zum Senden von Dateien:

| Taste | Auf der ausgewählten Maschine |
| --- | --- |
| `s` | Ihr Dateien senden |
| `c` | Ihre IP kopieren |
| `n` | Ihren Namen kopieren |
| `d` | Ihren vollständigen DNS-Namen kopieren |

Das Terminal-Äquivalent ist `omarchy tailscale send <machine> [file...]`. An dich gesendete Dateien landen automatisch in `~/Downloads`, und die Benachrichtigung, die eine Ankunft meldet, wartet, bis du sie anklickst, um sie zu öffnen, oder sie verwirfst, sodass eine Datei, die eintrifft, während du weg bist, noch da ist, wenn du zurückkommst.

Die Installation fügt außerdem eine Web-App für die Tailscale-Admin-Konsole hinzu.

### Ein anderes Tailnet erreichen

Tailscale ist jeweils nur in einem Tailnet aktiv, also bedeutet das Erreichen von Arbeitsmaschinen von deinem Heim-Tailnet aus, hin und her zu wechseln. Eine Bridge erspart dir das. Wähle die andere Verbindung im Tailscale-Panel und drücke `b` (oder ihre Bridge-Schaltfläche), melde dich im Browser bei ihr an, und ihre Maschinen antworten über ssh unter `<machine>.<tailnet>.local`, während Tailscale bleibt, wo es ist:

```
ssh server.example.com.local
```

Das deckt alles ab, was über ssh läuft, wie git, rsync, scp und Remote-Terminals. Ihre Websites öffnen sich in Chromium, Chrome und Brave unter ihren eigenen Namen, wie `https://server.example.com` oder dem `ts.net`-Namen der Maschine, sobald der Browser nach dem Bridging neu startet, was Omarchy dir anbietet zu tun. Während die Bridge nicht läuft, verbinden sich diese Seiten direkt, sodass sie sich weiterhin öffnen, wenn Tailscale selbst in diesem Tailnet ist. Die Bridge erscheint im anderen Tailnet als eigene Maschine, benannt nach dieser hier mit `-bridge` am Ende, und sie startet bei jeder Anmeldung erneut, bis du noch einmal `b` drückst. Das meldet sie ab, wodurch sie in der Maschinenliste des anderen Tailnets als offline verbleibt, bis jemand sie in der Admin-Konsole entfernt. Ihre Maschinen erscheinen außerdem unter Machines im Panel, unter dem Namen, unter dem ssh sie erreicht, und Taildrop funktioniert dort in beide Richtungen mit deinen eigenen Geräten: Sende ihnen Dateien aus dem Panel, und was sie an die Bridge senden, landet wie alles andere in `~/Downloads`. Das Terminal-Äquivalent ist `omarchy tailscale bridge add|remove|list`.

## Andere VPNs

Tailscale und NordVPN haben Installationsprogramme unter _Install > Service_ (siehe [kommerzielle Apps und Dienste](22-commercial-apps-services.md)). Für ein VPN, das dir dein Arbeitgeber oder Anbieter als Konfigurationsdatei gibt, verwendest du NetworkManager direkt über das Terminal. Das Netzwerk-Panel listet keine VPN-Verbindungen auf, also erfolgt das Ein- und Ausschalten ebenfalls dort.

**WireGuard** braucht nichts Installiertes. Mit der `.conf`-Datei, die du erhalten hast:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Die Verbindung ist nach der Datei benannt. NetworkManager aktiviert die automatische Verbindung für den importierten Tunnel. Für eine Verbindung, die du von Hand starten willst, führe `nmcli connection modify work connection.autoconnect no` aus. Bewahre die ursprüngliche Konfigurationsdatei privat auf, da sie deinen privaten Schlüssel enthält.

**OpenVPN** benötigt zuerst das Plugin von NetworkManager, das nicht vorinstalliert ist:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` fragt nach dem Benutzernamen und dem Passwort, falls das VPN sie verlangt. `nmtui` kann beide Arten ebenfalls ein- und ausschalten, unter _Activate a connection_.

## Wenn es nicht mehr funktioniert

Bevor du neu startest, versuche, das problematische Teil allein neu zu starten: _Update > Hardware > Wi-Fi_ im Omarchy-Menü. Siehe [Fehlerbehebung](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Um zu prüfen, ob die Wi-Fi- und Bluetooth-Hardware überhaupt funktioniert, führe `omarchy rollcall` aus. Siehe [Funktioniert meine gesamte Hardware?](50-troubleshooting.md#is-all-my-hardware-working).
