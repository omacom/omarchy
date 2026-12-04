# Sicherheit

Omarchy nimmt Sicherheit äußerst ernst. Dies soll ein Betriebssystem sein, das du für _echte Arbeit_ in der _realen Welt_ verwenden kannst. Wo der Verlust eines Laptops nicht zu einem Sicherheitsnotfall führen kann. Das tun wir dafür:

1. *Vollständige Festplattenverschlüsselung ist immer aktiviert*: Dies ist der wichtigste Schritt, um den physischen Schutz deiner Daten zu sichern. Wenn dein Computer verloren geht oder gestohlen wird, sind die Daten mit dem Standard LUKS (Linux Unified Key Setup) vollständig verschlüsselt.
2. *Firewall ist standardmäßig aktiviert*: Der gesamte eingehende Datenverkehr wird standardmäßig blockiert, mit wenigen Ausnahmen: Port 53317 für [LocalSend](https://localsend.org/); DNS-Anfragen an den eigenen Resolver des Computers unter der Docker-Bridge-Adresse (172.17.0.1), akzeptiert aus den privaten Adressbereichen, die Docker seinen Containern zuweist; und Multicast-DNS (Port 5353), das Druckern und anderen Geräten in deinem Netzwerk ermöglicht, einander zu finden, und dort auch den Namen deines Computers bekannt gibt. Darüber hinaus behält die Firewall die Standardfreigaben von UFW für Ping, das Beziehen einer Adresse von deinem Router (DHCP) und die UPnP-Erkennung bei. Sogar SSH ist deaktiviert, bis du es über _Einrichtung > Sicherheit > SSHD_ aktivierst, wodurch dein SSH-Schlüssel autorisiert wird, Passwortanmeldungen deaktiviert werden und erst dann Port 22 geöffnet wird (zum Schutz vor Brute-Force-Angriffen ratenbegrenzt). Wir schränken sogar den Docker-Zugriff mithilfe des [ufw-docker](https://github.com/chaifeng/ufw-docker)-Setups ein, um zu verhindern, dass deine Container versehentlich der Welt ausgesetzt werden.
3. *Arch hat immer die neuesten Updates*: Arch, die zugrunde liegende Distribution, auf der Omarchy basiert, ist eine Rolling-Release-Distribution. Das bedeutet, dass jede Sicherheitslücke, die in einem Paket entdeckt und gepatcht wird, schnell mit `omarchy-update` zur Installation verfügbar ist. Auf diese Weise führst du immer die neuesten, sichersten Versionen von allem aus.
4. *Omarchy pflegt seine eigenen Pakete und seinen eigenen Spiegelserver*: Omarchy verlässt sich standardmäßig nur auf Pakete aus Archs eigenen core/extra/multilib-Repositories (auf ARM-Rechnern denen von Arch Linux ARM) und seinem eigenen Omarchy Package Repository. Du kannst Software direkt aus dem AUR installieren, aber die Basisinstallation tut das nicht — nur wenige optionale Installationen, wie die Drittanbieter-Browser, beziehen Pakete aus dem AUR.
5. *Cloudflare schützt uns vor DDoS*: Die Verteilungsinfrastruktur von Omarchy — die ISOs, die Omarchy-Pakete, der Arch-Spiegelserver — wird hinter Cloudflares gewaltigem DDoS-Schutzschild geschützt und auf ihrem CDN gehostet. Dies bietet hervorragende Verfügbarkeit.

## Deine Passwörter ändern

Du hast bei einer verschlüsselten Installation zwei Passwörter: das eine, das beim Booten das Laufwerk entsperrt, und das, mit dem du dich anmeldest und `sudo` verwendest. Die Einrichtung legt sie als gleich fest. _Aktualisierung > Passwort_ im Omarchy-Menü ändert beide gleichzeitig, sodass sie gleich bleiben: Es fragt nach dem aktuellen Laufwerkspasswort, dann nach dem neuen, ändert das des Laufwerks und setzt dann dein Anmeldepasswort entsprechend. Ohne Laufwerksverschlüsselung ändert es nur dein Anmeldepasswort. Wenn eine Änderung unterbrochen wird, führe _Aktualisierung > Passwort_ erneut aus: Es fragt nach dem Passwort, das das Laufwerk jetzt entsperrt, schließt die Änderung ab und setzt dein Anmeldepasswort darauf. Um das Passwort eines anderen verschlüsselten Laufwerks zu ändern, führe `omarchy-drive-password` in einem Terminal aus.

## Einen Computer weitergeben, den du bereits verwendet hast

Wenn du deinen Computer an jemand anderen übergibst, musst du ihn nicht neu installieren. Führe _Entfernen > Auf Werkseinstellungen zurücksetzen_ im Omarchy-Menü aus, tippe `reset` zur Bestätigung, gib bei Aufforderung dein Passwort für die Laufwerksverschlüsselung ein und starte neu. Dadurch wird jedes Benutzerkonto und alles in `/home` gelöscht, alle Pakete und Systemänderungen, die du seit der Installation vorgenommen hast, werden verworfen und die Identität des Computers wird gelöscht — Netzwerkverbindungen, Hostschlüssel und alles. Was danach hochfährt, ist der Einrichtungsassistent vom ersten Start, bereit für seinen neuen Besitzer, seinen eigenen Namen und ein Passwort einzugeben, das auch das Laufwerk entsperrt, wenn es verschlüsselt ist.

Es funktioniert durch das Wiederherstellen des Basis-Snapshots, den das Installationsprogramm erstellt, daher ist es nur auf Computern verfügbar, die von der Omarchy-ISO installiert wurden. Und auf einem Laufwerk, das ohne Verschlüsselung installiert wurde, wie es ältere Installationsprogramme erlaubten, ist ein Zurücksetzen ein Löschen statt eines sicheren Überschreibens, sodass du bei sensiblen Daten stattdessen eine Neuinstallation durchführen solltest. Wenn du Secure Boot aktiviert hast, [deaktiviere es](#turn-off-secure-boot) vor dem Zurücksetzen. Ein Computer, der für Secure Boot zu systemd-boot gewechselt ist, kehrt zu seinem ursprünglichen Bootloader zurück, sodass sein nächster Besitzer Secure Boot von Anfang an einrichtet.

## Passwortloses sudo

Manchmal möchtest du, dass `sudo` aufhört zu fragen, am häufigsten, wenn ein KI-Agent eine lange Strecke Systemarbeit für dich erledigt. _Einrichtung > Sicherheit > Passwortloses Sudo_ fragt, wie lange der Zugriff erlaubt werden soll: **15 minutes**, **1 Hour**, **1 Day** oder **Permanently**. Ein rotes Warnsymbol erscheint neben den anderen Menüleistenanzeigen, solange der Zugriff aktiv ist. Klicke darauf oder führe den Befehl erneut aus, um den Zugriff zu deaktivieren. Du kannst auch deine eigene Anzahl von Minuten (von 1 bis 1440) mit `omarchy-sudo-passwordless 30` übergeben oder `omarchy-sudo-passwordless permanent` verwenden.

Zeitlich begrenzter Zugriff läuft automatisch ab, auch unmittelbar nach dem Aufwachen aus einem Ruhezustand, der die Frist überschritten hat. Ein Neustart des Computers beendet ihn vorzeitig. Dauerhafter Zugriff übersteht Neustarts und bleibt aktiviert, bis du ihn deaktivierst.

Das Aktualisieren oder Entfernen des Einstellungspakets von Omarchy beendet jede temporäre Freigabe, bevor sich deren Ablaufunterstützung ändert. Wenn der Befehl einen Autorisierungs- oder Bereinigungsfehler meldet, behebe ihn, bevor du versuchst, eine weitere Freigabe zu aktivieren; ein Fehler bedeutet nicht, dass passwortloser Zugriff inaktiv ist.

Mach dir bei diesem Punkt nichts vor: Solange es aktiviert ist, kann alles, was als dein Benutzer läuft, alles als root tun, ohne gefragt zu werden. Das ist der ganze Sinn, und es ist auch das ganze Risiko.

## Passwortlose Anmeldung

Manche Computer müssen starten, ohne dass jemand da ist, um das Festplattenpasswort einzugeben: ein entfernter Computer, ein Heimserver oder einer, den du einem Agenten übergeben hast. _Einrichtung > Sicherheit > Passwortlose Anmeldung_ legt einen Schlüssel, der die Festplatte entsperrt, in das Boot-Image, sodass der Computer direkt zu deinem Desktop bootet, für den **Next boot**, die **Next 3 boots** oder **Always**. Auch das Aufwachen aus dem Schlafmodus fragt nicht mehr nach deinem Passwort. Führe es erneut aus, um es zu deaktivieren, wodurch der Schlüssel von der Festplatte entfernt wird.

Solange es aktiviert ist, schützt die Verschlüsselung den Computer nicht mehr gegen jemanden, der ihn an sich nimmt: Der Schlüssel reist mit ihm. Aktiviere es nur so lange, wie du es brauchst.

## Secure Boot

Secure Boot lässt deinen Computer überprüfen, ob Bootloader und Kernel signiert sind, bevor er sie startet. Manche Spiele benötigen es, wie [Fortnite](26-gaming.md#fortnite). Es funktioniert auf den meisten Intel- und AMD-PCs. Es ist nicht verfügbar auf ARM-Rechnern (RTX Spark-Laptops, dem DGX Spark, Snapdragon-Laptops, dem Raspberry Pi), Macs, dem Steam Deck oder dem HP ZBook Ultra G3a 16. Das ZBook benötigt einen Workaround für den Schlafmodus, der mit Secure Boot in Konflikt steht.

### Bevor du beginnst

- Wenn du auch Windows mit BitLocker verwendest, [setze BitLocker aus](#windows-and-bitlocker), bevor du etwas an deinen UEFI-Einstellungen änderst.
- Führe `omarchy update` aus und starte neu, wenn es dich dazu auffordert.
- Aktiviere in deinen UEFI-Einstellungen **TPM 2.0** (oft Intel PTT oder AMD fTPM genannt) und **IOMMU** (Intel VT-d oder AMD-Vi).
- Deine UEFI-Einstellungen müssen es dir ermöglichen, die Secure-Boot-Schlüssel zu löschen. Manche Laptops, wie viele Razer Blades, tun das nicht und können Secure Boot noch nicht verwenden.
- Der einfachste Weg ist _Einrichtung > Sicherheit > Secure Boot_ im Omarchy-Menü (`Super + Space`), das dich durch alles unten führt und sich nach jedem Neustart erneut öffnet. Wenn dieser Menüpunkt nicht vorhanden ist, ist Secure Boot auf dieser Installation nicht verfügbar.
- Führe zuerst `omarchy-boot-backend` aus. Wenn es `limine` ausgibt, musst du das Menü verwenden, weil es deinen Computer zuerst zu systemd-boot wechselt, dem Bootloader, den Secure Boot benötigt. Das erfordert zwei Neustarts und kann nicht rückgängig gemacht werden. Der Wechsel löscht deine älteren Snapshots, und Windows kann aus dem Boot-Menü verschwinden, also stelle sicher, dass das eigene Boot-Menü deines Computers Windows starten kann, bevor du beginnst.
- Der Tiefschlaf funktioniert nicht, solange Secure Boot aktiviert ist, und manche älteren Snapshots können nicht wiederhergestellt werden.

### Secure Boot aktivieren

1. Prüfe, ob dein Computer bereit ist.

   ```bash
   sudo omarchy boot secure --check
   ```

   Wenn es nichts ausgibt, bist du bereit. Wenn es ein Problem meldet, behebe es (siehe [Fehlerbehebung](#troubleshooting)) und führe die Prüfung erneut aus.

2. Wenn du Omarchy Secure Boot bereits eingerichtet und seine Schlüssel behalten hast oder deine Schlüssel mit `sbctl` verwaltest, gehe zu Schritt 3. Wenn du auf andere benutzerdefinierte Secure-Boot-Schlüssel angewiesen bist, halte hier an und sprich mit demjenigen, der diese Schlüssel verwaltet. Das Löschen dieser Schlüssel kann ein anderes Betriebssystem am Booten hindern. Andernfalls starte mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu, lösche alle Secure-Boot-Schlüssel wie in der Tabelle unten gezeigt, speichere dann und beende.

3. Zurück in Omarchy, aktiviere Secure Boot und starte neu:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Die meisten Computer schalten Secure Boot danach von selbst ein. Wenn deiner es nicht tut, aktiviere es in deinen UEFI-Einstellungen. Setze auf ASUS-Boards außerdem **OS Type** auf **Windows UEFI Mode**.

5. Prüfe, ob es funktioniert. Jede Zeile sollte `PASS` sagen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Wenn du BitLocker ausgesetzt hast, boote in Windows und [aktiviere es wieder](#windows-and-bitlocker).

### Secure-Boot-Schlüssel löschen

Wähle die Option, die **alle** Schlüssel löscht. Wähle nicht **Restore Factory Keys**, **Reset All Keys** oder **Reset BIOS Defaults**. Menünamen variieren zwischen Modellen, also sieh im Handbuch deines Computers nach, wenn du sie nicht finden kannst.

| Marke | Wo du es findest |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: Aktiviere **Custom Mode**, dann **Delete All Keys**. Lasse den Custom Mode aktiviert. Wenn der Bildschirm danach beim Start auf einem Desktop mit Grafikkarte schwarz bleibt, stecke den Monitor stattdessen in das Motherboard. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Auf manchen Modellen löscht **Reset to Setup Mode** nicht alle. |
| **ASUS** | _Boot > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, deaktiviere **Provision Factory Default Keys**, dann _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Reset to Setup Mode_. Antworte mit Nein, wenn es **Reset without saving** anbietet. |
| **ASRock** | _Security > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, dann bestätige beim Neustart. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lasse **Enforce Secure Boot** aktiviert. |

### Windows und BitLocker

Wenn du auch Windows mit BitLocker verwendest, speichere deinen 48-stelligen Wiederherstellungsschlüssel irgendwo anders als auf diesem Computer. Bevor du irgendwelche UEFI-Einstellungen änderst, öffne in Windows ein Terminal als Administrator und führe Folgendes aus:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wenn du bereit bist, BitLocker wieder zu aktivieren, starte Windows aus dem eigenen Boot-Menü deines Computers und führe dies in einem Administrator-Terminal aus.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot deaktivieren

1. Wenn du Windows mit BitLocker verwendest, [setze es zuerst aus](#windows-and-bitlocker).
2. Starte mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu und setze **Secure Boot** auf **Disabled**.
3. Zurück in Omarchy, führe Folgendes aus:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Wenn du BitLocker ausgesetzt hast, boote in Windows und [aktiviere es wieder](#windows-and-bitlocker).

### Fehlerbehebung

| Problem | Behebung |
|---|---|
| Die Prüfung erwähnt DKMS-Module | Secure Boot kann Treiber nicht laden, die dein Computer selbst gebaut hat. Entferne das von ihm genannte `-dkms`-Paket und seinen übrig gebliebenen Ordner in `/var/lib/dkms` oder ersetze es durch Omarchys signierte Version, wie `linux-omarchy-nvidia-open` für `nvidia-open-dkms`. Für Xbox-Controller führe `omarchy install gaming xbox-controllers` aus. Signierte Treiber benötigen `linux-omarchy` als deinen einzigen Kernel, der nicht von Updates zurückgehalten wird. |
| TPM 2.0 fehlt | Aktiviere **TPM 2.0** (Intel PTT oder AMD fTPM) in deinen UEFI-Einstellungen. Wenn es eine PCR-Bank-Einstellung gibt, wähle **SHA-256**. |
| IOMMU ist nicht verfügbar | Aktiviere **Intel VT-d** oder **AMD-Vi** in deinen UEFI-Einstellungen. |
| `iommu.passthrough=0 missing or overridden` | Führe `sudo omarchy-boot-rebuild` aus und starte neu. |
| Ein `immutable`-Schlüsselfehler während der Registrierung | Deine Firmware hat möglicherweise nur einen Schlüssel gelöscht. Wenn du mit neuen Schlüsseln einrichtest, verwende die Option, die **alle** Secure-Boot-Schlüssel löscht. |
| `SecureBoot=0` nach dem Neustart | Aktiviere **Secure Boot** in deinen UEFI-Einstellungen. Setze auf ASUS-Boards außerdem **OS Type** auf **Windows UEFI Mode**. |
| Ein `extra signature`-Fehler | Ein anderes Tool, wie `sbctl sign`, hat Omarchys Boot-Dateien erneut signiert. Führe `sudo omarchy boot secure status` aus und verwende `sudo sbctl remove-file <path>` für jeden Pfad, der in der Zeile `sbctl tracking` aufgeführt ist. Wenn der Fehler den Kernel nennt, installiere ihn mit `sudo pacman -S linux-omarchy` neu. Wenn er den Loader nennt, führe `sudo pacman -S systemd-boot-omarchy-signed` aus. Führe dann `sudo omarchy-boot-rebuild` aus. Verwende `sbctl sign` nicht für Omarchys Dateien. |
| Das Zurücksetzen auf Werkseinstellungen oder die Snapshot-Wiederherstellung weigert sich zu laufen | [Deaktiviere Secure Boot](#turn-off-secure-boot) zuerst. |

## Signaturschlüssel

Der öffentliche Schlüssel für alle ISO-Signaturen und das Omarchy-Repo-Paket ist `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bei openpgp.org verifizieren](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Das Paket `omarchy/omarchy-keyring` enthält diesen ebenfalls und wird verwendet, um alle möglichen Updates nahtlos auszurollen.

Du findest die Signatur für jede ISO-Veröffentlichung, indem du `.sig` zu ihrer URL hinzufügst, wie `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` oder `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Die ISOs der China-Edition beginnen stattdessen mit `omarchy-cn`, wie `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
