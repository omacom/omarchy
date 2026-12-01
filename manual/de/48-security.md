# Sicherheit

Omarchy nimmt Sicherheit extrem ernst. Das soll ein Betriebssystem sein, mit dem du _echte Arbeit_ in der _echten Welt_ erledigen kannst. Wo der Verlust eines Laptops nicht zu einem Sicherheitsnotfall führen kann. Das tun wir also:

1. *Die vollständige Festplattenverschlüsselung ist immer aktiviert*: Das ist der wichtigste Schritt, um deine Daten physisch zu schützen. Wenn dein Computer verloren geht oder gestohlen wird, sind die Daten mit dem Standard LUKS (Linux Unified Key Setup) vollständig verschlüsselt.
2. *Die Firewall ist standardmäßig aktiviert*: Der gesamte eingehende Datenverkehr wird standardmäßig blockiert, mit wenigen Ausnahmen: Port 53317 für [LocalSend](https://localsend.org/); DNS-Anfragen an den eigenen Resolver des Computers unter der Docker-Bridge-Adresse (172.17.0.1), die aus den privaten Adressbereichen akzeptiert werden, die Docker seinen Containern zuweist; und Multicast-DNS (Port 5353), über das sich Drucker und andere Geräte in deinem Netzwerk gegenseitig finden können und das dort auch den Namen deines Computers bekannt gibt. Darüber hinaus behält die Firewall die Standardfreigaben von UFW für Ping, das Beziehen einer Adresse von deinem Router (DHCP) und die UPnP-Erkennung bei. Selbst ssh ist deaktiviert, bis du es über _Setup > Security > SSHD_ aktivierst; dadurch wird dein SSH-Schlüssel autorisiert, Passwort-Anmeldungen werden deaktiviert und erst dann wird Port 22 geöffnet (mit Ratenbegrenzung gegen Brute-Force-Angriffe). Wir schränken sogar den Docker-Zugriff mit dem [ufw-docker](https://github.com/chaifeng/ufw-docker)-Setup ein, um zu verhindern, dass deine Container versehentlich für die Welt offengelegt werden.
3. *Arch hat immer die neuesten Updates*: Arch, die zugrunde liegende Distribution, auf der Omarchy aufbaut, ist eine Rolling Distribution. Das bedeutet, dass jede Sicherheitslücke, die in einem beliebigen Paket entdeckt und behoben wird, schnell mit `omarchy-update` zur Installation verfügbar ist. So führst du immer die neuesten, sichersten Versionen von allem aus.
4. *Omarchy pflegt seine eigenen Pakete und seinen eigenen Mirror*: Omarchy verlässt sich standardmäßig nur auf Pakete aus Archs eigenen core/extra/multilib-Repositories (auf ARM-Rechnern denen von Arch Linux ARM) und seinem eigenen Omarchy Package Repository. Du kannst Software direkt aus dem AUR installieren, aber die Basisinstallation tut das nicht — nur wenige optionale Installationen, wie die Browser von Drittanbietern, beziehen etwas aus dem AUR.
5. *Cloudflare schützt uns vor DDoS*: Die Distributionsinfrastruktur von Omarchy — die ISOs, die Omarchy-Pakete, der Arch-Mirror — ist hinter Cloudflares gewaltigem DDoS-Schutzschild geschützt und wird auf deren CDN gehostet. Das sorgt für hervorragende Verfügbarkeit.

## Deine Passwörter ändern

Bei einer verschlüsselten Installation hast du zwei Passwörter: das eine, das die Festplatte beim Booten entsperrt, und das andere, mit dem du dich anmeldest und `sudo` verwendest. Bei der Einrichtung werden sie gleich gesetzt. _Update > Password_ im Omarchy-Menü ändert beide gleichzeitig, damit sie gleich bleiben: Es fragt nach dem aktuellen Festplattenpasswort, dann nach dem neuen, ändert das der Festplatte und setzt dann dein Anmeldepasswort passend dazu. Ohne Festplattenverschlüsselung ändert es nur dein Anmeldepasswort. Wird eine Änderung unterbrochen, führe _Update > Password_ erneut aus: Es fragt nach dem Passwort, das die Festplatte jetzt entsperrt, schließt die Änderung ab und setzt dein Anmeldepasswort darauf. Um das Passwort einer anderen verschlüsselten Festplatte zu ändern, führe `omarchy-drive-password` in einem Terminal aus.

## Einen Rechner weitergeben, den du bereits benutzt hast

Wenn du deinen Rechner an jemand anderen weitergibst, musst du ihn nicht neu installieren. Führe im Omarchy-Menü _Remove > Factory Reset_ aus, tippe zur Bestätigung `reset`, gib auf Aufforderung dein Passwort für die Festplattenverschlüsselung ein und starte neu. Dadurch wird jedes Benutzerkonto und alles in `/home` gelöscht, alle Pakete und Systemänderungen, die du seit der Installation vorgenommen hast, werden verworfen, und die Identität des Rechners wird gelöscht — Netzwerkverbindungen, Host-Schlüssel, einfach alles. Beim Neustart erscheint der Einrichtungsassistent vom ersten Start, bereit für seinen neuen Besitzer, seinen eigenen Namen, sein Passwort und sein Verschlüsselungspasswort einzugeben.

Das funktioniert, indem der Baseline-Snapshot wiederhergestellt wird, den das Installationsprogramm erstellt, und ist daher nur auf Rechnern verfügbar, die von der Omarchy-ISO installiert wurden. Und auf einer Festplatte, die ohne Verschlüsselung installiert wurde, wie es ältere Installationsprogramme erlaubten, ist ein Zurücksetzen ein Löschen und kein sicheres Überschreiben; wenn die Daten sensibel waren, mache stattdessen eine frische Installation.

## Passwortloses sudo

Manchmal willst du, dass `sudo` aufhört zu fragen, am häufigsten, wenn ein KI-Agent für dich eine lange Strecke Systemarbeit erledigt. _Setup > Security > Passwordless Sudo_ fragt, wie lange der Zugriff erlaubt sein soll: **15 Minuten**, **1 Stunde**, **1 Tag** oder **Dauerhaft**. Ein rotes Warnsymbol erscheint neben den anderen Indikatoren in der Menüleiste, solange der Zugriff aktiv ist. Klicke darauf oder führe den Befehl erneut aus, um den Zugriff zu deaktivieren. Du kannst auch deine eigene Anzahl von Minuten (von 1 bis 1440) mit `omarchy-sudo-passwordless 30` übergeben oder `omarchy-sudo-passwordless permanent` verwenden.

Der zeitlich begrenzte Zugriff läuft automatisch ab, auch unmittelbar nach dem Aufwachen aus einem Ruhezustand, der die Frist überschritten hat. Ein Neustart des Computers beendet ihn vorzeitig. Dauerhafter Zugriff überlebt Neustarts und bleibt aktiviert, bis du ihn deaktivierst.

Das Aktualisieren oder Entfernen des Einstellungspakets von Omarchy beendet jede vorübergehende Freigabe, bevor sich deren Ablaufunterstützung ändert. Wenn der Befehl einen Autorisierungs- oder Bereinigungsfehler meldet, behebe ihn, bevor du versuchst, eine weitere Freigabe zu aktivieren; ein Fehler bedeutet nicht, dass der passwortlose Zugriff inaktiv ist.

Sei dir bei dieser Sache im Klaren: Solange sie aktiviert ist, kann alles, was als dein Benutzer läuft, ohne Nachfrage alles als root tun. Das ist der ganze Sinn, und es ist auch das ganze Risiko.

## Passwortlose Anmeldung

Manche Rechner müssen starten, ohne dass jemand da ist, der das Festplattenpasswort eintippt: ein entfernter Rechner, ein Heimserver oder einer, den du einem Agenten übergeben hast. _Setup > Security > Passwordless Login_ legt einen Schlüssel, der die Festplatte entsperrt, in das Boot-Image, damit der Rechner direkt zu deinem Desktop bootet, für den **nächsten Start**, die **nächsten 3 Starts** oder **Immer**. Auch beim Aufwachen aus dem Ruhezustand fragt er nicht mehr nach deinem Passwort. Führe ihn erneut aus, um ihn zu deaktivieren; dadurch wird der Schlüssel von der Festplatte entfernt.

Solange sie aktiviert ist, schützt die Verschlüsselung den Rechner nicht mehr gegen jemanden, der ihn an sich nimmt: Der Schlüssel reist mit ihm. Aktiviere sie nur so lange, wie du sie brauchst.

## Signaturschlüssel

Der öffentliche Schlüssel für alle ISO-Signaturen und das Omarchy-Repo-Paket lautet `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bei openpgp.org überprüfen](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Das Paket `omarchy/omarchy-keyring` enthält ihn ebenfalls und wird verwendet, um alle möglichen Updates nahtlos auszurollen.

Du findest die Signatur für jede ISO-Version, indem du `.sig` an ihre URL anhängst, wie `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` oder `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
