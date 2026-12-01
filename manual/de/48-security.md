# Sicherheit

Omarchy nimmt Sicherheit äußerst ernst. Dies soll ein Betriebssystem sein, mit dem du _echte Arbeit_ in der _echten Welt_ erledigen kannst. Bei dem der Verlust eines Laptops nicht zu einem Sicherheitsnotfall führen kann. Das tun wir also:

1. *Die vollständige Festplattenverschlüsselung ist immer aktiviert*: Dies ist der wichtigste Schritt zum physischen Schutz deiner Daten. Wenn dein Computer verloren geht oder gestohlen wird, sind die Daten mit dem standardmäßigen LUKS (Linux Unified Key Setup) vollständig verschlüsselt.
2. *Die Firewall ist standardmäßig aktiviert*: Der gesamte eingehende Datenverkehr wird standardmäßig blockiert, mit wenigen Ausnahmen: Port 53317 für [LocalSend](https://localsend.org/); DNS-Anfragen an den eigenen Resolver des Computers an der Docker-Bridge-Adresse (172.17.0.1), die aus den privaten Adressbereichen akzeptiert werden, die Docker seinen Containern zuweist; und Multicast-DNS (Port 5353), das es Druckern und anderen Geräten in deinem Netzwerk ermöglicht, sich gegenseitig zu finden, und dort auch den Namen deines Computers bekannt gibt. Darüber hinaus behält die Firewall die Standardfreigaben von UFW für Ping, das Beziehen einer Adresse von deinem Router (DHCP) und die UPnP-Erkennung bei. Selbst ssh ist deaktiviert, bis du es über _Setup > Security > SSHD_ aktivierst, wodurch dein SSH-Schlüssel autorisiert, Passwortanmeldungen deaktiviert und erst dann Port 22 geöffnet wird (zum Schutz vor Brute-Force-Angriffen ratenbegrenzt). Wir schränken sogar den Docker-Zugriff mit dem [ufw-docker](https://github.com/chaifeng/ufw-docker)-Setup ein, um zu verhindern, dass deine Container versehentlich der Welt ausgesetzt werden.
3. *Arch hat immer die neuesten Updates*: Arch, die zugrunde liegende Distribution, auf der Omarchy basiert, ist eine Rolling-Release-Distribution. Das bedeutet, dass jede Sicherheitslücke, die in einem Paket entdeckt und behoben wird, schnell mit `omarchy-update` zur Installation verfügbar ist. Auf diese Weise nutzt du immer die neuesten, sichersten Versionen von allem.
4. *Omarchy pflegt seine eigenen Pakete und seinen eigenen Mirror*: Omarchy verlässt sich standardmäßig nur auf Pakete aus Archs eigenen core/extra/multilib-Repositories (auf ARM-Rechnern denen von Arch Linux ARM) und seinem eigenen Omarchy Package Repository. Du kannst Software direkt aus dem AUR installieren, aber die Basisinstallation tut das nicht — nur wenige optionale Installationen, wie die Browser von Drittanbietern, beziehen Pakete aus dem AUR.
5. *Cloudflare schützt uns vor DDoS*: Die Verteilungsinfrastruktur von Omarchy — die ISOs, die Omarchy-Pakete, der Arch-Mirror — ist hinter Cloudflares beeindruckendem DDoS-Schutz geschützt und wird auf deren CDN gehostet. Das sorgt für hervorragende Verfügbarkeit.

## Deine Passwörter ändern

Bei einer verschlüsselten Installation hast du zwei Passwörter: eines, das das Laufwerk beim Booten entsperrt, und eines, mit dem du dich anmeldest und `sudo` verwendest. Die Einrichtung macht sie identisch. _Update > Password_ im Omarchy-Menü ändert beide gleichzeitig, damit sie gleich bleiben: Es fragt nach dem aktuellen Laufwerkspasswort, dann nach dem neuen, ändert das des Laufwerks und setzt dann dein Anmeldepasswort entsprechend. Ohne Laufwerksverschlüsselung ändert es nur dein Anmeldepasswort. Wenn eine Änderung unterbrochen wird, führe _Update > Password_ erneut aus: Es fragt nach dem Passwort, das das Laufwerk jetzt entsperrt, schließt die Änderung ab und setzt dein Anmeldepasswort darauf. Um das Passwort eines anderen verschlüsselten Laufwerks zu ändern, führe `omarchy-drive-password` in einem Terminal aus.

## Eine bereits von dir verwendete Maschine weitergeben

Wenn du deine Maschine an jemand anderen weitergibst, musst du sie nicht neu installieren. Führe _Remove > Factory Reset_ im Omarchy-Menü aus, gib zur Bestätigung `reset` ein, gib dein Passwort für die Laufwerksverschlüsselung ein, falls du danach gefragt wirst, und starte neu. Dadurch wird jedes Benutzerkonto und alles in `/home` gelöscht, alle Pakete und Systemänderungen, die du seit der Installation vorgenommen hast, werden verworfen, und die Identität der Maschine wird gelöscht — Netzwerkverbindungen, Host-Schlüssel und alles. Was danach wieder startet, ist der Einrichtungsassistent vom ersten Booten, bereit dafür, dass sein neuer Besitzer seinen eigenen Namen und ein Passwort eingibt, das auch das Laufwerk entsperrt, falls es verschlüsselt ist.

Das funktioniert, indem der Basis-Snapshot wiederhergestellt wird, den das Installationsprogramm erstellt, und ist daher nur auf Rechnern verfügbar, die von der Omarchy ISO installiert wurden. Und auf einem Laufwerk, das ohne Verschlüsselung installiert wurde, wie es ältere Installationsprogramme erlaubten, ist ein Zurücksetzen ein Löschen und kein sicheres Erase. Wenn die Daten also sensibel waren, führe stattdessen eine Neuinstallation durch.

## Sudo ohne Passwort

Manchmal möchtest du, dass `sudo` aufhört nachzufragen, meistens, wenn ein KI-Agent für dich eine lange Strecke Systemarbeit erledigt. _Setup > Security > Passwordless Sudo_ fragt, wie lange der Zugriff erlaubt werden soll: **15 Minuten**, **1 Stunde**, **1 Tag** oder **Permanent**. Neben den anderen Indikatoren in der Menüleiste erscheint ein rotes Warnsymbol, solange der Zugriff aktiv ist. Klicke darauf oder führe den Befehl erneut aus, um den Zugriff zu deaktivieren. Du kannst auch deine eigene Anzahl von Minuten (von 1 bis 1440) mit `omarchy-sudo-passwordless 30` übergeben oder `omarchy-sudo-passwordless permanent` verwenden.

Zeitlich begrenzter Zugriff läuft automatisch ab, auch unmittelbar nach dem Aufwachen aus einem Ruhezustand, der über die Frist hinausging. Ein Neustart des Computers beendet ihn vorzeitig. Permanenter Zugriff übersteht Neustarts und bleibt aktiviert, bis du ihn deaktivierst.

Das Aktualisieren oder Entfernen des Einstellungspakets von Omarchy beendet jede temporäre Freigabe, bevor sich deren Unterstützung für den Ablauf ändert. Wenn der Befehl einen Autorisierungs- oder Bereinigungsfehler meldet, behebe ihn, bevor du versuchst, eine weitere Freigabe zu aktivieren; ein Fehler bedeutet nicht, dass der passwortlose Zugriff inaktiv ist.

Sei dir dessen klar bewusst: Solange es aktiviert ist, kann alles, was unter deinem Benutzer läuft, ohne Nachfrage alles als root tun. Das ist der ganze Sinn, und es ist auch das ganze Risiko.

## Anmeldung ohne Passwort

Einige Rechner müssen starten, ohne dass jemand da ist, um das Festplattenpasswort einzugeben: ein entfernter Rechner, ein Heimserver oder einer, den du einem Agenten übergeben hast. _Setup > Security > Passwordless Login_ legt einen Schlüssel, der die Festplatte entsperrt, in das Boot-Image, sodass der Rechner direkt zu deinem Desktop startet, für den **nächsten Start**, die **nächsten 3 Starts** oder **immer**. Auch beim Aufwachen aus dem Ruhezustand hört er auf, nach deinem Passwort zu fragen. Führe es erneut aus, um es zu deaktivieren, wodurch der Schlüssel von der Festplatte entfernt wird.

Solange es aktiviert ist, schützt die Verschlüsselung den Rechner nicht mehr gegen jemanden, der ihn an sich nimmt: Der Schlüssel reist mit ihm. Aktiviere es nur so lange, wie du es brauchst.

## Signaturschlüssel

Der öffentliche Schlüssel für alle ISO-Signaturen und Omarchy-Repo-Pakete ist `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bei openpgp.org überprüfen](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Das Paket `omarchy/omarchy-keyring` enthält diesen ebenfalls und wird verwendet, um mögliche Updates nahtlos auszurollen.

Du findest die Signatur für jede ISO-Version, indem du `.sig` an ihre URL anhängst, wie `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` oder `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
