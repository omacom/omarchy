# Netzwerk

Um dich mit einem Wi-Fi zu verbinden, klicke auf das Netzwerksymbol in der [oberen Leiste](09-the-top-bar.md) oder drücke `Super + Ctrl + N`. Dieses Panel sucht nach Wi-Fi-Netzwerken, zeigt die Signalstärke an und stellt die Verbindung her. Ethernet braucht überhaupt nichts: einstecken, und es läuft.

Wenn du lieber im Terminal bleibst, bietet dir `nmtui` dieselben Bedienelemente, und es gibt auch eine Befehlsgruppe `omarchy network`, die [unten](#networking-from-the-terminal) beschrieben wird. Dahinter steckt NetworkManager, der Standard-Netzwerkdienst unter Linux.

## Anmeldung bei Hotel- und Flughafen-Wi-Fi

Hotels, Flughäfen und Cafés lassen dich oft ihrem Wi-Fi beitreten, blockieren aber das Internet, bis du dich auf einer Webseite angemeldet oder ihre Bedingungen akzeptiert hast. Omarchy erkennt, wenn ein Netzwerk das tut.

1. Verbinde dich wie üblich über das Netzwerk-Panel (`Super + Ctrl + N`) mit dem Netzwerk.
2. Das Netzwerk ist als _Anmeldung erforderlich_ markiert, und das Panel zeigt eine Schaltfläche _Beim Netzwerk anmelden_. Klicke darauf.
3. Die Anmeldeseite des Netzwerks öffnet sich in einem kleinen schwebenden Fenster. Melde dich an oder akzeptiere die Bedingungen.
4. Das Fenster schließt sich von selbst, sobald du online bist.

Wenn du einen [Tailscale](#tailscale)-Exit-Node verwendest, pausiert Omarchy ihn, während du dich anmeldest, da die Anmeldeseite durch den Tunnel nicht erreichbar ist, und schaltet denselben Exit-Node wieder ein, sobald du online bist. Eine Benachrichtigung informiert dich über beides.

Wenn das Panel stattdessen _Eingeschränkter Internetzugang_ anzeigt, hat das Netzwerk keine Anmeldeseite anzubieten. Es ist verbunden, aber das Internet dahinter antwortet nicht.

## Dein Wi-Fi teilen

Statt ein langes Passwort laut vorzulesen, führe _Setup > Netzwerk > QR Code_ im Omarchy-Menü (`Super + Space`) aus, während du mit einem Wi-Fi verbunden bist. Dadurch erscheint ein QR-Code auf dem Bildschirm, den jede Handykamera scannen kann, um sich zu verbinden. Es ist eines dieser Dinge, die du öfter nutzen wirst, als du erwartest, sobald du weißt, dass es sie gibt.

Wenn du das Passwort selbst brauchst, gibt `omarchy network password <interface>` es aus.

## Wi-Fi bei der Arbeit und an der Universität

Für eduroam oder Wi-Fi bei der Arbeit folge den Linux-Einrichtungsanweisungen deiner Einrichtung. Verwende das von ihr bereitgestellte Verbindungsprofil oder konfiguriere in NetworkManager die Authentifizierungsmethode, das vertrauenswürdige Zertifikat und den Servernamen, die sie vorgibt.

Das Omarchy-Netzwerk-Panel und sein Wi-Fi-Befehl können aus einem Benutzernamen und einer Passphrase ein PEAP/MSCHAPv2-Profil erstellen. Beide lassen die Einstellungen für das Serverzertifikat leer, sodass dein Computer nicht überprüfen kann, ob das Netzwerk zu deiner Einrichtung gehört.

## Versteckte Netzwerke

Ein Netzwerk, das seinen Namen nicht sendet, erscheint nicht in der Liste, also verbindest du dich über das Terminal anhand des Namens:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Wenn du dazu aufgefordert wirst, gib das Wi-Fi-Passwort ein. NetworkManager speichert die Verbindung für das nächste Mal.

## Eine statische IP über Ethernet

Ethernet erhält seine Adresse automatisch. Wenn du eine feste brauchst, etwa für einen Server oder ein Netzwerk ohne DHCP, lege sie über das Terminal fest:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` stellt die automatische Adressierung wieder her, und `omarchy network ethernet status` zeigt die Verbindungsgeschwindigkeit und die aktuelle Adresse an. Wenn du DNS mit `--dns` festlegst, behält das kabelgebundene Profil diese Einstellung bei. Um systemweit automatisches DNS wiederherzustellen, wähle _Setup > Netzwerk > DNS > DHCP_.

## Netzwerk über das Terminal

Alles, was das Netzwerk-Panel tut, gibt es auch als Befehl, und genau den verwendet auch dein Agent:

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

Omarchy verwendet das DNS, das dein Netzwerk über DHCP ausliefert. Du kannst das für den gesamten Rechner unter _Setup > Netzwerk > DNS_ überschreiben, wo Cloudflare und Google nur einen Klick entfernt sind. Wähle _Benutzerdefiniert_, um deine eigenen Server einzugeben.

Über das Terminal gibt `omarchy dns` den aktuellen Anbieter aus, und `omarchy dns Cloudflare` legt einen fest.

## Das Wi-Fi-Band festlegen

Wenn dein Router 2.4GHz, 5GHz und 6GHz unter demselben Netzwerknamen zusammenfasst, klammert sich dein Laptop manchmal an das langsame Band. `omarchy network band` zeigt an, auf welchem Band du bist, und `omarchy network band 5` fixiert es. Verwende `auto`, damit er wieder selbst wählen darf.

Dadurch wird das Band statt eines bestimmten Access Points fixiert, sodass du weiterhin ganz normal zwischen APs roamen kannst.

## Wie schnell ist es?

_Auslöser > Geschwindigkeitstest > Netzwerk_ misst deine tatsächliche Upload- und Download-Geschwindigkeit mit zwei Tachos. Über das Terminal geht das mit `omarchy network speedtest down` oder `up`. Gemessen wird gegen Omarchys eigenen Dienst, und gezählt werden nur seine eigenen Testübertragungen, sodass andere gleichzeitig laufende Downloads das Ergebnis zwar verlangsamen können, aber nicht dazugezählt werden. (Direkt daneben sitzt in diesem Menü ein Geschwindigkeitstest für die Festplatte, falls du den anderen Engpass benchmarken willst.)

## Deinen Computer umbenennen

Der Name deines Computers ist das, was andere Rechner im Netzwerk und in Tailscale sehen. Du hast ihn bei der Einrichtung gewählt und änderst ihn mit _Setup > Netzwerk > Hostname_ im Omarchy-Menü oder mit `omarchy setup hostname workshop` in einem Terminal.

Ein Name darf Buchstaben, Zahlen und Bindestriche enthalten, bis zu 63 Zeichen lang sein und nicht mit einem Bindestrich beginnen oder enden.

## Die Firewall

Die Firewall ist standardmäßig eingeschaltet und blockiert den gesamten eingehenden Datenverkehr, mit einer Ausnahme: Port 53317, damit das Teilen von Dateien mit LocalSend (siehe [GUIs](20-guis.md)) sofort funktioniert.

SSH, um dich aus der Ferne bei diesem Rechner anzumelden, ist ausgeschaltet, bis du es mit _Setup > Sicherheit > SSH > Anmeldungen erlauben_ einschaltest, was den Dienst startet, Port 22 mit Ratenbegrenzung gegen Brute-Force öffnet und einen Schlüssel autorisiert. Docker ist ebenfalls abgeriegelt, damit Container sich nicht versehentlich der Welt aussetzen. Die ganze Geschichte findest du unter [Sicherheit](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) ist ein Mesh-VPN, das es einfach und sicher macht, alle deine Computer und Server über das Internet zu erreichen. Installiere es mit _Installieren > Dienst > Tailscale_.

Dadurch erhältst du ein Tailscale-Panel in der oberen Leiste, das dein Tailnet (so nennt Tailscale dein privates Netzwerk aus Rechnern) verbindet und trennt, zwischen Konten wechselt und einen Exit-Node auswählt. Deine eigenen Rechner und Mullvad-Regionen erscheinen beide in dieser Liste.

Das Panel durchsucht auch deine Rechner, und dort befindet sich Taildrop, Tailscales Funktion zum Senden von Dateien:

| Taste | Beim ausgewählten Rechner |
| --- | --- |
| `s` | Dateien an ihn senden |
| `c` | Seine IP kopieren |
| `n` | Seinen Namen kopieren |
| `d` | Seinen vollständigen DNS-Namen kopieren |

Das Terminal-Äquivalent ist `omarchy tailscale send <machine> [file...]`. An dich gesendete Dateien landen automatisch in `~/Downloads`, und die Benachrichtigung, die eine Ankunft meldet, wartet, bis du sie anklickst, um sie zu öffnen, oder sie verwirfst, sodass eine Datei, die eintrifft, während du weg bist, noch da ist, wenn du zurückkommst.

Die Installation fügt auch eine Web-App für die Tailscale-Admin-Konsole hinzu.

### Ein anderes Tailnet erreichen

Tailscale ist jeweils nur mit einem Tailnet verbunden, sodass das Erreichen von Arbeitsrechnern von deinem Heim-Tailnet aus bedeutet, hin und her zu wechseln. Eine Bridge erspart dir das. Wähle die andere Verbindung im Tailscale-Panel und drücke `b` (oder deren Bridge-Schaltfläche), melde dich im Browser bei ihr an, und ihre Rechner antworten über ssh unter `<machine>.<tailnet>.local`, während Tailscale bleibt, wo es ist:

```
ssh server.example.com.local
```

Das deckt alles ab, was über ssh läuft, wie git, rsync, scp und Remote-Terminals. Git-Remotes wie `https://server.example.com/app.git` funktionieren ebenfalls, über den Standardport. Ihre Websites öffnen sich in Chromium, Chrome und Brave unter ihren eigenen Namen, wie `https://server.example.com` oder dem `ts.net`-Namen des Rechners, sobald der Browser nach dem Bridging neu startet, was Omarchy dir anbietet zu übernehmen. Während die Bridge nicht läuft, verbinden sich diese Websites direkt, sodass sie sich weiterhin öffnen, wenn Tailscale selbst mit diesem Tailnet verbunden ist. Die Bridge erscheint im anderen Tailnet als eigener Rechner, benannt nach diesem hier mit `-bridge` am Ende, und sie startet bei jeder Anmeldung erneut, bis du noch einmal `b` drückst. Dadurch wird sie abgemeldet, was sie in der Rechnerliste des anderen Tailnets als offline zurücklässt, bis jemand sie in der Admin-Konsole entfernt. Ihre Rechner erscheinen auch unter Maschinen im Panel, unter dem Namen, unter dem ssh sie erreicht, und Taildrop funktioniert dort mit deinen eigenen Geräten in beide Richtungen: Sende ihnen Dateien aus dem Panel, und was sie an die Bridge senden, landet wie alles andere in `~/Downloads`. Das Terminal-Äquivalent ist `omarchy tailscale bridge add|remove|list`.

## Andere VPNs

Tailscale und NordVPN haben Installationsprogramme unter _Installieren > Dienst_ (siehe [kommerzielle Apps und Dienste](22-commercial-apps-services.md)). Für ein VPN, das dein Arbeitgeber oder Anbieter dir als Konfigurationsdatei übergibt, verwendest du NetworkManager direkt über das Terminal. Das Netzwerk-Panel listet keine VPN-Verbindungen auf, sodass das Ein- und Ausschalten ebenfalls dort geschieht.

**WireGuard** braucht nichts Installiertes. Mit der `.conf`-Datei, die du erhalten hast:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Die Verbindung wird nach der Datei benannt. NetworkManager aktiviert die automatische Verbindung für den importierten Tunnel. Für eine Verbindung, die du von Hand starten willst, führe `nmcli connection modify work connection.autoconnect no` aus. Bewahre die ursprüngliche Konfigurationsdatei privat auf, weil sie deinen privaten Schlüssel enthält.

**OpenVPN** braucht zuerst das NetworkManager-Plugin, das nicht vorinstalliert ist:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` fragt nach Benutzername und Passwort, falls das VPN sie verlangt. `nmtui` kann beide Arten ebenfalls ein- und ausschalten, unter _Eine Verbindung aktivieren_.

## Wenn es nicht mehr funktioniert

Bevor du neu startest, versuche, das betroffene Teil für sich allein neu zu starten: _Update > Hardware > Wi-Fi_ im Omarchy-Menü. Siehe [Fehlerbehebung](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Um zu prüfen, ob die Wi-Fi- und Bluetooth-Hardware überhaupt funktioniert, führe `omarchy rollcall` aus. Siehe [Funktioniert meine gesamte Hardware?](50-troubleshooting.md#is-all-my-hardware-working).
