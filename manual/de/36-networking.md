# Netzwerk

Um ins Wi-Fi zu kommen, klicke auf das Netzwerksymbol in der [oberen Leiste](09-the-top-bar.md) oder drücke `Super + Ctrl + N`. Dieses Panel sucht nach Wi-Fi-Netzwerken, zeigt die Signalstärke an und stellt die Verbindung her. Ethernet braucht überhaupt nichts: einstecken, und es funktioniert.

Wenn du lieber im Terminal bleibst, gibt dir `nmtui` dieselben Steuerelemente, und es gibt auch eine Befehlsgruppe `omarchy network`, die [unten](#networking-from-the-terminal) beschrieben wird. Dahinter steckt NetworkManager, der Standard-Netzwerkdienst unter Linux.

## Anmeldung bei Hotel- und Flughafen-Wi-Fi

Hotels, Flughäfen und Cafés lassen dich oft ihrem Wi-Fi beitreten, blockieren aber das Internet, bis du dich angemeldet oder ihre Bedingungen auf einer Webseite akzeptiert hast. Omarchy erkennt, wenn ein Netzwerk das tut.

1. Verbinde dich wie gewohnt über das Netzwerk-Panel (`Super + Ctrl + N`) mit dem Netzwerk.
2. Das Netzwerk ist als _Anmeldung erforderlich_ markiert, und das Panel zeigt eine Schaltfläche _Beim Netzwerk anmelden_. Klicke darauf.
3. Die Anmeldeseite des Netzwerks öffnet sich in einem kleinen schwebenden Fenster. Melde dich an oder akzeptiere die Bedingungen.
4. Das Fenster schließt sich von selbst, sobald du online bist.

Wenn du einen [Tailscale](#tailscale)-Exit-Node verwendest, pausiert Omarchy ihn, während du dich anmeldest, da die Anmeldeseite durch den Tunnel nicht erreicht werden kann, und schaltet denselben Exit-Node wieder ein, sobald du online bist. Eine Benachrichtigung sagt dir Bescheid, wenn es beides tut.

Wenn das Panel stattdessen _Eingeschränkter Internetzugang_ sagt, hat das Netzwerk keine Anmeldeseite anzubieten. Es ist verbunden, aber das Internet dahinter antwortet nicht.

## Dein Wi-Fi teilen

Anstatt ein langes Passwort laut vorzulesen, rufe _Einrichtung > Netzwerk > QR Code_ im Omarchy-Menü (`Super + Space`) auf, während du mit Wi-Fi verbunden bist. Damit erscheint ein QR-Code auf dem Bildschirm, den jede Handykamera scannen kann, um beizutreten. Das ist eines dieser Dinge, die du öfter verwenden wirst, als du erwartest, sobald du weißt, dass es da ist.

Wenn du das Passwort selbst brauchst, gibt `omarchy network password <interface>` es aus.

## Wi-Fi bei der Arbeit und an der Universität

Befolge für eduroam oder Wi-Fi bei der Arbeit die Linux-Einrichtungsanleitung deiner Institution. Verwende das von ihr bereitgestellte Verbindungsprofil oder konfiguriere die Authentifizierungsmethode, das vertrauenswürdige Zertifikat und den Servernamen, die sie vorgibt, in NetworkManager.

Das Omarchy-Netzwerk-Panel und sein Wi-Fi-Befehl können ein PEAP/MSCHAPv2-Profil aus einem Benutzernamen und einer Passphrase erstellen. Beide lassen die Einstellungen für das Serverzertifikat leer, sodass dein Computer nicht überprüfen kann, ob das Netzwerk zu deiner Institution gehört.

## Versteckte Netzwerke

Ein Netzwerk, das seinen Namen nicht sendet, steht nicht in der Liste, also trittst du ihm vom Terminal aus über seinen Namen bei:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Gib das Wi-Fi-Passwort ein, wenn du dazu aufgefordert wirst. NetworkManager speichert die Verbindung für das nächste Mal.

## Eine statische IP über Ethernet

Ethernet erhält seine Adresse automatisch. Wenn du eine feste brauchst, etwa für einen Server oder ein Netzwerk ohne DHCP, richte sie vom Terminal aus ein:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` stellt die automatische Adressierung wieder her, und `omarchy network ethernet status` zeigt die Verbindungsgeschwindigkeit und die aktuelle Adresse. Wenn du DNS mit `--dns` festlegst, behält das kabelgebundene Profil diese Einstellung. Um automatisches DNS systemweit wiederherzustellen, wähle _Einrichtung > Netzwerk > DNS > DHCP_.

## Netzwerk aus dem Terminal

Alles, was das Netzwerk-Panel tut, gibt es als Befehl, und genau den verwendet auch dein Agent:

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

Omarchy verwendet das DNS, das dein Netzwerk über DHCP ausliefert. Du kannst das für den gesamten Rechner unter _Einrichtung > Netzwerk > DNS_ überschreiben, wo Cloudflare und Google einen Klick entfernt sind. Wähle _Benutzerdefiniert_, um deine eigenen Server einzugeben.

Vom Terminal aus gibt `omarchy dns` den aktuellen Anbieter aus, und `omarchy dns Cloudflare` legt einen fest.

## Das Wi-Fi-Band fixieren

Wenn dein Router 2.4GHz, 5GHz und 6GHz unter demselben Netzwerknamen zusammenfasst, klammert sich dein Laptop manchmal an das langsame Band. `omarchy network band` zeigt, auf welchem Band du dich befindest, und `omarchy network band 5` fixiert es. Verwende `auto`, damit es wieder selbst wählen kann.

Damit wird das Band fixiert und nicht ein bestimmter Access Point, sodass du weiterhin normal zwischen APs roamst.

## Wie schnell ist es?

_Aktualisierung > Geschwindigkeitstest > Netzwerk-Geschwindigkeitstest_ misst deine tatsächliche Upload- und Download-Geschwindigkeit mit einem Paar Zeigerinstrumenten. Vom Terminal aus ist es `omarchy network speedtest down` oder `up`. Es misst gegen Omarchys eigenen Dienst und zählt nur seine eigenen Testübertragungen, sodass andere Downloads, die gleichzeitig laufen, das Ergebnis verlangsamen können, aber nicht dazu gezählt werden. (Direkt daneben sitzt in diesem Menü ein Festplatten-Geschwindigkeitstest, falls du den anderen Flaschenhals benchmarken willst.)

## Deinen Computer umbenennen

Der Name deines Computers ist das, was andere Rechner im Netzwerk und in Tailscale sehen. Du hast ihn während der Einrichtung gewählt und änderst ihn mit _Einrichtung > Netzwerk > Hostname_ im Omarchy-Menü oder mit `omarchy setup hostname workshop` in einem Terminal.

Ein Name kann Buchstaben, Zahlen und Bindestriche verwenden, bis zu 63 Zeichen lang sein und nicht mit einem Bindestrich beginnen oder enden.

## Die Firewall

Die Firewall ist standardmäßig eingeschaltet und blockiert den gesamten eingehenden Datenverkehr, mit einer Ausnahme: Port 53317, damit die LocalSend-Dateifreigabe (siehe [GUIs](20-guis.md)) sofort funktioniert.

SSH, um dich remote bei diesem Rechner anzumelden, ist ausgeschaltet, bis du es mit _Einrichtung > Sicherheit > SSHD_ einschaltest, was den Dienst startet, Port 22 mit Ratenbegrenzung gegen Brute-Force öffnet und einen Schlüssel autorisiert. Docker ist ebenfalls abgeriegelt, damit Container sich nicht versehentlich der Welt aussetzen können. Siehe [Sicherheit](49-security.md#the-firewall) für die ganze Geschichte.

## Tailscale

[Tailscale](https://tailscale.com/) ist ein Mesh-VPN, das es einfach und sicher macht, alle deine Computer und Server über das Internet zu erreichen. Installiere es mit _Installieren > Dienst > Tailscale_.

Damit bekommst du ein Tailscale-Panel in der oberen Leiste, das dein Tailnet (Tailscales Name für dein privates Netzwerk aus Rechnern) verbindet und trennt, Konten wechselt und einen Exit-Node auswählt. Deine eigenen Rechner und Mullvad-Regionen erscheinen beide in dieser Liste.

Das Panel durchsucht auch deine Rechner, und dort befindet sich Taildrop, Tailscales Dateiversand:

| Taste | Auf dem ausgewählten Rechner |
| --- | --- |
| `s` | Dateien an ihn senden |
| `c` | Seine IP kopieren |
| `n` | Seinen Namen kopieren |
| `d` | Seinen vollständigen DNS-Namen kopieren |

Das Terminal-Äquivalent ist `omarchy tailscale send <machine> [file...]`. An dich gesendete Dateien landen automatisch in `~/Downloads`, und die Benachrichtigung, die eine Ankunft ankündigt, wartet, bis du sie anklickst, um sie zu öffnen, oder sie verwirfst, sodass eine Datei, die eintrifft, während du weg bist, noch da ist, wenn du zurückkommst.

Die Installation fügt außerdem eine Web-App für die Tailscale-Admin-Konsole hinzu.

## Andere VPNs

Tailscale und NordVPN haben Installationsprogramme unter _Installieren > Dienst_ (siehe [kommerzielle Apps und Dienste](22-commercial-apps-services.md)). Für ein VPN, das dir dein Arbeitgeber oder Anbieter als Konfigurationsdatei zur Verfügung stellt, verwendest du NetworkManager direkt vom Terminal aus. Das Netzwerk-Panel listet VPN-Verbindungen nicht auf, sodass das Ein- und Ausschalten auch dort erfolgt.

**WireGuard** braucht nichts Installiertes. Mit der `.conf`-Datei, die du erhalten hast:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Die Verbindung wird nach der Datei benannt. NetworkManager aktiviert die automatische Verbindung für den importierten Tunnel. Für eine Verbindung, die du von Hand starten willst, führe `nmcli connection modify work connection.autoconnect no` aus. Halte die ursprüngliche Konfigurationsdatei unter Verschluss, weil sie deinen privaten Schlüssel enthält.

**OpenVPN** braucht zuerst das NetworkManager-Plugin, das nicht vorinstalliert ist:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` fragt nach dem Benutzernamen und dem Passwort, falls das VPN sie verlangt. `nmtui` kann beide Arten ebenfalls ein- und ausschalten, unter _Eine Verbindung aktivieren_.

## Wenn es nicht mehr funktioniert

Bevor du neu startest, versuche, das betroffene Teil für sich allein neu zu starten: _Aktualisierung > Hardware > Wi-Fi_ im Omarchy-Menü. Siehe [Fehlerbehebung](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Um zu prüfen, ob die Wi-Fi- und Bluetooth-Hardware überhaupt funktioniert, führe `omarchy rollcall` aus. Siehe [Funktioniert meine gesamte Hardware?](50-troubleshooting.md#is-all-my-hardware-working).
