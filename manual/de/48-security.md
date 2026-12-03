# Sicherheit

Omarchy nimmt Sicherheit extrem ernst. Das soll ein Betriebssystem sein, mit dem du _echte Arbeit_ in der _echten Welt_ erledigen kannst. Wo der Verlust eines Laptops nicht zu einem Sicherheitsnotfall führen kann. Das tun wir also:

1. *Vollständige Festplattenverschlüsselung ist immer aktiviert*: Das ist der wichtigste Schritt, um deine Daten physisch zu schützen. Wenn dein Computer verloren geht oder gestohlen wird, sind die Daten mit dem Standard-LUKS (Linux Unified Key Setup) vollständig verschlüsselt.
2. *Die Firewall ist standardmäßig aktiviert*: Eingehender Datenverkehr wird standardmäßig vollständig blockiert, mit wenigen Ausnahmen: Port 53317 für [LocalSend](https://localsend.org/); DNS-Anfragen an den eigenen Resolver des Computers unter der Docker-Bridge-Adresse (172.17.0.1), akzeptiert aus den privaten Adressbereichen, die Docker seinen Containern zuweist; und Multicast-DNS (Port 5353), das Druckern und anderen Geräten in deinem Netzwerk ermöglicht, sich gegenseitig zu finden, und dort auch den Namen deines Computers bekannt gibt. Darüber hinaus behält die Firewall die Standardfreigaben von UFW für Ping, das Beziehen einer Adresse von deinem Router (DHCP) und UPnP-Discovery bei. Selbst ssh ist deaktiviert, bis du es über _Einrichtung > Sicherheit > SSHD_ aktivierst, was deinen SSH-Schlüssel autorisiert, Passwort-Anmeldungen deaktiviert und erst dann Port 22 öffnet (ratelimitiert gegen Brute Force). Wir schränken sogar den Docker-Zugriff mit dem [ufw-docker](https://github.com/chaifeng/ufw-docker)-Setup ein, um zu verhindern, dass deine Container versehentlich für die Welt offengelegt werden.
3. *Arch hat immer die neuesten Updates*: Arch, die zugrunde liegende Distribution, auf der Omarchy basiert, ist eine Rolling Distribution. Das bedeutet, dass jede entdeckte und in einem Paket behobene Sicherheitslücke schnell mit `omarchy-update` zur Installation verfügbar ist. So führst du immer die neuesten, sichersten Versionen von allem aus.
4. *Omarchy pflegt seine eigenen Pakete und seinen eigenen Mirror*: Omarchy verlässt sich standardmäßig nur auf Pakete aus Archs eigenen core/extra/multilib-Repositories (auf ARM-Rechnern denen von Arch Linux ARM) und seinem eigenen Omarchy Package Repository. Du kannst Software direkt aus dem AUR installieren, aber die Basisinstallation tut das nicht — nur wenige optionale Installationen, wie die Browser von Drittanbietern, beziehen aus dem AUR.
5. *Cloudflare schützt uns vor DDoS*: Die Distributionsinfrastruktur von Omarchy — die ISOs, die Omarchy-Pakete, der Arch-Mirror — ist hinter Cloudflares gewaltigem DDoS-Schutzschild geschützt und wird auf deren CDN gehostet. Das sorgt für hervorragende Verfügbarkeit.

## Deine Passwörter ändern

Bei einer verschlüsselten Installation hast du zwei Passwörter: das, das beim Booten das Laufwerk entsperrt, und das, mit dem du dich anmeldest und `sudo` verwendest. Die Einrichtung macht sie gleich. _Aktualisierung > Passwort_ im Omarchy-Menü ändert beide auf einmal, sodass sie gleich bleiben: Es fragt nach dem aktuellen Laufwerkspasswort, dann nach dem neuen, ändert das des Laufwerks und setzt dann dein Anmeldepasswort entsprechend. Ohne Laufwerksverschlüsselung ändert es nur dein Anmeldepasswort. Wenn eine Änderung unterbrochen wird, führe _Aktualisierung > Passwort_ erneut aus: Es fragt nach dem Passwort, das das Laufwerk jetzt entsperrt, schließt die Änderung ab und setzt dein Anmeldepasswort darauf. Um das Passwort eines anderen verschlüsselten Laufwerks zu ändern, führe `omarchy-drive-password` in einem Terminal aus.

## Einen Rechner weitergeben, den du bereits benutzt hast

Wenn du deinen Rechner an jemand anderen übergibst, musst du ihn nicht neu installieren. Führe _Entfernen > Auf Werkseinstellungen zurücksetzen_ im Omarchy-Menü aus, tippe `reset` zur Bestätigung, gib bei Aufforderung dein Laufwerksverschlüsselungspasswort ein und starte neu. Das löscht jedes Benutzerkonto und alles in `/home`, verwirft alle Pakete und Systemänderungen, die du seit der Installation vorgenommen hast, und löscht die Identität des Rechners — Netzwerkverbindungen, Host-Schlüssel und alles. Was wieder hochfährt, ist der Einrichtungsassistent vom ersten Booten, bereit für seinen neuen Besitzer, seinen eigenen Namen und ein Passwort einzugeben, das auch das Laufwerk entsperrt, wenn es verschlüsselt ist.

Das funktioniert, indem der Baseline-Snapshot wiederhergestellt wird, den das Installationsprogramm erstellt, daher ist es nur auf Rechnern verfügbar, die von der Omarchy-ISO installiert wurden. Und auf einem Laufwerk, das ohne Verschlüsselung installiert wurde, wie es ältere Installationsprogramme erlaubten, ist ein Zurücksetzen ein Löschen statt einer sicheren Löschung, also führe stattdessen eine frische Installation durch, wenn die Daten sensibel waren.

## Passwortloses sudo

Manchmal willst du, dass `sudo` aufhört zu fragen, am häufigsten, wenn ein KI-Agent für dich eine lange Strecke Systemarbeit erledigt. _Einrichtung > Sicherheit > Passwortloses Sudo_ fragt, wie lange der Zugriff erlaubt werden soll: **15 Minuten**, **1 Stunde**, **1 Tag** oder **Dauerhaft**. Ein rotes Warnsymbol erscheint neben den anderen Menüleistenanzeigen, solange der Zugriff aktiv ist. Klicke es an oder führe den Befehl erneut aus, um den Zugriff zu deaktivieren. Du kannst auch deine eigene Anzahl von Minuten (von 1 bis 1440) mit `omarchy-sudo-passwordless 30` übergeben oder `omarchy-sudo-passwordless permanent` verwenden.

Zeitlich begrenzter Zugriff läuft automatisch ab, auch unmittelbar nach dem Aufwachen aus einem Ruhezustand, der die Frist überschritten hat. Ein Neustart des Computers beendet ihn vorzeitig. Dauerhafter Zugriff übersteht Neustarts und bleibt aktiviert, bis du ihn deaktivierst.

Das Aktualisieren oder Entfernen des Einstellungspakets von Omarchy beendet jede temporäre Gewährung, bevor sich ihre Ablaufunterstützung ändert. Wenn der Befehl einen Autorisierungs- oder Bereinigungsfehler meldet, behebe ihn, bevor du versuchst, eine weitere Gewährung zu aktivieren; ein Fehler bedeutet nicht, dass der passwortlose Zugriff inaktiv ist.

Sei dir bei dieser Sache im Klaren: Solange sie aktiviert ist, kann alles, was als dein Benutzer läuft, alles als root tun, ohne gefragt zu werden. Das ist der ganze Sinn, und es ist auch das ganze Risiko.

## Passwortlose Anmeldung

Manche Rechner müssen starten, ohne dass jemand da ist, um das Festplattenpasswort einzugeben: ein entfernter Rechner, ein Heimserver oder einer, den du einem Agenten übergeben hast. _Einrichtung > Sicherheit > Passwortlose Anmeldung_ legt einen Schlüssel, der die Festplatte entsperrt, in das Boot-Image, sodass der Rechner direkt zu deinem Desktop bootet, für den **Nächsten Start**, die **Nächsten 3 Starts** oder **Immer**. Das Aufwachen aus dem Schlafmodus hört ebenfalls auf, nach deinem Passwort zu fragen. Führe es erneut aus, um es zu deaktivieren, was den Schlüssel von der Festplatte entfernt.

Solange es aktiviert ist, schützt die Verschlüsselung den Rechner nicht mehr gegen jemanden, der ihn an sich nimmt: Der Schlüssel reist mit ihm. Aktiviere es nur so lange, wie du es brauchst.

## Secure Boot

Omarchy bietet optionalen UEFI Secure Boot auf x86_64 mit von Omarchy signierten Bootloadern und Kernels. Du generierst, speicherst oder rotierst keine Kernel-Signaturschlüssel auf deinem Rechner: Omarchy signiert Bootloader und Kernel zentral, und `omarchy-boot-secure` trägt Omarchys öffentliche Root CA neben Microsofts Schlüsseln ein.

Bevor du Secure Boot aktivierst, bestätige, dass dein Rechner diese Anforderungen erfüllt:

- **x86_64-UEFI-Firmware** mit **TPM 2.0** und in den UEFI-Einstellungen aktivierter **Hardware-IOMMU** (Intel VT-d oder AMD-Vi). BIOS/Legacy-Boot, Intel- und T2-Macs, Steam Deck, HP ZBook Ultra G3a 16 und ARM (`aarch64`) werden heute nicht unterstützt.
- **`systemd-boot` aktiv:** prüfe mit `omarchy-boot-backend`. Wenn dein Rechner Limine verwendet, wechsle zuerst mit _Aktualisierung > Sicherer Bootloader_ (`omarchy-update-secure-bootloader`), was zwei erfolgreiche Starts erfordert, um abgeschlossen zu werden, und bestätige `Switch: active` mit `omarchy-boot-switch status`. Der Wechsel entfernt Limine-Snapshots und kann andere OS-Einträge aus dem Boot-Menü entfernen.
- **Keine aktiven DKMS-Module:** Unter Kernel-Lockdown können lokal gebaute unsignierte DKMS-Module nicht geladen werden. Entferne alle `*-dkms`-Pakete und verbliebenen Verzeichnisbäume unter `/var/lib/dkms` oder wechsle zu vorgefertigten Omarchy-Treiberpaketen (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (oder vorhandene `sbctl`-Schlüssel):** Deine Firmware muss es dir erlauben, die Secure-Boot-Schlüssel in den Setup Mode zu löschen, damit `omarchy-boot-secure` Omarchys Root CA eintragen kann. Laptops, deren Firmware die Secure-Boot-Schlüsselverwaltung verbirgt (wie viele Razer Blade-Modelle), können keine benutzerdefinierten CAs eintragen, bis Omarchy ein von Microsoft signiertes Shim ausliefert.
- **Kompromiss beim Ruhezustand:** Kernel-Lockdown blockiert das Wiederaufnehmen nicht verifizierter Ruhezustands-Images, daher ist der Ruhezustand nicht verfügbar, solange Secure Boot aktiviert ist.

### Secure Boot aktivieren

1. Führe `omarchy update` aus und starte neu, wenn ein neuer Kernel installiert wurde.

2. Installiere das Einrichtungswerkzeug und prüfe deinen Rechner, bevor du UEFI-Einstellungen anfasst:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Wenn du Windows mit **BitLocker** im Dual-Boot betreibst, suspendiere BitLocker in einer erhöhten Windows PowerShell, **bevor** du Secure-Boot-Schlüssel oder -Einstellungen änderst (einschließlich Schlüsselaktualisierungen im User Mode), und halte deinen 48-stelligen BitLocker-Wiederherstellungsschlüssel bereit:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Betrete den UEFI Setup Mode (einmaliger BIOS-Schritt).** Überspringe diesen Schritt, wenn du Schlüssel bereits mit `sbctl` im User Mode verwaltest oder wenn Omarchys Root CA bereits eingetragen ist. Sichere alle benutzerdefinierten Schlüssel, die du behalten willst, starte mit `systemctl reboot --firmware-setup` in die UEFI-Einstellungen neu und lösche **alle** Secure-Boot-Schlüssel (wähle nicht _Restore Factory Keys_, Dells _Reset All Keys_ oder _Reset BIOS Defaults_):

   | Firmware / Hersteller | Wo der Setup Mode betreten wird |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (lasse _Enforce Secure Boot_ aktiviert). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Lasse _Custom Mode_ aktiviert und vermeide _Reset All Keys_. Bei Dell XPS-Desktops mit diskreten GPUs (wie XPS 8950/8960) wechsle den Monitor zum Ausgang der integrierten Anzeige, wenn der POST nach dem Löschen der Schlüssel leer bleibt. |
   | **ThinkPad / Lenovo** | Verwende die modellspezifische Option unter _Security > Secure Boot_, die **alle** Secure-Boot-Schlüssel löscht. Nur `PK` zu löschen kann `KEK` und `db` unveränderlich lassen. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, Desktops)** | _Security_ oder _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (oder _Delete all Secure Boot variables_). |

5. Boote zurück in Omarchy und aktiviere Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Starte neu. Viele Boards aktivieren Secure Boot nach der Eintragung automatisch; wenn deines ihn deaktiviert lässt, öffne die UEFI-Einstellungen und setze **Secure Boot** auf **Enabled**. Nachdem du zurück in Omarchy gebootet hast, verifiziere, dass alle 14 Prüfungen bestehen:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Wenn du Windows im Dual-Boot betreibst, boote Windows über dein Firmware-Boot-Menü, um zu bestätigen, dass es sauber startet. Wenn BitLocker in Schritt 3 suspendiert wurde, verifiziere, dass `Confirm-SecureBootUEFI` in einer erhöhten PowerShell `True` zurückgibt, und setze BitLocker fort, damit es sich gegen die aktualisierte Secure-Boot-Datenbank neu versiegelt:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Führe niemals `sbctl sign` auf Omarchys Kernel oder `systemd-boot` aus — beide kommen von Omarchy vorsigniert an, und `omarchy-boot-secure` lehnt lokal erneut signierte Kopien ab.

### Secure Boot deaktivieren

1. Wenn du Windows mit BitLocker im Dual-Boot betreibst, suspendiere BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`), bevor du UEFI-Secure-Boot-Einstellungen änderst oder Werksschlüssel wiederherstellst.
2. Starte in die UEFI-Firmware-Einstellungen neu und setze **Secure Boot** auf **Disabled**.
3. Boote zurück in Omarchy und führe aus:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` verweigert, solange die Firmware noch Secure Boot als aktiviert meldet, damit du deinen Rechner nicht versehentlich unbootbar zurücklassen kannst. Sobald deaktiviert, kannst du optional Werksschlüssel im BIOS wiederherstellen und dann Windows booten, um BitLocker fortzusetzen.

### Fehlerbehebung

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Entferne das aufgeführte `*-dkms`-Paket und das verbliebene Verzeichnis unter `/var/lib/dkms` oder wechsle zu einem vorgefertigten signierten Paket wie `linux-omarchy-nvidia-open` oder `linux-omarchy-nvidia-580xx`, führe dann `sudo omarchy-boot-secure --check` erneut aus.
- **`File is immutable: .../KEK-...` oder `db-...`:** Nur `PK` wurde gelöscht. Verwende die Firmware-Option, die **alle** Secure-Boot-Schlüssel löscht, starte neu und versuche `sudo omarchy-boot-secure enable` erneut.
- **`Stored kernel image has an extra signature` oder `Signed systemd-boot loader has an extra signature`:** Hebe die Nachverfolgung des gemeldeten Pfades mit `sudo sbctl remove-file <path>` auf, installiere `linux-omarchy` oder `systemd-boot-omarchy-signed` erneut, führe `sudo omarchy-boot-rebuild` aus und versuche es erneut.
- **`Omarchy Secure Boot is enabled` während des Zurücksetzens auf Werkseinstellungen oder der Wiederherstellung eines alten Snapshots:** Schalte Secure Boot in der Firmware aus und führe zuerst `sudo omarchy-boot-secure disable` aus.

## Signaturschlüssel

Der öffentliche Schlüssel für alle ISO-Signaturen und das Omarchy-Repo-Paket ist `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bei openpgp.org verifizieren](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Das Paket `omarchy/omarchy-keyring` enthält diesen ebenfalls und wird verwendet, um alle möglichen Updates nahtlos auszurollen.

Du findest die Signatur für jede ISO-Veröffentlichung, indem du `.sig` zu ihrer URL hinzufügst, wie `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` oder `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
