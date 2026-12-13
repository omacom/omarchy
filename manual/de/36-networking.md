# Netzwerk

Um ins Wi-Fi zu gelangen, klicke auf das Netzwerksymbol in der [oberen Leiste](09-the-top-bar.md) oder drücke `Super + Ctrl + N`. Dieses Panel sucht nach Wi-Fi-Netzwerken, zeigt die Signalstärke an und stellt die Verbindung her. Für Ethernet ist überhaupt nichts nötig: Einstecken, und es funktioniert.

Wenn du lieber im Terminal bleibst, bietet dir `nmtui` die gleichen Steuerelemente, und es gibt auch eine `omarchy network`-Befehlsgruppe, die [unten](#networking-from-the-terminal) beschrieben wird. Dahinter steckt NetworkManager, der Standard-Netzwerkdienst unter Linux.

## Anmeldung bei Hotel- und Flughafen-Wi-Fi

Hotels, Flughäfen und Cafés lassen dich oft ihrem Wi-Fi beitreten, blockieren aber das Internet, bis du dich auf einer Webseite angemeldet oder ihre Bedingungen akzeptiert hast. Omarchy bemerkt, wenn ein Netzwerk das tut.

1. Verbinde dich wie gewohnt über das Netzwerk-Panel (`Super + Ctrl + N`) mit dem Netzwerk.
2. Das Netzwerk ist als _Sign-in required_ markiert, und das Panel zeigt eine Schaltfläche _Sign into network_. Klicke darauf.
3. Die Anmeldeseite des Netzwerks öffnet sich in einem kleinen schwebenden Fenster. Melde dich an oder akzeptiere die Bedingungen.
4. Das Fenster schließt sich von selbst, sobald du online bist.

Wenn du einen [Tailscale](#tailscale)-Exit-Node verwendest, pausiert Omarchy ihn, während du dich anmeldest, da die Anmeldeseite durch den Tunnel nicht erreicht werden kann, und schaltet denselben Exit-Node wieder ein, sobald du online bist. Eine Benachrichtigung informiert dich in beiden Fällen.

Wenn das Panel stattdessen _Limited internet access_ anzeigt, hat das Netzwerk keine Anmeldeseite anzubieten. Es ist verbunden, aber das Internet dahinter antwortet nicht.

## Dein Wi-Fi teilen

Anstatt ein langes Passwort laut vorzulesen, führe _Setup > Network > QR Code_ im Omarchy-Menü (`Super + Space`) aus, während du mit Wi-Fi verbunden bist. Damit erscheint ein QR Code auf dem Bildschirm, den jede Handykamera scannen kann, um beizutreten. Das ist eines dieser Dinge, die du öfter nutzen wirst, als du erwartest, sobald du weißt, dass es sie gibt.

Wenn du das Passwort selbst brauchst, gibt `omarchy network password <interface>` es aus.

## Wi-Fi bei der Arbeit und an der Universität

Für eduroam oder Arbeits-Wi-Fi befolge die Linux-Einrichtungsanweisungen deiner Einrichtung. Verwende das von ihr bereitgestellte Verbindungsprofil oder konfiguriere die Authentifizierungsmethode, das vertrauenswürdige Zertifikat und den Servernamen, die sie in NetworkManager angibt.

Das Omarchy-Netzwerk-Panel und sein Wi-Fi-Befehl können aus einem Benutzernamen und einer Passphrase ein PEAP/MSCHAPv2-Profil erstellen. Beide lassen die Einstellungen für das Serverzertifikat leer, sodass dein Computer nicht überprüfen kann, ob das Netzwerk zu deiner Einrichtung gehört.

## Versteckte Netzwerke

Ein Netzwerk, das seinen Namen nicht sendet, erscheint nicht in der Liste, also trittst du ihm über das Terminal mit Namen bei:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Gib bei Aufforderung das Wi-Fi-Passwort ein. NetworkManager speichert die Verbindung für das nächste Mal.

## Eine statische IP über Ethernet

Ethernet erhält seine Adresse automatisch. Wenn du eine feste brauchst, etwa für einen Server oder ein Netzwerk ohne DHCP, lege sie über das Terminal fest:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` stellt die automatische Adressierung wieder her, und `omarchy network ethernet status` zeigt die Verbindungsgeschwindigkeit und die aktuelle Adresse an. Wenn du DNS mit `--dns` festlegst, behält das kabelgebundene Profil diese Einstellung. Um automatisches DNS im gesamten System wiederherzustellen, wähle _Setup > Network > DNS > DHCP_.

## Netzwerk über das Terminal

Alles, was das Netzwerk-Panel tut, gibt es auch als Befehl, und genau den verwendet auch dein Agent:

| Befehl | Was er tut |
| --- | --- |
| `omarchy network wifi status` | Funk, Verbindung, Signal, Band und IP |
| `omarchy network wifi list --rescan` | Netzwerke in der Nähe (`--known` für gespeicherte) |
| `omarchy network wifi connect <ssid>` | Einem Netzwerk beitreten |
| `omarchy network wifi disconnect` | Das aktuelle Netzwerk verlassen |
| `omarchy network wifi forget <ssid>` | Ein gespeichertes Netzwerk löschen |
| `omarchy network wifi on`, `off`, `toggle` | Der Wi-Fi-Funk |
| `omarchy network ethernet status` | Kabelgebundene Schnittstellen, Verbindungsgeschwindigkeit und IP |
| `omarchy network ethernet static`, `dhcp` | Feste oder automatische Adresse |

Füge den meisten von ihnen `--json` hinzu, um eine Ausgabe zu erhalten, die ein Skript lesen kann.

## DNS

Omarchy verwendet den DNS, den dein Netzwerk per DHCP bereitstellt. Du kannst das für den gesamten Rechner unter _Setup > Network > DNS_ überschreiben, wo Cloudflare und Google nur einen Klick entfernt sind. Wähle _Custom_, um deine eigenen Server einzugeben.

Vom Terminal aus gibt `omarchy dns` den aktuellen Anbieter aus, und `omarchy dns Cloudflare` legt einen fest.

## Das Wi-Fi-Band festlegen

Wenn dein Router 2.4GHz, 5GHz und 6GHz unter demselben Netzwerknamen zusammenfasst, klammert sich dein Laptop manchmal an das langsame Band. `omarchy network band` zeigt an, auf welchem Band du dich befindest, und `omarchy network band 5` legt es fest. Verwende `auto`, damit es wieder selbst wählen kann.

Damit wird das Band festgelegt und nicht ein bestimmter Zugangspunkt, sodass du weiterhin normal zwischen APs roamst.

## Wie schnell ist es?

_Trigger > Speed Test > Network Speed Test_ misst deine tatsächliche Geschwindigkeit beim Hoch- und Herunterladen mit einem Paar von Skalen. Vom Terminal aus ist es `omarchy network speedtest down` oder `up`. Es misst gegen Omarchys eigenen Dienst und zählt nur seine eigenen Testübertragungen, sodass andere gleichzeitig laufende Downloads das Ergebnis verlangsamen können, aber nicht dazu addiert werden. (Direkt daneben in diesem Menü gibt es einen Festplatten-Geschwindigkeitstest, falls du den anderen Engpass benchmarken willst.)

## Deinen Computer umbenennen

Der Name deines Computers ist das, was andere Maschinen im Netzwerk und in Tailscale sehen. Du hast ihn bei der Einrichtung ausgewählt und änderst ihn mit _Setup > Network > Hostname_ im Omarchy-Menü oder mit `omarchy setup hostname workshop` in einem Terminal.

Ein Name darf Buchstaben, Zahlen und Bindestriche verwenden, bis zu 63 Zeichen lang sein und nicht mit einem Bindestrich beginnen oder enden.

## Die Firewall

Die Firewall ist standardmäßig eingeschaltet und blockiert den gesamten eingehenden Datenverkehr, mit einer Ausnahme: Port 53317, damit das Teilen von Dateien mit LocalSend (siehe [GUIs](20-guis.md)) sofort funktioniert.

SSH, um dich aus der Ferne bei dieser Maschine anzumelden, ist ausgeschaltet, bis du es mit _Setup > Security > SSH > Allow SSH Logins_ einschaltest, was den Dienst startet, Port 22 ratenbegrenzt gegen Brute-Force öffnet und einen Schlüssel autorisiert. Auch Docker ist abgeriegelt, sodass Container sich nicht versehentlich der Welt aussetzen können. Die ganze Geschichte findest du unter [Sicherheit](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) ist ein Mesh-VPN, das es einfach und sicher macht, all deine Computer und Server über das Internet zu erreichen. Installiere es mit _Install > Service > Tailscale_.

Damit bekommst du ein Tailscale-Panel in der oberen Leiste, das dein Tailnet (Tailscales Name für dein privates Netzwerk von Maschinen) verbindet und trennt, Konten wechselt und einen Exit-Node auswählt. Sowohl deine eigenen Maschinen als auch Mullvad-Regionen erscheinen in dieser Liste.

Das Panel durchsucht auch deine Maschinen, und dort befindet sich Taildrop, Tailscales Funktion zum Senden von Dateien:

| Taste | Bei der ausgewählten Maschine |
| --- | --- |
| `s` | Ihr Dateien senden |
| `c` | Ihre IP kopieren |
| `n` | Ihren Namen kopieren |
| `d` | Ihren vollständigen DNS-Namen kopieren |

Das Terminal-Äquivalent ist `omarchy tailscale send <machine> [file...]`. An dich gesendete Dateien landen automatisch in `~/Downloads`, und die Benachrichtigung, die eine Ankunft ankündigt, wartet, bis du sie anklickst, um sie zu öffnen, oder sie verwirfst, sodass eine Datei, die eintrifft, während du weg bist, immer noch da ist, wenn du zurückkommst.

Die Installation fügt außerdem eine Web-App für die Tailscale-Administrationskonsole hinzu.

## Andere VPNs

Tailscale und NordVPN haben Installationsprogramme unter _Install > Service_ (siehe [kommerzielle Apps und Dienste](22-commercial-apps-services.md)). Für ein VPN, das dir dein Arbeitgeber oder Anbieter als Konfigurationsdatei gibt, verwendest du NetworkManager direkt vom Terminal aus. Das Netzwerk-Panel listet keine VPN-Verbindungen auf, sodass das Ein- und Ausschalten ebenfalls dort geschieht.

**WireGuard** braucht nichts Installiertes. Mit der `.conf`-Datei, die du erhalten hast:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Die Verbindung wird nach der Datei benannt. NetworkManager aktiviert die automatische Verbindung für den importierten Tunnel. Für eine Verbindung, die du von Hand starten willst, führe `nmcli connection modify work connection.autoconnect no` aus. Halte die ursprüngliche Konfigurationsdatei privat, weil sie deinen privaten Schlüssel enthält.

**OpenVPN** braucht zuerst NetworkManagers Plugin, das nicht vorinstalliert ist:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` fragt nach Benutzername und Passwort, falls das VPN sie verlangt. `nmtui` kann beide Arten ebenfalls ein- und ausschalten, unter _Activate a connection_.

## Wenn es nicht mehr funktioniert

Bevor du neu startest, versuche, das betroffene Teil für sich allein neu zu starten: _Update > Hardware > Wi-Fi_ im Omarchy-Menü. Siehe [Fehlerbehebung](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Um zu prüfen, ob die Wi-Fi- und Bluetooth-Hardware überhaupt funktioniert, führe `omarchy rollcall` aus. Siehe [Funktioniert meine gesamte Hardware?](50-troubleshooting.md#is-all-my-hardware-working).
