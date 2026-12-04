# Sicherheit

Omarchy nimmt Sicherheit äußerst ernst. Dies soll ein Betriebssystem sein, mit dem du _Echte Arbeit_ in der _Echten Welt_ erledigen kannst. Wo der Verlust eines Laptops nicht zu einem Sicherheitsnotfall führen kann. Das tun wir dafür:

1. *Vollständige Festplattenverschlüsselung ist immer aktiv*: Dies ist der wichtigste Schritt, um deine Daten physisch zu schützen. Wenn dein Computer verloren geht oder gestohlen wird, sind die Daten mit dem Standard LUKS (Linux Unified Key Setup) vollständig verschlüsselt.
2. *Firewall ist standardmäßig aktiviert*: Der gesamte eingehende Datenverkehr wird standardmäßig blockiert, mit wenigen Ausnahmen: Port 53317 für [LocalSend](https://localsend.org/); DNS-Anfragen an den eigenen Resolver des Computers unter der Docker-Bridge-Adresse (172.17.0.1), akzeptiert aus den privaten Adressbereichen, die Docker seinen Containern zuweist; und Multicast-DNS (Port 5353), das es Druckern und anderen Geräten in deinem Netzwerk ermöglicht, einander zu finden, und dort auch den Namen deines Computers bekannt gibt. Darüber hinaus behält die Firewall die Standardfreigaben von UFW für Ping, das Beziehen einer Adresse von deinem Router (DHCP) und UPnP-Discovery bei. Selbst ssh ist ausgeschaltet, bis du es über _Setup > Security > SSHD_ einschaltest, was deinen SSH-Schlüssel autorisiert, Passwort-Anmeldungen abschaltet und erst dann Port 22 öffnet (gegen Brute-Force ratenbegrenzt). Wir sperren sogar den Docker-Zugriff mit dem [ufw-docker](https://github.com/chaifeng/ufw-docker)-Setup ab, um zu verhindern, dass deine Container versehentlich der Welt ausgesetzt werden.
3. *Arch hat immer die neuesten Updates*: Arch, die zugrunde liegende Distribution, auf der Omarchy aufbaut, ist eine Rolling Distribution. Das bedeutet, dass jede Sicherheitslücke, die in irgendeinem Paket entdeckt und gepatcht wird, schnell mit `omarchy-update` zur Installation verfügbar ist. So laufen bei dir immer die neuesten und sichersten Versionen von allem.
4. *Omarchy pflegt seine eigenen Pakete und seinen eigenen Mirror*: Omarchy setzt standardmäßig nur auf Pakete aus Archs eigenen core/extra/multilib-Repositories (auf ARM-Rechnern denen von Arch Linux ARM) und seinem eigenen Omarchy Package Repository. Du kannst Software direkt aus dem AUR installieren, aber die Basisinstallation tut das nicht — nur wenige optionale Installationen, wie die Browser von Drittanbietern, ziehen aus dem AUR.
5. *Cloudflare schützt uns vor DDoS*: Die Distributionsinfrastruktur von Omarchy — die ISOs, die Omarchy-Pakete, der Arch-Mirror — ist hinter Cloudflares gewaltigem DDoS-Schutzschild geschützt und wird auf deren CDN gehostet. Das sorgt für hervorragende Verfügbarkeit.

## Deine Passwörter ändern

Du hast bei einer verschlüsselten Installation zwei Passwörter: das eine, das beim Booten das Laufwerk entsperrt, und das eine, mit dem du dich anmeldest und `sudo` verwendest. Das Setup macht sie gleich. _Update > Password_ im Omarchy-Menü ändert beide auf einmal, sodass sie gleich bleiben: Es fragt nach dem aktuellen Laufwerkspasswort, dann nach dem neuen, ändert das des Laufwerks und setzt dann dein Anmeldepasswort passend dazu. Ohne Laufwerksverschlüsselung ändert es nur dein Anmeldepasswort. Wenn eine Änderung unterbrochen wird, führe _Update > Password_ erneut aus: Es fragt nach dem Passwort, das das Laufwerk jetzt entsperrt, schließt die Änderung ab und setzt dein Anmeldepasswort darauf. Um das Passwort eines anderen verschlüsselten Laufwerks zu ändern, führe `omarchy-drive-password` in einem Terminal aus.

## Einen Rechner weitergeben, den du bereits benutzt hast

Wenn du deinen Rechner an jemand anderen übergibst, musst du ihn nicht neu installieren. Führe _Remove > Factory Reset_ im Omarchy-Menü aus, tippe `reset` zur Bestätigung, gib dein Passwort für die Laufwerksverschlüsselung ein, wenn du danach gefragt wirst, und starte neu. Das löscht jedes Benutzerkonto und alles in `/home`, verwirft alle Pakete und Systemänderungen, die du seit der Installation vorgenommen hast, und löscht die Identität des Rechners — Netzwerkverbindungen, Host-Schlüssel und alles. Was danach hochfährt, ist der Einrichtungsassistent vom ersten Start, bereit für seinen neuen Besitzer, den eigenen Namen und ein Passwort einzugeben, das auch das Laufwerk entsperrt, wenn es verschlüsselt ist.

Es funktioniert, indem es den Ausgangs-Snapshot wiederherstellt, den das Installationsprogramm erstellt, daher ist es nur auf Rechnern verfügbar, die von der Omarchy-ISO installiert wurden. Und auf einem Laufwerk, das ohne Verschlüsselung installiert wurde, wie es ältere Installationsprogramme erlaubten, ist ein Zurücksetzen ein Löschen statt eines sicheren Löschens, also führe stattdessen eine frische Installation durch, wenn die Daten sensibel waren.

## Passwortloses sudo

Manchmal willst du, dass `sudo` aufhört zu fragen, am häufigsten, wenn ein KI-Agent für dich eine lange Strecke Systemarbeit erledigt. _Setup > Security > Passwordless Sudo_ fragt, wie lange der Zugriff erlaubt sein soll: **15 Minuten**, **1 Stunde**, **1 Tag** oder **Permanent**. Ein rotes Warnsymbol erscheint neben den anderen Anzeigen der Menüleiste, solange der Zugriff aktiv ist. Klicke es an oder führe den Befehl erneut aus, um den Zugriff abzuschalten. Du kannst auch deine eigene Anzahl an Minuten (von 1 bis 1440) mit `omarchy-sudo-passwordless 30` übergeben oder `omarchy-sudo-passwordless permanent` verwenden.

Zeitlich begrenzter Zugriff läuft automatisch ab, auch unmittelbar nach dem Aufwachen aus einem Ruhezustand, der die Frist überschritten hat. Ein Neustart des Computers beendet ihn vorzeitig. Permanenter Zugriff überlebt Neustarts und bleibt aktiviert, bis du ihn deaktivierst.

Das Aktualisieren oder Entfernen des Einstellungspakets von Omarchy beendet jede temporäre Freigabe, bevor sich ihre Unterstützung für den Ablauf ändert. Wenn der Befehl einen Autorisierungs- oder Bereinigungsfehler meldet, behebe ihn, bevor du versuchst, eine weitere Freigabe zu aktivieren; ein Fehler bedeutet nicht, dass der passwortlose Zugriff inaktiv ist.

Sei dir bei dieser Sache im Klaren: Solange sie an ist, kann alles, was als dein Benutzer läuft, ohne Nachfrage alles als root tun. Das ist der ganze Sinn, und es ist auch das ganze Risiko.

## Passwortlose Anmeldung

Manche Rechner müssen starten, ohne dass jemand da ist, der das Festplattenpasswort eintippt: ein entfernter Rechner, ein Heimserver oder einer, den du einem Agenten übergeben hast. _Setup > Security > Passwordless Login_ legt einen Schlüssel, der die Festplatte entsperrt, in das Boot-Image, sodass der Rechner direkt zu deinem Desktop bootet, für den **nächsten Start**, die **nächsten 3 Starts** oder **Immer**. Auch das Aufwachen aus dem Ruhezustand fragt nicht mehr nach deinem Passwort. Führe es erneut aus, um es abzuschalten, was den Schlüssel von der Festplatte entfernt.

Solange es an ist, schützt die Verschlüsselung den Rechner nicht mehr gegen jemanden, der ihn an sich nimmt: Der Schlüssel reist mit ihm. Schalte es nur so lange ein, wie du es brauchst.

## Secure Boot

Secure Boot lässt deinen Computer prüfen, ob Bootloader und Kernel signiert sind, bevor er sie startet. Manche Spiele brauchen es, wie [Fortnite](26-gaming.md#fortnite). Es funktioniert auf den meisten Intel- und AMD-PCs. Macs, das Steam Deck und das HP ZBook Ultra G3a 16 sind ausgeschlossen. Das ZBook braucht einen Workaround für den Schlafmodus, der mit Secure Boot kollidiert.

### Bevor du anfängst

- Wenn du auch Windows mit BitLocker nutzt, [setze BitLocker aus](#windows-and-bitlocker), bevor du etwas an deinen UEFI-Einstellungen änderst.
- Führe `omarchy update` aus und starte neu, wenn es dich dazu auffordert.
- Schalte in deinen UEFI-Einstellungen **TPM 2.0** (oft Intel PTT oder AMD fTPM genannt) und **IOMMU** (Intel VT-d oder AMD-Vi) ein.
- Deine UEFI-Einstellungen müssen es dir erlauben, die Secure-Boot-Schlüssel zu löschen. Manche Laptops, wie viele Razer Blades, tun das nicht und können Secure Boot noch nicht nutzen.
- Führe `omarchy-boot-backend` aus. Wenn es `limine` sagt, nutze _Setup > Security > Secure Boot_ im Omarchy-Menü (`Super + Space`) statt der Schritte unten. Es verschiebt deinen Computer zuerst auf systemd-boot, den Bootloader, den Secure Boot braucht, was zwei Neustarts erfordert und nicht rückgängig gemacht werden kann, und führt dich dann durch das Einschalten von Secure Boot. Der Wechsel löscht deine älteren Snapshots, und Windows kann aus dem Boot-Menü fallen, also stelle sicher, dass das eigene Boot-Menü deines Computers Windows starten kann, bevor du anfängst. Wenn dieser Menüpunkt nicht vorhanden ist, ist Secure Boot auf dieser Installation nicht verfügbar.
- Der Ruhezustand funktioniert nicht, solange Secure Boot an ist, und manche älteren Snapshots können nicht wiederhergestellt werden.

### Secure Boot einschalten

1. Prüfe, ob dein Computer bereit ist.

   ```bash
   sudo omarchy boot secure --check
   ```

   Wenn es nichts ausgibt, bist du bereit. Wenn es ein Problem meldet, behebe es (siehe [Fehlerbehebung](#troubleshooting)) und führe die Prüfung erneut aus.

2. Wenn du Omarchy Secure Boot bereits eingerichtet und seine Schlüssel behalten hast oder deine Schlüssel mit `sbctl` verwaltest, springe zu Schritt 3. Wenn du auf andere benutzerdefinierte Secure-Boot-Schlüssel angewiesen bist, halte hier an und sprich mit demjenigen, der diese Schlüssel verwaltet. Sie zu löschen kann ein anderes Betriebssystem am Booten hindern. Starte andernfalls mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu, lösche alle Secure-Boot-Schlüssel wie in der Tabelle unten gezeigt, speichere dann und verlasse das Menü.

3. Zurück in Omarchy, schalte Secure Boot ein und starte neu:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Die meisten Computer schalten Secure Boot danach von selbst ein. Wenn deiner es nicht tut, schalte es in deinen UEFI-Einstellungen ein. Setze auf ASUS-Boards außerdem **OS Type** auf **Windows UEFI Mode**.

5. Prüfe, ob es funktioniert. Jede Zeile sollte `PASS` sagen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Wenn du BitLocker ausgesetzt hast, boote in Windows und [schalte es wieder ein](#windows-and-bitlocker).

### Secure-Boot-Schlüssel löschen

Wähle die Option, die **alle** Schlüssel löscht. Wähle nicht **Restore Factory Keys**, **Reset All Keys** oder **Reset BIOS Defaults**. Die Menünamen variieren zwischen den Modellen, also sieh im Handbuch deines Computers nach, wenn du sie nicht findest.

| Marke | Wo du sie findest |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: Aktiviere **Custom Mode**, dann **Delete All Keys**. Lasse Custom Mode an. Wenn der Bildschirm danach beim Start auf einem Desktop mit Grafikkarte schwarz bleibt, stecke den Monitor stattdessen in das Motherboard. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Auf manchen Modellen löscht **Reset to Setup Mode** nicht alle. |
| **ASUS** | _Boot > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, schalte **Provision Factory Default Keys** aus, dann _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Reset to Setup Mode_. Antworte mit Nein, wenn es **Reset without saving** anbietet. |
| **ASRock** | _Security > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, bestätige dann, wenn du neu startest. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lasse **Enforce Secure Boot** an. |

### Windows und BitLocker

Wenn du auch Windows mit BitLocker nutzt, speichere deinen 48-stelligen Wiederherstellungsschlüssel irgendwo anders als auf diesem Computer. Bevor du irgendwelche UEFI-Einstellungen änderst, öffne in Windows ein Terminal als Administrator und führe Folgendes aus:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wenn du bereit bist, BitLocker wieder einzuschalten, starte Windows aus dem eigenen Boot-Menü deines Computers und führe dies in einem Administrator-Terminal aus.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ausschalten

1. Wenn du Windows mit BitLocker nutzt, [setze es zuerst aus](#windows-and-bitlocker).
2. Starte mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu und setze **Secure Boot** auf **Disabled**.
3. Zurück in Omarchy, führe Folgendes aus:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Wenn du BitLocker ausgesetzt hast, boote in Windows und [schalte es wieder ein](#windows-and-bitlocker).

### Fehlerbehebung

| Problem | Behebung |
|---|---|
| Die Prüfung erwähnt DKMS-Module | Secure Boot kann Treiber nicht laden, die dein Computer selbst gebaut hat. Entferne das von ihr genannte `-dkms`-Paket und seinen übrig gebliebenen Ordner in `/var/lib/dkms` oder ersetze es durch Omarchys signierte Version, wie `linux-omarchy-nvidia-open` für `nvidia-open-dkms`. Für Xbox-Controller führe `omarchy install gaming xbox-controllers` aus. Signierte Treiber brauchen `linux-omarchy` als deinen einzigen Kernel, der nicht von Updates zurückgehalten werden darf. |
| TPM 2.0 fehlt | Schalte **TPM 2.0** (Intel PTT oder AMD fTPM) in deinen UEFI-Einstellungen ein. Wenn es eine PCR-Bank-Einstellung gibt, wähle **SHA-256**. |
| IOMMU ist nicht verfügbar | Schalte **Intel VT-d** oder **AMD-Vi** in deinen UEFI-Einstellungen ein. |
| `iommu.passthrough=0 missing or overridden` | Führe `sudo omarchy-boot-rebuild` aus und starte neu. |
| Ein `immutable`-Schlüsselfehler während der Registrierung | Deine Firmware hat möglicherweise nur einen Schlüssel gelöscht. Wenn du mit neuen Schlüsseln einrichtest, nutze die Option, die **alle** Secure-Boot-Schlüssel löscht. |
| `SecureBoot=0` nach dem Neustart | Schalte **Secure Boot** in deinen UEFI-Einstellungen ein. Setze auf ASUS-Boards außerdem **OS Type** auf **Windows UEFI Mode**. |
| Ein `extra signature`-Fehler | Ein anderes Tool, wie `sbctl sign`, hat Omarchys Boot-Dateien erneut signiert. Führe `sudo omarchy boot secure status` aus und nutze `sudo sbctl remove-file <path>` für jeden Pfad, der in der Zeile `sbctl tracking` aufgeführt ist. Wenn der Fehler den Kernel nennt, installiere ihn mit `sudo pacman -S linux-omarchy` neu. Wenn er den Loader nennt, führe `sudo pacman -S systemd-boot-omarchy-signed` aus. Führe dann `sudo omarchy-boot-rebuild` aus. Nutze `sbctl sign` nicht für Omarchys Dateien. |
| Factory Reset oder Snapshot-Wiederherstellung weigert sich zu laufen | [Schalte Secure Boot zuerst aus](#turn-off-secure-boot). |

## Signaturschlüssel

Der öffentliche Schlüssel für alle ISO-Signaturen und das Omarchy-Repo-Paket ist `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([auf openpgp.org verifizieren](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Das Paket `omarchy/omarchy-keyring` enthält diesen ebenfalls und wird verwendet, um alle möglichen Updates nahtlos auszurollen.

Du findest die Signatur für jede ISO-Veröffentlichung, indem du `.sig` an ihre URL anhängst, wie `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` oder `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
