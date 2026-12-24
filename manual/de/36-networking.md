# Netzwerk

Um dich mit Wi-Fi zu verbinden, klicke auf das Netzwerksymbol in der [oberen Leiste](09-the-top-bar.md) oder drücke `Super + Ctrl + N`. Dieses Panel sucht nach Wi-Fi-Netzwerken, zeigt die Signalstärke an und stellt die Verbindung her. Ethernet braucht überhaupt nichts: einstecken, und es funktioniert.

Wenn du lieber im Terminal bleibst, bietet dir `nmtui` dieselben Steuerelemente, und es gibt auch eine Befehlsgruppe `omarchy network`, die [unten](#networking-from-the-terminal) behandelt wird. Dahinter steckt NetworkManager, der Standard-Netzwerkdienst unter Linux.

## Anmeldung bei Hotel- und Flughafen-Wi-Fi

Hotels, Flughäfen und Cafés lassen dich oft ihrem Wi-Fi beitreten, blockieren aber das Internet, bis du dich angemeldet oder ihre Bedingungen auf einer Webseite akzeptiert hast. Omarchy bemerkt, wenn ein Netzwerk das tut.

1. Verbinde dich wie üblich über das Netzwerk-Panel (`Super + Ctrl + N`) mit dem Netzwerk.
2. Das Netzwerk ist als _Anmeldung erforderlich_ markiert, und das Panel zeigt eine Schaltfläche _Beim Netzwerk anmelden_. Klicke darauf.
3. Die Anmeldeseite des Netzwerks öffnet sich in einem kleinen schwebenden Fenster. Melde dich an oder akzeptiere die Bedingungen.
4. Das Fenster schließt sich von selbst, sobald du online bist.

Wenn du einen [Tailscale](#tailscale)-Exit-Node verwendest, pausiert Omarchy ihn, während du dich anmeldest, da die Anmeldeseite durch den Tunnel nicht erreicht werden kann, und schaltet denselben Exit-Node wieder ein, sobald du online bist. Eine Benachrichtigung sagt dir, wann es beides tut.

Wenn das Panel stattdessen _Eingeschränkter Internetzugang_ anzeigt, hat das Netzwerk keine Anmeldeseite anzubieten. Es ist verbunden, aber das Internet dahinter antwortet nicht.

## Dein Wi-Fi teilen

Statt ein langes Passwort laut vorzulesen, führe _Einrichtung > Netzwerk > QR Code_ im Omarchy-Menü (`Super + Space`) aus, während du im Wi-Fi bist. Das bringt einen QR Code auf den Bildschirm, den jede Handykamera scannen kann, um beizutreten. Es ist eines dieser Dinge, die du öfter nutzen wirst, als du erwartest, sobald du weißt, dass es da ist.

Wenn du das Passwort selbst brauchst, gibt `omarchy network password <interface>` es aus.

## Wi-Fi bei der Arbeit und an der Universität

Für eduroam oder Arbeits-Wi-Fi folge den Linux-Einrichtungsanweisungen deiner Institution. Verwende das Verbindungsprofil, das sie bereitstellt, oder konfiguriere in NetworkManager die Authentifizierungsmethode, das vertrauenswürdige Zertifikat und den Servernamen, die sie vorgibt.

Das Omarchy-Netzwerk-Panel und sein Wi-Fi-Befehl können ein PEAP/MSCHAPv2-Profil aus einem Benutzernamen und einer Passphrase erstellen. Beide lassen die Einstellungen für das Serverzertifikat leer, sodass dein Computer nicht überprüfen kann, ob das Netzwerk zu deiner Institution gehört.

## Versteckte Netzwerke

Ein Netzwerk, das seinen Namen nicht sendet, erscheint nicht in der Liste, also trittst du ihm per Name aus dem Terminal bei:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Wenn du dazu aufgefordert wirst, gib das Wi-Fi-Passwort ein. NetworkManager speichert die Verbindung für das nächste Mal.

## Eine statische IP über Ethernet

Ethernet erhält seine Adresse automatisch. Wenn du eine feste brauchst, etwa für einen Server oder ein Netzwerk ohne DHCP, richte sie über das Terminal ein:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` stellt die automatische Adressierung wieder her, und `omarchy network ethernet status` zeigt die Verbindungsgeschwindigkeit und die aktuelle Adresse an. Wenn du DNS mit `--dns` einstellst, behält das kabelgebundene Profil diese Einstellung. Um automatisches DNS im gesamten System wiederherzustellen, wähle _Einrichtung > Netzwerk > DNS > DHCP_.

## Netzwerk aus dem Terminal

Alles, was das Netzwerk-Panel tut, hat einen Befehl, und genau den verwendet auch dein Agent:

| Befehl | Was er tut |
| --- | --- |
| `omarchy network wifi status` | Funk, Verbindung, Signal, Band und IP |
| `omarchy network wifi list --rescan` | Netzwerke in der Nähe (`--known` für gespeicherte) |
| `omarchy network wifi connect <ssid>` | Einem Netzwerk beitreten |
| `omarchy network wifi disconnect` | Das aktuelle Netzwerk verlassen |
| `omarchy network wifi forget <ssid>` | Ein gespeichertes Netzwerk löschen |
| `omarchy network wifi on`, `off`, `toggle` | Das Wi-Fi-Funkmodul |
| `omarchy network ethernet status` | Kabelgebundene Schnittstellen, Verbindungsgeschwindigkeit und IP |
| `omarchy network ethernet static`, `dhcp` | Feste oder automatische Adresse |

Füge den meisten von ihnen `--json` hinzu, um eine Ausgabe zu erhalten, die ein Skript lesen kann.

## DNS

Omarchy verwendet die DNS-Server, die dein Netzwerk über DHCP bereitstellt. Du kannst das für den gesamten Rechner unter _Einrichtung > Netzwerk > DNS_ überschreiben, wo Cloudflare und Google einen Klick entfernt sind. Wähle _Custom_, um deine eigenen Server einzutippen.

Aus dem Terminal gibt `omarchy dns` den aktuellen Anbieter aus und `omarchy dns Cloudflare` stellt einen ein.

## Das Wi-Fi-Band festlegen

Wenn dein Router 2.4GHz, 5GHz und 6GHz unter demselben Netzwerknamen zusammenführt, klammert sich dein Laptop manchmal an das langsame Band. `omarchy network band` zeigt, auf welchem Band du bist, und `omarchy network band 5` legt es fest. Verwende `auto`, damit er wieder selbst wählen kann.

Das legt das Band fest und nicht einen bestimmten Access Point, sodass du weiterhin ganz normal zwischen APs wechselst.

## Wie schnell ist es?

_Auslöser > Geschwindigkeitstest > Netzwerk-Geschwindigkeitstest_ misst deine tatsächliche Upload- und Download-Geschwindigkeit mit einem Paar Anzeigeinstrumente. Aus dem Terminal ist es `omarchy network speedtest down` oder `up`. Es misst gegen Omarchys eigenen Dienst und zählt nur seine eigenen Testübertragungen, sodass andere gleichzeitig laufende Downloads das Ergebnis verlangsamen können, aber nicht zu ihm addiert werden. (Direkt daneben sitzt in diesem Menü ein Festplatten-Geschwindigkeitstest, falls du den anderen Engpass benchmarkst.)

## Deinen Computer umbenennen

Der Name deines Computers ist das, was andere Rechner im Netzwerk und in Tailscale sehen. Du hast ihn bei der Einrichtung ausgewählt, und du änderst ihn mit _Einrichtung > Netzwerk > Hostname_ im Omarchy-Menü oder mit `omarchy setup hostname workshop` in einem Terminal.

Ein Name kann Buchstaben, Zahlen und Bindestriche verwenden, bis zu 63 Zeichen, und darf nicht mit einem Bindestrich beginnen oder enden.

## Die Firewall

Die Firewall ist standardmäßig eingeschaltet und blockiert den gesamten eingehenden Datenverkehr, mit einer Ausnahme: Port 53317, damit das Teilen von Dateien mit LocalSend (siehe [GUIs](20-guis.md)) sofort funktioniert.

SSH, um dich remote auf diesem Rechner anzumelden, ist ausgeschaltet, bis du es mit _Einrichtung > Sicherheit > SSH > SSH-Anmeldungen zulassen_ einschaltest, was den Dienst startet, Port 22 ratenbegrenzt gegen Brute Force öffnet und einen Schlüssel autorisiert. Docker ist ebenfalls abgeriegelt, sodass Container sich nicht versehentlich der Welt aussetzen können. Siehe [Sicherheit](49-security.md#the-firewall) für die ganze Geschichte.

## Tailscale

[Tailscale](https://tailscale.com/) ist ein Mesh-VPN, das es einfach und sicher macht, all deine Computer und Server über das Internet zu erreichen. Installiere es mit _Installieren > Dienst > Tailscale_.

Das gibt dir ein Tailscale-Panel in der oberen Leiste, das dein Tailnet (Tailscales Name für dein privates Netzwerk aus Rechnern) verbindet und trennt, Konten wechselt und einen Exit-Node auswählt. Deine eigenen Rechner und Mullvad-Regionen tauchen beide in dieser Liste auf.

Das Panel durchsucht auch deine Rechner, und dort lebt Taildrop, Tailscales Dateiversand:

| Taste | Auf dem ausgewählten Rechner |
| --- | --- |
| `s` | Ihm Dateien senden |
| `c` | Seine IP kopieren |
| `n` | Seinen Namen kopieren |
| `d` | Seinen vollständigen DNS-Namen kopieren |

Das Terminal-Äquivalent ist `omarchy tailscale send <machine> [file...]`. An dich gesendete Dateien landen automatisch in `~/Downloads`, und die Benachrichtigung, die eine Ankunft ankündigt, wartet, bis du sie anklickst, um sie zu öffnen, oder sie verwirfst, sodass eine Datei, die auftaucht, während du weg bist, immer noch da ist, wenn du zurückkommst.

Die Installation fügt außerdem eine Web-App für die Tailscale-Admin-Konsole hinzu.

### Ein anderes Tailnet erreichen

Tailscale ist jeweils nur in einem Tailnet, sodass das Erreichen von Arbeitsrechnern aus deinem Heim-Tailnet bedeutet, hin und her zu wechseln. Eine Brücke erspart dir das. Wähle die andere Verbindung im Tailscale-Panel und drücke `b` (oder seine Brücken-Schaltfläche), melde dich im Browser bei ihr an, und ihre Rechner antworten über ssh unter `<machine>.<tailnet>.local`, während Tailscale bleibt, wo es ist:

```
ssh server.example.com.local
```

Das deckt alles ab, was über ssh läuft, wie git, rsync, scp und Remote-Terminals. Auch Git-Remotes wie `https://server.example.com/app.git` funktionieren, auf dem Standardport. Ihre Websites öffnen sich in Chromium, Chrome und Brave unter ihren eigenen Namen, wie `https://server.example.com` oder dem `ts.net`-Namen des Rechners, sobald der Browser nach dem Bridging neu startet, was Omarchy dir anbietet zu tun. Während die Brücke nicht aktiv ist, verbinden sich diese Sites direkt, sodass sie trotzdem öffnen, wenn Tailscale selbst in diesem Tailnet ist. Die Brücke taucht im anderen Tailnet als eigener Rechner auf, benannt nach diesem hier mit `-bridge` am Ende, und sie startet bei jeder Anmeldung erneut, bis du noch einmal `b` drückst. Das meldet sie ab, was sie in der Rechnerliste des anderen Tailnets als offline zurücklässt, bis jemand sie in der Admin-Konsole entfernt. Ihre Rechner tauchen auch unter Rechner im Panel auf, unter dem Namen, unter dem ssh sie erreicht, und Taildrop funktioniert dort mit deinen eigenen Geräten in beide Richtungen: Sende ihnen Dateien aus dem Panel, und was sie an die Brücke senden, landet wie alles andere in `~/Downloads`. Das Terminal-Äquivalent ist `omarchy tailscale bridge add|remove|list`.

## Andere VPNs

Tailscale und NordVPN haben Installer unter _Installieren > Dienst_ (siehe [kommerzielle Apps und Dienste](22-commercial-apps-services.md)). Für ein VPN, das dir dein Arbeitgeber oder Anbieter als Konfigurationsdatei aushändigt, verwendest du NetworkManager direkt aus dem Terminal. Das Netzwerk-Panel listet VPN-Verbindungen nicht auf, also geschieht das Ein- und Ausschalten auch dort.

**WireGuard** braucht nichts Installiertes. Mit der `.conf`-Datei, die du erhalten hast:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Die Verbindung ist nach der Datei benannt. NetworkManager aktiviert für den importierten Tunnel die automatische Verbindung. Für eine Verbindung, die du von Hand starten willst, führe `nmcli connection modify work connection.autoconnect no` aus. Bewahre die ursprüngliche Konfigurationsdatei privat auf, weil sie deinen privaten Schlüssel enthält.

**OpenVPN** braucht zuerst das Plugin von NetworkManager, das nicht vorinstalliert ist:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` fragt nach dem Benutzernamen und dem Passwort, falls das VPN sie verlangt. `nmtui` kann beide Arten ebenfalls ein- und ausschalten, unter _Eine Verbindung aktivieren_.

## Wenn es aufhört zu funktionieren

Bevor du neu startest, versuche, das betroffene Teil für sich neu zu starten: _Aktualisieren > Hardware > Wi-Fi_ im Omarchy-Menü. Siehe [Fehlerbehebung](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Um zu prüfen, ob die Wi-Fi- und Bluetooth-Hardware überhaupt funktioniert, führe `omarchy rollcall` aus. Siehe [funktioniert meine gesamte Hardware?](50-troubleshooting.md#is-all-my-hardware-working).
