# Sicherheit

Omarchy nimmt Sicherheit extrem ernst. Dies soll ein Betriebssystem sein, das du für _Real Work_ in der _Real World_ verwenden kannst. Wo der Verlust eines Laptops nicht zu einem Sicherheitsnotfall führen kann. Also machen wir Folgendes:

1. *Vollständige Festplattenverschlüsselung ist immer aktiviert*: Dies ist der wichtigste Schritt, um deine Daten physisch zu schützen. Wenn dein Computer verloren geht oder gestohlen wird, sind die Daten mit dem Standardverfahren LUKS (Linux Unified Key Setup) vollständig verschlüsselt.
2. *Die Firewall ist standardmäßig aktiviert*: Der gesamte eingehende Datenverkehr wird standardmäßig blockiert, mit wenigen Ausnahmen: Port 53317 für [LocalSend](https://localsend.org/); DNS-Anfragen an den eigenen Resolver des Computers unter der Docker-Bridge-Adresse (172.17.0.1), akzeptiert aus den privaten Adressbereichen, die Docker seinen Containern zuweist; und Multicast-DNS (Port 5353), damit Drucker und andere Geräte in deinem Netzwerk einander finden können und das dort auch den Namen deines Computers bekannt gibt. Darüber hinaus behält die Firewall die Standardfreigaben von UFW für Ping, den Bezug einer Adresse von deinem Router (DHCP) und die UPnP-Erkennung bei. Selbst ssh ist deaktiviert, bis du es über _Setup > Sicherheit > SSHD_ einschaltest; dadurch wird dein SSH-Schlüssel autorisiert, werden Anmeldungen per Passwort deaktiviert und wird erst dann Port 22 geöffnet (zum Schutz vor Brute Force ratenbegrenzt). Wir schränken sogar den Docker-Zugriff mit dem [ufw-docker](https://github.com/chaifeng/ufw-docker)-Setup ein, um zu verhindern, dass deine Container versehentlich der Welt ausgesetzt werden.
3. *Arch hat immer die neuesten Updates*: Arch, die zugrunde liegende Distribution, auf der Omarchy basiert, ist eine Rolling-Release-Distribution. Das bedeutet, dass jede entdeckte und behobene Sicherheitslücke in einem beliebigen Paket schnell per `omarchy-update` zur Installation verfügbar ist. Auf diese Weise führst du immer die neuesten und sichersten Versionen von allem aus.
4. *Omarchy pflegt eigene Pakete und einen eigenen Mirror*: Omarchy setzt standardmäßig nur auf Pakete aus Archs eigenen Repositories core/extra/multilib (auf ARM-Rechnern aus denen von Arch Linux ARM) und aus seinem eigenen Omarchy Package Repository. Du kannst Software direkt aus dem AUR installieren, aber die Basisinstallation tut das nicht – nur einige wenige optionale Installationen, wie die Browser von Drittanbietern, greifen auf das AUR zurück.
5. *Cloudflare schützt uns vor DDoS*: Die Verteilungsinfrastruktur von Omarchy – die ISOs, die Omarchy-Pakete, der Arch-Mirror – ist hinter Cloudflares gewaltigem DDoS-Schutzschild geschützt und wird auf deren CDN gehostet. Das sorgt für hervorragende Verfügbarkeit.

## Deine Passwörter ändern

Bei einer verschlüsselten Installation hast du zwei Passwörter: das eine, das das Laufwerk beim Booten entsperrt, und das, mit dem du dich anmeldest und `sudo` verwendest. Die Einrichtung setzt beide auf denselben Wert. _Update > Passwort_ im Omarchy-Menü ändert beide gleichzeitig, sodass sie gleich bleiben: Es fragt nach dem aktuellen Laufwerkspasswort, dann nach dem neuen, ändert das des Laufwerks und setzt dann dein Anmeldepasswort auf denselben Wert. Ohne Laufwerksverschlüsselung ändert es nur dein Anmeldepasswort. Wenn eine Änderung unterbrochen wird, führe _Update > Passwort_ erneut aus: Es fragt nach dem Passwort, mit dem sich das Laufwerk jetzt entsperren lässt, schließt die Änderung ab und setzt dein Anmeldepasswort darauf. Um das Passwort eines anderen verschlüsselten Laufwerks zu ändern, führe `omarchy-drive-password` in einem Terminal aus.

## Einen Rechner weitergeben, den du bereits verwendet hast

Wenn du deinen Rechner an jemand anderen weitergibst, musst du ihn nicht neu installieren. Führe _Entfernen > Werksreset_ im Omarchy-Menü aus, tippe `reset` zur Bestätigung ein, gib dein Passwort für die Laufwerksverschlüsselung ein, falls du danach gefragt wirst, und starte neu. Dadurch werden jedes Benutzerkonto und alles in `/home` gelöscht, alle Pakete und Systemänderungen verworfen, die du seit der Installation vorgenommen hast, und die Identität des Rechners gelöscht – Netzwerkverbindungen, Hostschlüssel, einfach alles. Was danach wieder startet, ist der Einrichtungsassistent vom ersten Start, bereit dafür, dass sein neuer Besitzer seinen eigenen Namen und ein Passwort eingibt, das auch das Laufwerk entsperrt, falls es verschlüsselt ist.

Das funktioniert, indem der Basis-Snapshot wiederhergestellt wird, den das Installationsprogramm erstellt, daher ist es nur auf Rechnern verfügbar, die von der Omarchy-ISO installiert wurden. Und auf einem Laufwerk, das ohne Verschlüsselung installiert wurde, wie es ältere Installationsprogramme zuließen, handelt es sich bei einem Reset um ein bloßes Löschen statt um ein sicheres Überschreiben; wenn die Daten empfindlich waren, mache stattdessen eine Neuinstallation.

## Passwortloses sudo

Manchmal möchtest du, dass `sudo` aufhört, nachzufragen, am häufigsten dann, wenn ein KI-Agent einen langen Abschnitt Systemarbeit für dich erledigt. _Setup > Sicherheit > Passwortloses Sudo_ fragt, wie lange der Zugriff erlaubt sein soll: **15 minutes**, **1 Hour**, **1 Day** oder **Permanently**. Ein rotes Warnsymbol erscheint neben den anderen Anzeigen in der Menüleiste, solange der Zugriff aktiv ist. Klicke es an oder führe den Befehl erneut aus, um den Zugriff zu deaktivieren. Du kannst auch eine eigene Anzahl von Minuten (von 1 bis 1440) mit `omarchy-sudo-passwordless 30` übergeben oder `omarchy-sudo-passwordless permanent` verwenden.

Der zeitlich befristete Zugriff läuft automatisch ab, auch unmittelbar nach dem Aufwecken aus einem Ruhezustand, bei dem die Frist überschritten wurde. Ein Neustart des Computers beendet ihn vorzeitig. Dauerhafter Zugriff übersteht Neustarts und bleibt aktiviert, bis du ihn deaktivierst.

Das Aktualisieren oder Entfernen des Einstellungspakets von Omarchy beendet jede temporäre Freigabe, bevor sich die Unterstützung für deren Ablauf ändert. Wenn der Befehl einen Autorisierungs- oder Bereinigungsfehler meldet, behebe ihn, bevor du versuchst, eine weitere Freigabe zu aktivieren; ein Fehler bedeutet nicht, dass der passwortlose Zugriff inaktiv ist.

Darüber solltest du dir im Klaren sein: Solange der Zugriff aktiviert ist, kann alles, was unter deinem Benutzer ausgeführt wird, ohne Nachfrage alles als root tun. Genau das ist der Zweck, und genau das ist auch das Risiko.

## Passwortlose Anmeldung

Manche Rechner müssen starten, ohne dass jemand anwesend ist, der das Festplattenpasswort eingeben könnte: ein entfernter Rechner, ein Heimserver oder ein Rechner, den du einem Agenten übergeben hast. _Setup > Sicherheit > Passwortlose Anmeldung_ legt einen Schlüssel, der die Festplatte entsperrt, in das Boot-Image, sodass der Rechner direkt auf deinen Desktop bootet – für den **Next boot**, die **Next 3 boots** oder **Always**. Auch beim Aufwachen aus dem Energiesparmodus wird dann nicht mehr nach deinem Passwort gefragt. Führe die Funktion erneut aus, um sie zu deaktivieren; dadurch wird der Schlüssel von der Festplatte entfernt.

Solange sie aktiviert ist, schützt die Verschlüsselung den Rechner nicht mehr gegen jemanden, der ihn mitnimmt: Der Schlüssel reist mit ihm. Schalte sie nur so lange ein, wie du sie brauchst.

## Secure Boot

Secure Boot lässt deinen Computer prüfen, ob Bootloader und Kernel signiert sind, bevor er sie startet. Manche Spiele benötigen es, wie [Fortnite](26-gaming.md#fortnite). Es funktioniert auf den meisten Intel- und AMD-PCs. Macs, das Steam Deck und das HP ZBook Ultra G3a 16 sind ausgeschlossen. Das ZBook benötigt einen Workaround für den Energiesparmodus, der mit Secure Boot in Konflikt steht.

### Bevor du beginnst

- Wenn du auch Windows mit BitLocker verwendest, [pausiere BitLocker](#windows-and-bitlocker), bevor du irgendetwas in deinen UEFI-Einstellungen änderst.
- Führe `omarchy update` aus und starte neu, falls du dazu aufgefordert wirst.
- Aktiviere in deinen UEFI-Einstellungen **TPM 2.0** (oft als Intel PTT oder AMD fTPM bezeichnet) und **IOMMU** (Intel VT-d oder AMD-Vi).
- Führe `omarchy-boot-backend` aus. Wenn es `limine` ausgibt, wechsle zuerst mit _Update > Sicherer Bootloader_ im Omarchy-Menü (`Super + Space`) zu systemd-boot und starte zweimal neu, wenn du dazu aufgefordert wirst. Durch den Wechsel werden deine älteren Snapshots gelöscht, und Windows kann aus dem Boot-Menü verschwinden (du kannst es weiterhin über das eigene Boot-Menü deines Computers starten). Wenn dieser Menüpunkt nicht vorhanden ist, ist Secure Boot auf dieser Installation nicht verfügbar.
- Deine UEFI-Einstellungen müssen dir erlauben, die Secure-Boot-Schlüssel zu löschen. Manche Laptops, wie viele Razer Blades, erlauben das nicht und können Secure Boot noch nicht verwenden.
- Der Ruhezustand funktioniert nicht, solange Secure Boot aktiviert ist, und manche älteren Snapshots können nicht wiederhergestellt werden.

### Secure Boot einschalten

1. Prüfe, ob dein Computer bereit ist.

   ```bash
   sudo omarchy boot secure --check
   ```

   Wenn nichts ausgegeben wird, bist du bereit. Wenn ein Problem gemeldet wird, behebe es (siehe [Fehlerbehebung](#troubleshooting)) und führe die Prüfung erneut aus.

2. Wenn du Omarchy Secure Boot bereits eingerichtet und seine Schlüssel behalten hast oder du deine Schlüssel mit `sbctl` verwaltest, springe zu Schritt 3. Wenn du auf andere benutzerdefinierte Secure-Boot-Schlüssel angewiesen bist, halte hier an und sprich mit demjenigen, der diese Schlüssel verwaltet. Sie zu löschen, kann ein anderes Betriebssystem am Booten hindern. Starte andernfalls mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu, lösche alle Secure-Boot-Schlüssel, wie in der Tabelle unten gezeigt, speichere dann und beende die Einstellungen.

3. Schalte zurück in Omarchy Secure Boot ein und starte neu:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Die meisten Computer schalten Secure Boot danach von selbst ein. Wenn deiner das nicht tut, schalte es in deinen UEFI-Einstellungen ein. Setze auf ASUS-Boards zusätzlich **OS Type** auf **Windows UEFI Mode**.

5. Prüfe, ob es funktioniert. Jede Zeile sollte `PASS` ausgeben:

   ```bash
   sudo omarchy boot secure status
   ```

6. Wenn du BitLocker pausiert hast, boote in Windows und [schalte es wieder ein](#windows-and-bitlocker).

### Secure-Boot-Schlüssel löschen

Wähle die Option, die **alle** Schlüssel löscht. Wähle nicht **Restore Factory Keys**, **Reset All Keys** oder **Reset BIOS Defaults**. Die Menünamen unterscheiden sich je nach Modell. Sieh also im Handbuch deines Computers nach, wenn du die Option nicht findest.

| Marke | Wo es zu finden ist |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: Aktiviere **Custom Mode**, dann **Delete All Keys**. Lasse den Custom Mode aktiviert. Wenn der Bildschirm beim Start danach auf einem Desktop mit Grafikkarte schwarz bleibt, schließe den Monitor stattdessen an das Motherboard an. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Auf manchen Modellen löscht **Reset to Setup Mode** nicht alle Schlüssel. |
| **ASUS** | _Boot > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, deaktiviere **Provision Factory Default Keys**, dann _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Reset to Setup Mode_. Antworte mit Nein, wenn angeboten wird, **Reset without saving** auszuführen. |
| **ASRock** | _Security > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**; bestätige dies anschließend beim Neustart. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lasse **Enforce Secure Boot** aktiviert. |

### Windows und BitLocker

Wenn du auch Windows mit BitLocker verwendest, speichere deinen 48-stelligen Wiederherstellungsschlüssel an einem anderen Ort als auf diesem Computer. Bevor du irgendwelche UEFI-Einstellungen änderst, öffne in Windows ein Terminal als Administrator und führe Folgendes aus:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wenn du bereit bist, BitLocker wieder einzuschalten, starte Windows über das eigene Boot-Menü deines Computers und führe Folgendes in einem Administrator-Terminal aus:

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ausschalten

1. Wenn du Windows mit BitLocker verwendest, [pausiere es](#windows-and-bitlocker) zuerst.
2. Starte mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu und setze **Secure Boot** auf **Disabled**.
3. Führe zurück in Omarchy Folgendes aus:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Wenn du BitLocker pausiert hast, boote in Windows und [schalte es wieder ein](#windows-and-bitlocker).

### Fehlerbehebung

| Problem | Lösung |
|---|---|
| Die Prüfung erwähnt DKMS-Module | Secure Boot kann Treiber, die dein Computer selbst erstellt hat, nicht laden. Entferne das genannte `-dkms`-Paket und den übrig gebliebenen Ordner davon in `/var/lib/dkms`, oder ersetze es durch die signierte Version von Omarchy, zum Beispiel `linux-omarchy-nvidia-open` für `nvidia-open-dkms`. Führe für Xbox-Controller `omarchy install gaming xbox-controllers` aus. Signierte Treiber benötigen `linux-omarchy` als deinen einzigen Kernel, und dieser darf nicht von Updates ausgenommen sein. |
| TPM 2.0 fehlt | Aktiviere **TPM 2.0** (Intel PTT oder AMD fTPM) in deinen UEFI-Einstellungen. Wenn es eine Einstellung für die PCR-Bank gibt, wähle **SHA-256**. |
| IOMMU ist nicht verfügbar | Aktiviere **Intel VT-d** oder **AMD-Vi** in deinen UEFI-Einstellungen. |
| `iommu.passthrough=0 missing or overridden` | Führe `sudo omarchy-boot-rebuild` aus und starte neu. |
| Ein `immutable`-Schlüsselfehler während der Eintragung | Deine Firmware hat möglicherweise nur einen Schlüssel gelöscht. Wenn du neue Schlüssel einrichtest, verwende die Option, die **alle** Secure-Boot-Schlüssel löscht. |
| `SecureBoot=0` nach dem Neustart | Aktiviere **Secure Boot** in deinen UEFI-Einstellungen. Setze auf ASUS-Boards zusätzlich **OS Type** auf **Windows UEFI Mode**. |
| Ein `extra signature`-Fehler | Ein anderes Werkzeug, wie `sbctl sign`, hat die Boot-Dateien von Omarchy erneut signiert. Führe `sudo omarchy boot secure status` aus und verwende `sudo sbctl remove-file <path>` für jeden Pfad, der in der Zeile `sbctl tracking` aufgeführt ist. Wenn der Fehler den Kernel nennt, installiere ihn mit `sudo pacman -S linux-omarchy` neu. Wenn er den Loader nennt, führe `sudo pacman -S systemd-boot-omarchy-signed` aus. Führe anschließend `sudo omarchy-boot-rebuild` aus. Verwende `sbctl sign` nicht für die Dateien von Omarchy. |
| Der Werksreset oder die Wiederherstellung eines Snapshots weigert sich, ausgeführt zu werden | [Schalte Secure Boot zuerst aus](#turn-off-secure-boot). |

## Signaturschlüssel

Der öffentliche Schlüssel für alle ISO-Signaturen und das Omarchy-Repo-Paket ist `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bei openpgp.org verifizieren](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Das Paket `omarchy/omarchy-keyring` enthält diesen Schlüssel ebenfalls und wird verwendet, um mögliche Updates nahtlos auszurollen.

Du findest die Signatur für jede ISO-Veröffentlichung, indem du `.sig` an ihre URL anhängst, zum Beispiel `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` oder `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
