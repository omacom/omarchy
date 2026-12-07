# Sicherheit

Omarchy nimmt Sicherheit extrem ernst. Dies soll ein Betriebssystem sein, mit dem du in der _Real World_ _Real Work_ erledigen kannst, bei dem der Verlust eines Laptops nicht zu einem Sicherheitsnotfall führen kann. Direkt nach der Installation, ohne dass du irgendetwas einrichten musst:

- **Das aktuelle Omarchy ISO verschlüsselt dein System und deine Dateien.** Es verwendet LUKS, die Standard-Festplattenverschlüsselung unter Linux. Dein Festplattenpasswort schützt deine Dateien, falls dein Computer verloren geht oder gestohlen wird. Ältere Installationen wurden möglicherweise ohne Verschlüsselung eingerichtet.
- **Die Firewall ist eingeschaltet.** Der gesamte eingehende Datenverkehr wird blockiert, mit Ausnahme des wenigen, das ein Heimnetzwerk braucht. Siehe [die Firewall](#the-firewall).
- **Sicherheitsfixes kommen schnell an.** Arch, die Distribution, auf der Omarchy aufbaut, ist eine Rolling Distribution, sodass ein Fix für jede Schwachstelle verfügbar ist, sobald er paketiert wurde. Führe `omarchy update` aus, und du hast ihn.
- **Deine Software kommt von einer kurzen Liste von Quellen.** Siehe [woher deine Software kommt](#where-your-software-comes-from).

Der Rest dieses Kapitels behandelt, was du ändern kannst: deine Passwörter, wann der Rechner danach fragt, wie du einen Rechner weitergibst und Secure Boot. Informationen zur Anmeldung per Fingerabdruck und FIDO2 findest du unter [hardware authentication](38-hardware-authentication.md).

## Deine Passwörter ändern

Eine verschlüsselte Installation hat zwei Passwörter: eines entsperrt das Laufwerk beim Start, das andere ist für die Anmeldung und `sudo`. Die Einrichtung macht sie gleich, und _Update > Password_ im Omarchy-Menü (`Super + Space`) ändert beide gemeinsam, sodass sie gleich bleiben. Es fragt nach dem aktuellen Laufwerkspasswort, dann nach dem neuen, ändert das des Laufwerks und setzt dann dein Anmeldepasswort entsprechend.

- Auf einem Rechner ohne Laufwerksverschlüsselung ändert es nur dein Anmeldepasswort.
- Wenn eine Änderung unterbrochen wird, führe _Update > Password_ erneut aus. Es fragt nach dem Passwort, das das Laufwerk jetzt entsperrt, schließt die Änderung ab und setzt dein Anmeldepasswort darauf.
- Um das Passwort eines anderen verschlüsselten Laufwerks zu ändern, führe `omarchy drive password` in einem Terminal aus.

## Passwortloses sudo

Manchmal willst du, dass `sudo` aufhört zu fragen, am häufigsten, wenn ein AI-Agent für dich eine lange Strecke Systemarbeit erledigt. _Setup > Security > Passwordless Sudo_ fragt, wie lange der Zugriff erlaubt sein soll: **15 Minuten**, **1 Hour**, **1 Day** oder **Permanently**. Ein rotes Warnsymbol erscheint neben den anderen Indikatoren in der oberen Leiste, solange der Zugriff aktiv ist. Klicke darauf oder führe den Befehl erneut aus, um den Zugriff auszuschalten. Du kannst auch deine eigene Anzahl von Minuten (von 1 bis 1440) mit `omarchy security passwordless sudo 30` übergeben oder `omarchy security passwordless sudo permanent` verwenden.

Zeitlich begrenzter Zugriff läuft automatisch ab, auch unmittelbar nach dem Aufwachen aus einem Suspend, der die Frist überschritten hat. Ein Neustart des Computers beendet ihn vorzeitig. Dauerhafter Zugriff übersteht Neustarts und bleibt aktiviert, bis du ihn deaktivierst.

Ein Omarchy-Update kann zeitlich begrenzten Zugriff vorzeitig beenden. Und wenn der Befehl einen Autorisierungs- oder Bereinigungsfehler meldet, behebe ihn, bevor du es erneut versuchst: Ein Fehler bedeutet nicht, dass der passwortlose Zugriff ausgeschaltet ist.

Sei dir bei dieser Sache im Klaren: Solange sie eingeschaltet ist, kann alles, was als dein Benutzer läuft, alles als root tun, ohne gefragt zu werden. Das ist der ganze Sinn, und es ist auch das ganze Risiko.

## Passwortlose Anmeldung

Manche Rechner müssen starten, ohne dass jemand da ist, um das Festplattenpasswort einzugeben: ein Remote-Rechner, ein Heimserver oder einer, den du einem Agenten überlassen hast. _Setup > Security > Passwordless Login_ legt einen Schlüssel, der die Festplatte entsperrt, in das Boot-Image, sodass der Rechner direkt zu deinem Desktop startet, für den **Next boot**, die **Next 3 boots** oder **Always**. Auch das Aufwachen aus dem Ruhezustand fragt dann nicht mehr nach deinem Passwort. Führe es erneut aus, um es auszuschalten, wodurch der Schlüssel von der Festplatte entfernt wird.

Solange es eingeschaltet ist, schützt die Verschlüsselung den Rechner nicht mehr gegen jemanden, der ihn an sich nimmt: Der Schlüssel reist mit ihm. Schalte es nur so lange ein, wie du es brauchst. (Für unbeaufsichtigte Installationen solcher Rechner siehe [unattended installs](06-unattended-installs.md).)

## SSH-Agent

Wenn dein SSH-Schlüssel eine Passphrase hat, wirst du jedes Mal danach gefragt, wenn du `ssh` oder `git push` verwendest. Ein SSH-Agent hält den entsperrten Schlüssel für dich, sodass du die Passphrase einmal eingibst. Omarchy führt standardmäßig keinen aus, aber es ist ein Schritt, ihn einzuschalten:

1. Wähle _Setup > Security > SSH Agent_ im Omarchy-Menü.
2. Melde dich ab und wieder an, damit jede App davon weiß.

Beim ersten Mal, wenn du einen Schlüssel mit einer Passphrase verwendest, fragt ein Dialog danach, mit der Option, sie in deinem Schlüsselbund zu speichern, damit du nicht erneut gefragt wirst.

Um ihn auszuschalten, wähle _Remove > Services > SSH Agent_ und melde dich ab und wieder an.

Wenn du 1Password für deine SSH-Schlüssel verwendest, brauchst du dies nicht. 1Password hat seinen eigenen Agent.

## Die Firewall

Die Firewall ist standardmäßig eingeschaltet und blockiert den gesamten eingehenden Datenverkehr, mit einigen Ausnahmen:

| Eingehend erlaubt | Warum |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) Dateifreigabe |
| Multicast DNS (Port 5353) | Lässt Drucker und andere Geräte in deinem Netzwerk einander finden. Es kündigt dort auch den Namen deines Computers an. |
| Ping, DHCP und UPnP-Erkennung | UFWs Standardfreigaben, einschließlich des Beziehens einer Adresse von deinem Router |
| DNS-Abfragen von Docker-Containern | Nur an der Docker-Bridge-Adresse (172.17.0.1), dem eigenen Resolver des Computers, aus den privaten Adressbereichen akzeptiert, die Docker seinen Containern gibt |

Zwei weitere Dinge sind abgeriegelt, von denen du erwarten könntest, dass sie offen sind:

- **SSH ist ausgeschaltet**, bis du es über _Setup > Security > SSHD_ einschaltest, was deinen SSH-Schlüssel autorisiert, Passwort-Anmeldungen ausschaltet und erst dann Port 22 öffnet (ratenbegrenzt gegen Brute Force).
- **Docker kann nicht versehentlich Ports zur Welt öffnen.** Omarchy verwendet das [ufw-docker](https://github.com/chaifeng/ufw-docker) Setup, um zu verhindern, dass deine Container exponiert werden.

## Woher deine Software kommt

Standardmäßig verlässt sich Omarchy nur auf Pakete aus Archs eigenen core/extra/multilib-Repositories (auf ARM-Rechnern denen von Arch Linux ARM) und seinem eigenen Omarchy Package Repository. Du kannst Software aus dem AUR installieren, aber die Basisinstallation tut es nicht. Nur wenige optionale Installationen, wie die Drittanbieter-Browser, beziehen aus dem AUR.

Omarchys Distributionsinfrastruktur (die ISOs, die Omarchy-Pakete, der Arch-Mirror) wird auf Cloudflares CDN gehostet, hinter dessen DDoS-Schutz, der sie verfügbar hält. Alles ist signiert, siehe [signing keys](#signing-keys).

## Einen Rechner weitergeben, den du bereits verwendet hast

Wenn du deinen Rechner an jemand anderen weitergibst, musst du ihn nicht neu installieren. Führe _Remove > Factory Reset_ im Omarchy-Menü aus, tippe `reset` zur Bestätigung, gib dein Laufwerksverschlüsselungspasswort ein, falls danach gefragt wird, und starte neu.

Das löscht jedes Benutzerkonto und alles in `/home`, verwirft alle Pakete und Systemänderungen, die du seit der Installation vorgenommen hast, und löscht die Identität des Rechners: Netzwerkverbindungen, Host-Schlüssel und alles. Was hochkommt, ist der Einrichtungsassistent vom ersten Start, bereit für seinen neuen Besitzer, seinen eigenen Namen und ein Passwort einzugeben, das auch das Laufwerk entsperrt, falls es verschlüsselt ist.

Drei Dinge, die du vorher wissen solltest:

- Es funktioniert, indem es den Baseline-[Snapshot](48-system-snapshots.md) wiederherstellt, den das Installationsprogramm erstellt, sodass es nur auf Rechnern verfügbar ist, die vom Omarchy ISO installiert wurden.
- Ein Factory Reset ist kein sicheres Löschen. Auf einem unverschlüsselten Laufwerk löscht es deine Dateien, und auf einem verschlüsselten ändert es das Passwort, ohne das Vorhandene neu zu verschlüsseln. Wenn die Daten sensibel waren, verwende das Secure-Erase-Verfahren des Laufwerksherstellers, bevor du neu installierst und den Rechner weitergibst.
- Wenn du Secure Boot eingeschaltet hast, [schalte es aus](#turn-off-secure-boot), bevor du zurücksetzt. Ein Rechner, der für Secure Boot zu systemd-boot verschoben wurde, geht zu seinem ursprünglichen Bootloader zurück, sodass sein nächster Besitzer Secure Boot von Anfang an einrichtet.

## Signing Keys

Jedes Omarchy ISO und Paket ist signiert, sodass du prüfen kannst, dass das, was du heruntergeladen hast, das ist, was Omarchy veröffentlicht hat. Der öffentliche Schlüssel für alle ISO-Signaturen und Omarchy-Repo-Pakete ist `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verify at openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Das Paket `omarchy/omarchy-keyring` enthält ihn ebenfalls und ist der Weg, auf dem dich jeder zukünftige Schlüsselwechsel erreicht.

Du findest die Signatur für jede ISO-Version, indem du `.sig` an ihre URL anhängst, wie `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` oder `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Die ISOs der China Edition beginnen stattdessen mit `omarchy-cn`, wie `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot lässt deinen Computer prüfen, dass der Bootloader (das kleine Programm, das Omarchy startet) und der Kernel signiert sind, bevor er sie startet, sodass nichts Manipuliertes beim Start geladen werden kann. Du brauchst es nicht für den Alltagsgebrauch, aber manche Spiele tun es, wie [Fortnite](23-gaming.md#fortnite).

Es funktioniert auf den meisten Intel- und AMD-PCs und auf UEFI ARM64-Rechnern mit TPM 2.0, ARM SMMU und dem signierten ARM64-Kernel (`linux-omarchy-efi-signed`, wie unterstützte Snapdragon-Laptops). Es ist nicht verfügbar auf Macs, dem Raspberry Pi, dem Steam Deck, dem HP ZBook Ultra G3a 16 oder ARM-Rechnern ohne TPM 2.0 oder UEFI Secure Boot-Schlüsselverwaltung. Das ZBook braucht einen Sleep-Workaround, der mit Secure Boot in Konflikt steht.

Der einfachste Weg, es einzurichten, ist _Setup > Security > Secure Boot_ im Omarchy-Menü (`Super + Space`), das dich durch alles unten führt und sich nach jedem Neustart erneut öffnet. Wenn dieser Menüpunkt nicht da ist, ist Secure Boot auf dieser Installation nicht verfügbar. Die Schritte unten sind dasselbe, von Hand gemacht.

Mehrere Schritte geschehen in deinen UEFI-Einstellungen, dem Firmware-Einrichtungsbildschirm, der früher BIOS genannt wurde. `systemctl reboot --firmware-setup` startet direkt dorthin neu.

### Bevor du anfängst

Wisse, was du aufgibst:

- Hibernation funktioniert nicht, solange Secure Boot eingeschaltet ist.
- Manche älteren Snapshots können nicht wiederhergestellt werden.

Prüfe dann jeden dieser Punkte:

- **Windows mit BitLocker?** [Suspend BitLocker](#windows-and-bitlocker), bevor du irgendetwas in deinen UEFI-Einstellungen änderst.
- **Auf dem neuesten Stand?** Führe `omarchy update` aus und starte neu, falls es dich dazu auffordert.
- **TPM 2.0 und IOMMU eingeschaltet?** Schalte in deinen UEFI-Einstellungen **TPM 2.0**, den Sicherheitschip in deinem Computer (oft Intel PTT oder AMD fTPM genannt), und **IOMMU** ein, was abgrenzt, worauf Geräte im Speicher zugreifen können (Intel VT-d oder AMD-Vi).
- **Kannst du die Secure Boot-Schlüssel löschen?** Deine UEFI-Einstellungen müssen es dir erlauben. Manche Laptops, wie viele Razer Blades, tun es nicht und können Secure Boot noch nicht verwenden.
- **Noch auf Limine mit einer MBR-Festplatte?** Bevor Omarchy für Secure Boot zu systemd-boot wechseln kann, muss die Festplatte, die deine EFI-Systempartition enthält, GPT verwenden. Der Wechsel stoppt, bevor er Änderungen vornimmt, wenn er MBR (`dos`) findet.
- **Welcher Bootloader?** Führe `omarchy boot backend` aus. Wenn es `limine` sagt, musst du das Menü statt der Schritte unten verwenden, weil es deinen Computer zuerst zu systemd-boot verschiebt, dem Bootloader, den Secure Boot braucht. Das braucht zwei Neustarts und kann nicht rückgängig gemacht werden. Die Verschiebung löscht deine älteren Snapshots, und Windows kann aus dem Boot-Menü fallen, stelle also sicher, dass das eigene Boot-Menü deines Computers Windows starten kann, bevor du anfängst.

### Secure Boot einschalten

1. Prüfe, ob dein Computer bereit ist.

   ```bash
   sudo omarchy boot secure --check
   ```

   Wenn es nichts ausgibt, bist du bereit. Wenn es ein Problem meldet, behebe es (siehe [Troubleshooting](#troubleshooting)) und führe die Prüfung erneut aus.

2. Wenn du Omarchy Secure Boot bereits eingerichtet und seine Schlüssel behalten hast oder deine Schlüssel mit `sbctl` verwaltest, überspringe zu Schritt 3. Wenn du dich auf andere benutzerdefinierte Secure Boot-Schlüssel verlässt, halte hier an und sprich mit demjenigen, der diese Schlüssel verwaltet. Sie zu löschen kann ein anderes Betriebssystem am Starten hindern. Starte ansonsten mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu, lösche alle Secure Boot-Schlüssel, wie in der Tabelle unten gezeigt, speichere dann und beende.

3. Zurück in Omarchy, registriere die Secure Boot-Schlüssel:

   ```bash
   sudo omarchy boot secure enable
   ```

   Starte auf dem Snapdragon X2 HP OmniBook Ultra 14 mit `systemctl reboot --firmware-setup` direkt in die UEFI-Einstellungen neu und setze **Secure Boot** auf **Enabled**, bevor du Omarchy startest. Beim ersten Start unmittelbar nach **Clear All Secure Boot Keys** kann die HP-Firmware neu registrierte Schlüssel einmalig löschen (selbst wenn du UEFI direkt aufrufst); wenn UEFI immer noch **Platform Key: Not Enrolled** zeigt, beende ohne zu speichern, registriere einmal mehr erneut und aktiviere dann **Secure Boot** in UEFI. Starte auf anderen Modellen normal neu.

4. Die meisten Computer schalten Secure Boot danach von selbst ein. Wenn deiner es nicht tut, schalte es in deinen UEFI-Einstellungen ein. Setze auf ASUS-Boards außerdem **OS Type** auf **Windows UEFI Mode**.

5. Prüfe, dass es funktioniert. Jede Zeile sollte `PASS` sagen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Wenn du BitLocker ausgesetzt hast, starte in Windows und [turn it back on](#windows-and-bitlocker).

### Secure Boot-Schlüssel löschen

Wähle die Option, die **all** Schlüssel löscht. Wähle nicht **Restore Factory Keys**, **Reset All Keys** oder **Reset BIOS Defaults**. Menünamen variieren zwischen Modellen, konsultiere also das Handbuch deines Computers, wenn du es nicht finden kannst.

| Marke | Wo du es findest |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: Aktiviere **Custom Mode**, dann **Delete All Keys**. Lass Custom Mode eingeschaltet. Wenn der Bildschirm danach beim Start auf einem Desktop mit einer Grafikkarte schwarz bleibt, stecke den Monitor stattdessen in das Motherboard. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Auf manchen Modellen löscht **Reset to Setup Mode** sie nicht alle. |
| **ASUS** | _Boot > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, schalte **Provision Factory Default Keys** aus, dann _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Reset to Setup Mode_. Antworte mit Nein, wenn es **Reset without saving** anbietet. |
| **ASRock** | _Security > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (oder _Boot Options_ auf dem OmniBook): **Clear All Secure Boot Keys**, bestätige dann, wenn du neu startest. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lass **Enforce Secure Boot** eingeschaltet. |

### Windows und BitLocker

BitLocker ist Windows' Festplattenverschlüsselung, und es kann seinen Wiederherstellungsschlüssel verlangen, wenn sich das Boot-Setup ändert. Wenn du also auch Windows mit BitLocker verwendest, setze es aus, während du Secure Boot einrichtest. (Aussetzen reicht hier. Omarchy neben Windows zu installieren ist anders: Dafür muss BitLocker [turned off completely](04-dual-boot-install.md#bitlocker) sein.)

Speichere zuerst deinen 48-stelligen Wiederherstellungsschlüssel irgendwo anders als auf diesem Computer. Öffne dann, bevor du irgendwelche UEFI-Einstellungen änderst, ein Terminal als Administrator in Windows und führe Folgendes aus:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wenn du bereit bist, BitLocker wieder einzuschalten, starte Windows aus dem eigenen Boot-Menü deines Computers und führe dies in einem Administrator-Terminal aus.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ausschalten

1. Wenn du Windows mit BitLocker verwendest, [suspend it](#windows-and-bitlocker) zuerst.
2. Starte mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu und setze **Secure Boot** auf **Disabled**.
3. Zurück in Omarchy, führe Folgendes aus:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Wenn du BitLocker ausgesetzt hast, starte in Windows und [turn it back on](#windows-and-bitlocker).

### Troubleshooting

| Problem | Fix |
|---|---|
| Die Prüfung erwähnt DKMS-Module | DKMS-Module sind Treiber, die dein Computer selbst gebaut hat, und Secure Boot kann diese nicht laden. Entferne das `-dkms`-Paket, das es nennt, und seinen übrig gebliebenen Ordner in `/var/lib/dkms`, oder ersetze es durch Omarchys signierte Version, wie `linux-omarchy-nvidia-open` für `nvidia-open-dkms`. Führe für Xbox-Controller `omarchy install gaming xbox-controllers` aus. Signierte Treiber brauchen `linux-omarchy` als deinen einzigen Kernel, der nicht von Updates zurückgehalten wird. |
| TPM 2.0 fehlt | Schalte **TPM 2.0** (Intel PTT oder AMD fTPM) in deinen UEFI-Einstellungen ein. Wenn es eine PCR-Bank-Einstellung gibt, wähle **SHA-256**. |
| IOMMU ist nicht verfügbar | Schalte **Intel VT-d** oder **AMD-Vi** in deinen UEFI-Einstellungen ein. |
| `iommu.passthrough=0 missing or overridden` | Führe `sudo omarchy boot rebuild` aus und starte neu. |
| Ein `immutable` Schlüsselfehler während der Registrierung | Deine Firmware hat möglicherweise nur einen Schlüssel gelöscht. Wenn du mit neuen Schlüsseln einrichtest, verwende die Option, die **all** Secure Boot-Schlüssel löscht. |
| `SecureBoot=0` nach dem Neustart | Schalte **Secure Boot** in deinen UEFI-Einstellungen ein. Setze auf ASUS-Boards außerdem **OS Type** auf **Windows UEFI Mode**. |
| Ein `extra signature` Fehler | Ein anderes Tool, wie `sbctl sign`, hat Omarchys Boot-Dateien erneut signiert. Führe `sudo omarchy boot secure status` aus und verwende `sudo sbctl remove-file <path>` für jeden Pfad, der in der `sbctl tracking` Zeile aufgelistet ist. Wenn der Fehler den Kernel nennt, installiere ihn mit `sudo pacman -S linux-omarchy` neu. Wenn er den Loader nennt, führe `sudo pacman -S systemd-boot-omarchy-signed` aus. Führe dann `sudo omarchy boot rebuild` aus. Verwende `sbctl sign` nicht für Omarchys Dateien. |
| Factory Reset oder Snapshot-Wiederherstellung weigert sich zu laufen | [Turn off Secure Boot](#turn-off-secure-boot) zuerst. |
