# Sicherheit

Omarchy nimmt Sicherheit extrem ernst. Dies soll ein Betriebssystem sein, mit dem du _echte Arbeit_ in der _echten Welt_ erledigen kannst. Wo ein verlorener Laptop nicht zu einem Sicherheitsnotfall führen kann. Also tun wir Folgendes:

1. *Festplattenverschlüsselung ist immer aktiv*: Dies ist der wichtigste Schritt, um deine Daten physisch zu schützen. Wenn dein Computer verloren geht oder gestohlen wird, sind die Daten mit dem Standard LUKS (Linux Unified Key Setup) vollständig verschlüsselt.
2. *Firewall ist standardmäßig aktiviert*: Der gesamte eingehende Datenverkehr ist standardmäßig blockiert, mit wenigen Ausnahmen: Port 53317 für [LocalSend](https://localsend.org/); DNS-Anfragen an den eigenen Resolver des Computers unter der Docker-Bridge-Adresse (172.17.0.1), akzeptiert aus den privaten Adressbereichen, die Docker seinen Containern zuweist; und Multicast-DNS (Port 5353), das Druckern und anderen Geräten in deinem Netzwerk ermöglicht, sich gegenseitig zu finden, und dort auch den Namen deines Computers bekannt gibt. Darüber hinaus behält die Firewall die Standardfreigaben von UFW für Ping, das Beziehen einer Adresse von deinem Router (DHCP) und UPnP-Erkennung bei. Selbst ssh ist deaktiviert, bis du es über _Setup > Security > SSHD_ aktivierst, was deinen SSH-Schlüssel autorisiert, Passwortanmeldungen deaktiviert und erst dann Port 22 öffnet (gegen Brute-Force-Angriffe ratenbegrenzt). Wir schränken sogar den Docker-Zugriff mit dem [ufw-docker](https://github.com/chaifeng/ufw-docker)-Setup ein, um zu verhindern, dass deine Container versehentlich der Welt ausgesetzt werden.
3. *Arch hat immer die neuesten Updates*: Arch, die zugrunde liegende Distribution, auf der Omarchy basiert, ist eine Rolling Distribution. Das bedeutet, dass jede entdeckte und in einem beliebigen Paket behobene Sicherheitslücke schnell über `omarchy-update` zur Installation verfügbar ist. Auf diese Weise nutzt du immer die neuesten, sichersten Versionen von allem.
4. *Omarchy pflegt seine eigenen Pakete und seinen eigenen Mirror*: Omarchy verlässt sich standardmäßig nur auf Pakete aus Archs eigenen core/extra/multilib-Repositories (auf ARM-Rechnern Arch Linux ARM, plus Asahi ALARM auf Apple Silicon) und seinem eigenen Omarchy Package Repository. Du kannst Software direkt aus der AUR installieren, aber die Basisinstallation tut das nicht — nur wenige optionale Installationen, wie die Browser von Drittanbietern, beziehen aus der AUR.
5. *Cloudflare schützt uns vor DDoS*: Die Distributionsinfrastruktur von Omarchy — die ISOs, die Omarchy-Pakete, der Arch-Mirror — ist hinter Cloudflares gewaltigem DDoS-Schutzschild geschützt und wird auf deren CDN gehostet. Das sorgt für hervorragende Verfügbarkeit.

## Deine Passwörter ändern

Du hast bei einer verschlüsselten Installation zwei Passwörter: eines, das die Festplatte beim Booten entsperrt, und eines, mit dem du dich anmeldest und `sudo` verwendest. Die Einrichtung macht sie gleich. _Update > Password_ im Omarchy-Menü ändert beide auf einmal, sodass sie gleich bleiben: Es fragt nach dem aktuellen Festplattenpasswort, dann nach dem neuen, ändert das der Festplatte und setzt dann dein Anmeldepasswort entsprechend. Ohne Festplattenverschlüsselung ändert es nur dein Anmeldepasswort. Wenn eine Änderung unterbrochen wird, führe _Update > Password_ erneut aus: Es fragt nach dem Passwort, das die Festplatte jetzt entsperrt, schließt die Änderung ab und setzt dein Anmeldepasswort darauf. Um das Passwort einer anderen verschlüsselten Festplatte zu ändern, führe `omarchy-drive-password` in einem Terminal aus.

## Einen bereits genutzten Rechner weitergeben

Wenn du deinen Rechner an jemand anderen weitergibst, musst du ihn nicht neu installieren. Führe _Remove > Factory Reset_ im Omarchy-Menü aus, tippe `reset` zur Bestätigung, gib bei Aufforderung dein Festplattenverschlüsselungspasswort ein und starte neu. Das löscht jedes Benutzerkonto und alles in `/home`, verwirft alle Pakete und Systemänderungen, die du seit der Installation vorgenommen hast, und bereinigt die Identität des Rechners — Netzwerkverbindungen, Host-Schlüssel und alles. Was danach hochfährt, ist der Einrichtungsassistent vom ersten Start, bereit für seinen neuen Besitzer, seinen eigenen Namen, sein Passwort und sein Verschlüsselungspasswort einzugeben.

Es funktioniert, indem es den Baseline-Snapshot wiederherstellt, den das Installationsprogramm erstellt, daher ist es nur auf Rechnern verfügbar, die von der Omarchy-ISO installiert wurden. Und auf einer Festplatte, die ohne Verschlüsselung installiert wurde, wie es ältere Installationsprogramme erlaubten, ist ein Zurücksetzen ein Löschen statt eines sicheren Überschreibens. Wenn die Daten sensibel waren, mache stattdessen eine Neuinstallation.

## Passwortloses sudo

Manchmal willst du, dass `sudo` aufhört zu fragen, am häufigsten, wenn ein AI-Agent eine lange Strecke Systemarbeit für dich erledigt. _Setup > Security > Passwordless Sudo_ fragt, wie lange der Zugriff erlaubt werden soll: **15 Minuten**, **1 Stunde**, **1 Tag** oder **Dauerhaft**. Ein rotes Warnsymbol erscheint neben den anderen Anzeigen in der Menüleiste, solange der Zugriff aktiv ist. Klicke darauf oder führe den Befehl erneut aus, um den Zugriff zu deaktivieren. Du kannst auch deine eigene Anzahl von Minuten (von 1 bis 1440) mit `omarchy-sudo-passwordless 30` übergeben oder `omarchy-sudo-passwordless permanent` verwenden.

Zeitlich begrenzter Zugriff läuft automatisch ab, auch unmittelbar nach dem Aufwachen aus einem Ruhezustand, der die Frist überschritten hat. Ein Neustart des Computers beendet ihn vorzeitig. Dauerhafter Zugriff übersteht Neustarts und bleibt aktiviert, bis du ihn deaktivierst.

Das Aktualisieren oder Entfernen von Omarchys Einstellungspaket beendet jede temporäre Freigabe, bevor sich deren Ablaufunterstützung ändert. Wenn der Befehl einen Autorisierungs- oder Bereinigungsfehler meldet, behebe ihn, bevor du versuchst, eine weitere Freigabe zu aktivieren; ein Fehler bedeutet nicht, dass passwortloser Zugriff inaktiv ist.

Sei dir hierüber im Klaren: Solange es aktiv ist, kann alles, was als dein Benutzer läuft, alles als root tun, ohne gefragt zu werden. Das ist der ganze Sinn, und es ist auch das ganze Risiko.

## Passwortlose Anmeldung

Manche Rechner müssen starten, ohne dass jemand da ist, um das Festplattenpasswort einzutippen: ein Remote-Rechner, ein Heimserver oder einer, den du einem Agenten übergeben hast. _Setup > Security > Passwordless Login_ legt einen Schlüssel, der die Festplatte entsperrt, in das Boot-Image, sodass der Rechner direkt zu deinem Desktop bootet, für den **nächsten Start**, die **nächsten 3 Starts** oder **Immer**. Das Aufwachen aus dem Schlafzustand hört ebenfalls auf, nach deinem Passwort zu fragen. Führe es erneut aus, um es zu deaktivieren, was den Schlüssel von der Festplatte entfernt.

Solange es aktiv ist, schützt die Verschlüsselung den Rechner nicht mehr gegen jemanden, der ihn an sich nimmt: Der Schlüssel reist mit ihm. Aktiviere es nur so lange, wie du es brauchst.

## Signaturschlüssel

Der öffentliche Schlüssel für alle ISO-Signaturen und Omarchy-Repo-Pakete ist `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bei openpgp.org verifizieren](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Das Paket `omarchy/omarchy-keyring` enthält diesen ebenfalls und wird verwendet, um mögliche Updates nahtlos auszurollen.

Du findest die Signatur für jede ISO-Version, indem du `.sig` an ihre URL anhängst, wie `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` oder `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
