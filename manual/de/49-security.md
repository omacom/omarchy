# Sicherheit

Omarchy nimmt Sicherheit extrem ernst. Dies soll ein Betriebssystem sein, mit dem du _Real Work_ in der _Real World_ erledigen kannst, wo der Verlust eines Laptops nicht zu einem Sicherheitsnotfall führen darf. Direkt nach der Installation, ohne dass du etwas einrichten musst:

- **Das aktuelle Omarchy-ISO verschlüsselt dein System und deine Dateien.** Es verwendet LUKS, die standardmäßige Linux-Festplattenverschlüsselung. Dein Festplattenpasswort schützt deine Dateien, falls dein Computer verloren geht oder gestohlen wird. Ältere Installationen wurden möglicherweise ohne Verschlüsselung eingerichtet.
- **Die Firewall ist eingeschaltet.** Der gesamte eingehende Datenverkehr wird blockiert, außer dem wenigen, das ein Heimnetzwerk braucht. Siehe [die Firewall](#the-firewall).
- **Sicherheitsbehebungen kommen schnell an.** Arch, die Distribution, auf der Omarchy basiert, ist eine Rolling-Release-Distribution, sodass eine Behebung für jede Schwachstelle verfügbar ist, sobald sie paketiert wurde. Führe `omarchy update` aus, und du hast sie.
- **Deine Software kommt von einer kurzen Liste von Quellen.** Siehe [woher deine Software kommt](#where-your-software-comes-from).

Der Rest dieses Kapitels behandelt, was du ändern kannst: deine Passwörter, wann die Maschine danach fragt, wie du eine Maschine weitergibst und Secure Boot. Für Fingerabdruck- und FIDO2-Anmeldung siehe [Hardware-Authentifizierung](38-hardware-authentication.md).

## Passwörter ändern

Eine verschlüsselte Installation hat zwei Passwörter: eines entsperrt das Laufwerk beim Booten, das andere ist für die Anmeldung und `sudo`. Das Setup macht sie gleich, und _Update > Password_ im Omarchy-Menü (`Super + Space`) ändert beide zusammen, sodass sie gleich bleiben. Es fragt nach dem aktuellen Laufwerkspasswort, dann nach dem neuen, ändert das des Laufwerks und setzt dann dein Anmeldepasswort passend dazu.

- Auf einer Maschine ohne Laufwerksverschlüsselung ändert es nur dein Anmeldepasswort.
- Falls eine Änderung unterbrochen wird, führe _Update > Password_ erneut aus. Es fragt nach dem Passwort, das das Laufwerk jetzt entsperrt, beendet die Änderung und setzt dein Anmeldepasswort darauf.
- Um das Passwort eines anderen verschlüsselten Laufwerks zu ändern, führe `omarchy drive password` in einem Terminal aus.

## Passwortloses sudo

Manchmal willst du, dass `sudo` aufhört zu fragen, am häufigsten, wenn ein AI-Agent eine lange Strecke Systemarbeit für dich erledigt. _Setup > Security > Passwordless Sudo_ schaltet das ein, und es bleibt eingeschaltet, auch über Neustarts hinweg, bis du es ausschaltest. Ein rotes Warnsymbol sitzt die ganze Zeit neben den anderen Indikatoren in der oberen Leiste. Klicke es an, oder führe den Befehl erneut aus, um passwortloses sudo auszuschalten. Von einem Terminal ist es `omarchy security passwordless sudo`.

Falls der Befehl einen Autorisierungs- oder Bereinigungsfehler meldet, behebe ihn, bevor du es erneut versuchst: Ein Fehler bedeutet nicht, dass passwortloses sudo ausgeschaltet ist.

Sei dir bei diesem Punkt im Klaren: Solange es eingeschaltet ist, kann alles, was als dein Benutzer läuft, alles als root tun, ohne gefragt zu werden. Das ist der ganze Sinn, und es ist auch das ganze Risiko.

## Laufwerkssperre

Auf einem Computer mit einem TPM 2.0-Sicherheitschip bindet _Setup > Security > Disk Lock_ deine verschlüsselte Festplatte an diesen Computer. Du tippst beim Start immer noch dasselbe Festplattenpasswort, aber es funktioniert nur zusammen mit dem Chip, sodass jemand, der die Festplatte herausnimmt oder sie kopiert, sie nicht nur mit dem Passwort öffnen kann. Eine neue Installation schaltet dies normalerweise von selbst ein, wenn der Computer es unterstützt, lässt es aber auf einer verschlüsselten Festplatte ausgeschaltet, die du selbst vorbereitet hast.

Das Einschalten gibt dir einen Wiederherstellungsschlüssel, es sei denn, die Festplatte hat bereits einen. Speichere ihn in deinem Passwortmanager: Er öffnet die Festplatte, falls der Chip je zurückgesetzt oder ersetzt wird. Wähle Disk Lock erneut, um es auszuschalten, was du tun solltest, bevor du die Festplatte in einen anderen Computer bewegst oder das Motherboard ersetzt. In einem Terminal tut `omarchy security tpm` dasselbe.

## Passwortlose Anmeldung

Einige Maschinen müssen starten, ohne dass jemand da ist, um das Festplattenpasswort zu tippen: eine entfernte Maschine, ein Heimserver oder eine, die du einem Agenten übergeben hast. _Setup > Security > Passwordless Login_ legt einen Schlüssel, der die Festplatte entsperrt, in das Boot-Image, sodass die Maschine direkt zu deinem Desktop bootet. Auch das Aufwachen aus dem Schlaf hört auf, nach deinem Passwort zu fragen. Es bleibt eingeschaltet, mit einem roten Warnsymbol in der oberen Leiste, bis du dieses Symbol anklickst oder es erneut ausführst, um es auszuschalten, was den Schlüssel von der Festplatte entfernt.

Solange es eingeschaltet ist, schützt die Verschlüsselung die Maschine nicht mehr gegen jemanden, der sie mitnimmt: Der Schlüssel reist mit ihr. Schalte es nur so lange ein, wie du es brauchst. (Für unbeaufsichtigte Installationen solcher Maschinen siehe [unbeaufsichtigte Installationen](06-unattended-installs.md).)

## SSH-Schlüssel

Jeder Computer mit einem TPM, dem Sicherheitschip, der seit 2016 in den meisten Laptops verbaut ist, kann einen eigenen SSH-Schlüssel haben, der an diesen Chip gebunden ist. Nichts Geheimes wird je zwischen deinen Computern kopiert, und der Verlust eines Laptops bedeutet, einen Schlüssel zu entfernen. Führe `omarchy security ssh key` aus, um den öffentlichen Schlüssel dieses Computers zu sehen. Beim ersten Mal erstellt es einen.

Der Schlüssel funktioniert ohne Passphrase oder Abfrage, und seine Datei ist auf jeder anderen Maschine nutzlos, sodass er nicht abgezogen und anderswo verwendet werden kann. Ein Programm, das als du auf diesem Computer läuft, kann ihn dennoch verwenden, solange es läuft. TPM-Schlüssel sind ECDSA, nicht Ed25519, was GitHub und OpenSSH beide akzeptieren.

Ein Computer ohne TPM, wie ein Apple Silicon Mac, bekommt keinen Schlüssel von Omarchy. Bringe deinen eigenen mit, mit einer Passphrase.

Um den Schlüssel zwischen deinen Computern zu verwenden, melde dich mit `gh auth login` an, um Publish und Revoke im SSH-Menü anzuzeigen.

1. Wähle _Setup > Security > SSH > Publish Key to GitHub_ auf jedem Computer, oder führe `omarchy security ssh publish` aus. Es erstellt den Schlüssel, falls noch keiner vorhanden ist, kopiert ihn und öffnet GitHubs Seite zum Hinzufügen. Benenne ihn mit dem Namen des Computers, damit du sie unterscheiden kannst. Das ist auch das, was dir `git push` über SSH ermöglicht.
2. Auf einem Computer, bei dem du dich anmelden willst, wähle _Setup > Security > SSH > Allow Logins_ und wähle, deine Schlüssel von GitHub zu holen.
3. Wenn du einen Computer hinzufügst oder ausmusterst, wähle _Setup > Security > SSH > Sync Keys from GitHub_ (oder führe `omarchy security ssh sync` aus) auf den Computern, bei denen du dich anmeldest. Es fügt die seitdem veröffentlichten Schlüssel hinzu und entfernt die, die du von GitHub gelöscht hast. Von Hand hinzugefügte Schlüssel bleiben unberührt. Jedes Konto ist an seine GitHub-Konto-ID gebunden, sodass, falls jemals jemand anderes deinen Benutzernamen übernimmt, die Synchronisierung sich weigert, statt deren Schlüssel hereinzulassen. Nach dem Umbenennen deines eigenen Kontos synchronisiere den neuen Namen.

Um einen Computer auszumustern oder einen verlorenen abzusperren, wähle _Setup > Security > SSH > Revoke Key on GitHub_ (oder führe `omarchy security ssh revoke` aus). Es öffnet GitHubs Seite deiner Schlüssel und zeigt den Fingerabdruck dieses Computers, damit du den richtigen löschen kannst, dann synchronisiere wie in Schritt 3. Falls du den letzten Schlüssel auf deinem GitHub-Konto löschst, weigert sich die Synchronisierung, statt dich auszusperren, also entferne seine `github:`-Zeile von Hand aus `~/.ssh/authorized_keys`.

Falls jeder Schlüssel auf einem synchronisierten Konto bereits lokale SSH-Einschränkungen hat, zeichnet die Synchronisierung seine GitHub-Konto-ID in einem `# omarchy-ssh-sync`-Kommentar in `~/.ssh/authorized_keys` auf. Entferne diesen Kommentar, um die Synchronisierung zu stoppen, während du deine eingeschränkten Schlüssel behältst.

GitHub entfernt Schlüssel, die ein Jahr lang nicht mit ihm verwendet wurden. Ein Computer, der sich nur je bei deinen anderen Computern anmeldet, fällt auf diese Weise heraus, und die nächste Synchronisierung entfernt seinen Zugriff.

## SSH-Agent

Auf einem Computer mit einem TPM führt Omarchy direkt nach der Installation einen SSH-Agenten aus: den TPM-Agenten, der den Schlüssel dieses Computers hält. Andere Schlüssel, die du mit `ssh-add` hinzufügst, gehen dahinter an OpenSSHs eigenen Agenten, sodass ein Agent beide bedient und du die Passphrase eines Schlüssels einmal pro Anmeldung tippst.

Falls du zuvor den älteren gcr-Agenten eingerichtet hast, hat Omarchy ihn in Ruhe gelassen. Wähle _Setup > Security > SSH > Switch to TPM_, um zu wechseln, dann melde dich ab und wieder an. Es erstellt den Schlüssel dieses Computers, und falls `~/.ssh/config` ssh zu gcr sendet, zeigt diese Zeile auf den TPM-Agenten und behält die alte Datei als `~/.ssh/config.bak`. Führe `ssh-add path/to/private-key` nach jeder Anmeldung aus, um einen Schlüssel zu entsperren, den gcr aus deinem Schlüsselbund zu entsperren pflegte.

Falls du 1Password für SSH verwendest, sendet seine `IdentityAgent`-Zeile in `~/.ssh/config` ssh am Schlüssel dieses Computers vorbei, und `omarchy security ssh key` sagt das. Entferne diese Zeile, um den TPM-Schlüssel zu verwenden, oder behalte beide: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` zeigt, wie du den TPM-Agenten auch 1Passwords Schlüssel erreichen lässt.

## Die Firewall

Die Firewall ist standardmäßig eingeschaltet und blockiert den gesamten eingehenden Datenverkehr, mit einigen Ausnahmen:

| Eingehend erlaubt | Warum |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) Dateifreigabe |
| Multicast DNS (Port 5353) | Lässt Drucker und andere Geräte in deinem Netzwerk einander finden. Es kündigt dort auch den Namen deines Computers an. |
| Ping, DHCP und UPnP-Discovery | UFWs Standardfreigaben, einschließlich des Abrufens einer Adresse von deinem Router |
| DNS-Abfragen von Docker-Containern | Nur an der Docker-Bridge-Adresse (172.17.0.1) akzeptiert, dem eigenen Resolver des Computers, aus den privaten Adressbereichen, die Docker seinen Containern gibt |

Zwei weitere Dinge sind gesperrt, von denen du vielleicht erwarten würdest, dass sie offen sind:

- **SSH ist ausgeschaltet**, bis du es über _Setup > Security > SSH > Allow Logins_ einschaltest, was deinen SSH-Schlüssel autorisiert, Passwort-Anmeldungen ausschaltet und erst dann Port 22 öffnet (ratenbegrenzt gegen Brute-Force). _Stop Logins_ im selben Menü schaltet es wieder aus.
- **Docker kann nicht versehentlich Ports zur Welt öffnen.** Omarchy verwendet das [ufw-docker](https://github.com/chaifeng/ufw-docker)-Setup, um zu verhindern, dass deine Container exponiert werden.

## Woher deine Software kommt

Standardmäßig verlässt sich Omarchy nur auf Pakete aus Archs eigenen core/extra/multilib-Repositories (auf ARM-Maschinen denen von Arch Linux ARM) und seinem eigenen Omarchy Package Repository. Du kannst Software aus dem AUR installieren, aber die Basisinstallation tut das nicht. Nur wenige optionale Installationen, wie die Browser von Drittanbietern, ziehen aus dem AUR.

Omarchys Distributionsinfrastruktur (die ISOs, die Omarchy-Pakete, der Arch-Mirror) wird auf Cloudflares CDN gehostet, hinter seinem DDoS-Schutz, was sie verfügbar hält. Alles ist signiert, siehe [Signaturschlüssel](#signing-keys).

## Eine Maschine weitergeben, die du bereits verwendet hast

Falls du deine Maschine an jemand anderen weitergibst, musst du sie nicht neu installieren. Führe _Remove > Factory Reset_ im Omarchy-Menü aus, tippe `reset` zur Bestätigung, gib dein Laufwerksverschlüsselungspasswort ein, falls du danach gefragt wirst, und starte neu.

Das löscht jedes Benutzerkonto und alles in `/home`, wirft alle Pakete und Systemänderungen weg, die du seit der Installation vorgenommen hast, und löscht die Identität der Maschine: Netzwerkverbindungen, Host-Schlüssel und alles. Was wieder hochfährt, ist der Einrichtungsassistent vom ersten Booten, bereit für seinen neuen Besitzer, seinen eigenen Namen und ein Passwort einzugeben, das auch das Laufwerk entsperrt, falls es verschlüsselt ist.

Drei Dinge, die du zuerst wissen solltest:

- Es funktioniert, indem es den Baseline-[Snapshot](48-system-snapshots.md) wiederherstellt, den das Installationsprogramm aufnimmt, sodass es nur auf Maschinen verfügbar ist, die vom Omarchy-ISO installiert wurden.
- Ein Factory Reset ist kein sicheres Löschen. Auf einem unverschlüsselten Laufwerk löscht es deine Dateien, und auf einem verschlüsselten ändert es das Passwort, ohne das, was da war, neu zu verschlüsseln. Falls die Daten sensibel waren, verwende das Secure-Erase-Verfahren des Laufwerksherstellers, bevor du neu installierst und die Maschine weitergibst.
- Falls du Secure Boot eingeschaltet hast, [schalte es aus](#turn-off-secure-boot), bevor du zurücksetzt. Eine Maschine, die für Secure Boot zu systemd-boot bewegt wurde, geht zu ihrem ursprünglichen Bootloader zurück, sodass ihr nächster Besitzer Secure Boot von Anfang an einrichtet.

## Signaturschlüssel

Jedes Omarchy-ISO und -Paket ist signiert, sodass du prüfen kannst, dass das, was du heruntergeladen hast, das ist, was Omarchy veröffentlicht hat. Der öffentliche Schlüssel für alle ISO-Signaturen und Omarchy-Repo-Pakete ist `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bei openpgp.org überprüfen](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Das Paket `omarchy/omarchy-keyring` enthält ihn ebenfalls, und es ist der Weg, wie jede zukünftige Schlüsseländerung deine Maschine erreicht.

Du kannst die Signatur für jedes ISO-Release finden, indem du `.sig` zu seiner URL hinzufügst, wie `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` oder `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Die ISOs der China-Edition beginnen stattdessen mit `omarchy-cn`, wie `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot lässt deinen Computer prüfen, dass der Bootloader (das kleine Programm, das Omarchy startet) und der Kernel signiert sind, bevor es sie startet, sodass nichts Manipuliertes beim Booten laden kann. Du brauchst es nicht für den alltäglichen Gebrauch, aber einige Spiele tun es, wie [Fortnite](23-gaming.md#fortnite).

Es funktioniert auf den meisten Intel- und AMD-PCs und auf UEFI-ARM64-Maschinen mit TPM 2.0, ARM SMMU und dem signierten ARM64-Kernel (`linux-omarchy-efi-signed`, wie unterstützten Snapdragon-Laptops). Es ist nicht auf Macs, dem Raspberry Pi, dem Steam Deck, dem HP ZBook Ultra G3a 16 oder ARM-Maschinen ohne TPM 2.0 oder UEFI-Secure-Boot-Schlüsselverwaltung verfügbar. Das ZBook braucht einen Sleep-Workaround, der mit Secure Boot in Konflikt steht.

Der einfachste Weg, es einzurichten, ist _Setup > Security > Secure Boot_ im Omarchy-Menü (`Super + Space`), das dich durch die Einrichtung führt und sich nach jedem Neustart erneut öffnet. Falls dieser Menüpunkt nicht da ist, ist Secure Boot auf dieser Installation nicht verfügbar. Die folgenden Schritte sind dasselbe, von Hand gemacht. Auf MSI-Boards prüfe auch das Firmware-Preset in Schritt 4 von [Secure Boot einschalten](#turn-on-secure-boot).

Mehrere Schritte passieren in deinen UEFI-Einstellungen, dem Firmware-Setup-Bildschirm, der früher BIOS genannt wurde. `systemctl reboot --firmware-setup` startet direkt dorthin neu.

### Bevor du beginnst

Wisse, was du aufgibst:

- Ruhezustand funktioniert nicht, solange Secure Boot eingeschaltet ist.
- Einige ältere Snapshots können nicht wiederhergestellt werden.

Prüfe dann jeden dieser Punkte:

- **Windows mit BitLocker?** [Setze BitLocker aus](#windows-and-bitlocker), bevor du etwas in deinen UEFI-Einstellungen änderst.
- **Auf dem neuesten Stand?** Führe `omarchy update` aus und starte neu, falls es dich dazu auffordert.
- **TPM 2.0 und IOMMU eingeschaltet?** Schalte in deinen UEFI-Einstellungen **TPM 2.0** ein, den Sicherheitschip in deinem Computer (oft Intel PTT oder AMD fTPM genannt), und **IOMMU**, das abgrenzt, worauf Geräte im Speicher zugreifen können (Intel VT-d oder AMD-Vi).
- **Kannst du die Secure-Boot-Schlüssel löschen?** Deine UEFI-Einstellungen müssen dich das lassen. Einige Laptops, wie viele Razer Blades, tun das nicht und können Secure Boot noch nicht verwenden.
- **Noch auf Limine mit einer MBR-Festplatte?** Bevor Omarchy für Secure Boot zu systemd-boot wechseln kann, muss die Festplatte, die deine EFI-Systempartition enthält, GPT verwenden. Der Wechsel stoppt, bevor er Änderungen vornimmt, falls er MBR (`dos`) findet.
- **Welcher Bootloader?** Führe `omarchy boot backend` aus. Falls es `limine` sagt, musst du das Menü statt der folgenden Schritte verwenden, weil es deinen Computer zuerst zu systemd-boot bewegt, dem Bootloader, den Secure Boot braucht. Das braucht zwei Neustarts und kann nicht rückgängig gemacht werden. Der Wechsel löscht deine älteren Snapshots, und Windows kann aus dem Boot-Menü fallen, also stelle sicher, dass das eigene Boot-Menü deines Computers Windows starten kann, bevor du beginnst.

### Secure Boot einschalten

1. Prüfe, ob dein Computer bereit ist.

   ```bash
   sudo omarchy boot secure --check
   ```

   Falls es nichts ausgibt, bist du bereit. Falls es ein Problem meldet, behebe es (siehe [Fehlerbehebung](#troubleshooting)) und führe die Prüfung erneut aus.

2. Falls du Omarchy Secure Boot bereits eingerichtet und seine Schlüssel behalten hast, oder du deine Schlüssel mit `sbctl` verwaltest, springe zu Schritt 3. Falls du auf andere benutzerdefinierte Secure-Boot-Schlüssel angewiesen bist, halte hier an und sprich mit demjenigen, der diese Schlüssel verwaltet. Sie zu löschen, kann ein anderes Betriebssystem am Booten hindern. Andernfalls starte mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu, lösche alle Secure-Boot-Schlüssel, wie in der Tabelle unten gezeigt, dann speichere und beende.

3. Zurück in Omarchy registriere die Secure-Boot-Schlüssel:

   ```bash
   sudo omarchy boot secure enable
   ```

   Auf dem Snapdragon X2 HP OmniBook Ultra 14 starte direkt mit `systemctl reboot --firmware-setup` in die UEFI-Einstellungen neu und setze **Secure Boot** auf **Enabled**, bevor du Omarchy bootest. Beim ersten Booten unmittelbar nach **Clear All Secure Boot Keys** kann HP-Firmware neu registrierte Schlüssel einmal löschen (selbst wenn du direkt in UEFI eintrittst); falls UEFI immer noch **Platform Key: Not Enrolled** zeigt, beende ohne zu speichern, registriere einmal mehr, dann aktiviere **Secure Boot** in UEFI. Auf anderen Modellen starte normal neu.

4. Die meisten Computer schalten Secure Boot danach von selbst ein. Falls deiner das nicht tut, schalte es in deinen UEFI-Einstellungen ein. Auf ASUS-Boards setze auch **OS Type** auf **Windows UEFI Mode**.

   Auf MSI-Boards stelle sicher, dass, falls deine UEFI-Einstellungen eine **Secure Boot Preset**-Option haben, sie auf **Maximum Security** gesetzt ist, selbst wenn Secure Boot automatisch eingeschaltet wurde. Tue dies, bevor du BitLocker fortsetzt, falls du es ausgesetzt hast. Das **Hardware/OS Compatibility**-Preset kann Boot-Komponenten erlauben, die Signaturprüfungen nicht bestehen.

5. Prüfe, dass es funktioniert. Jede Zeile sollte `PASS` sagen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Falls du BitLocker ausgesetzt hast, boote in Windows und [schalte es wieder ein](#windows-and-bitlocker).

### Secure-Boot-Schlüssel löschen

Wähle die Option, die **alle** Schlüssel löscht. Wähle nicht **Restore Factory Keys**, **Reset All Keys** oder **Reset BIOS Defaults**. Menünamen variieren zwischen Modellen, also schaue im Handbuch deines Computers nach, falls du es nicht finden kannst.

| Marke | Wo du es findest |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: Aktiviere **Custom Mode**, dann **Delete All Keys**. Lasse Custom Mode eingeschaltet. Auf Modellen mit einem InsydeH2O-_Security_-Menü (wie dem XPS 13 DX13260) setze **Secure Boot** auf **Enabled**, **Select Secure Mode** auf **Audit Mode**, dann aktiviere unter _Expert Key Management_ **Custom Mode** und setze **Delete all Keys** auf **YES**; akzeptiere jeden Bestätigungscode, der beim Neustart gezeigt wird. Siehe [Fehlerbehebung](#troubleshooting). Falls der Bildschirm danach beim Start auf einem Desktop mit einer Grafikkarte schwarz bleibt, stecke den Monitor stattdessen ins Motherboard. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Auf einigen Modellen löscht **Reset to Setup Mode** sie nicht alle. |
| **ASUS** | _Boot > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, schalte **Provision Factory Default Keys** aus, dann _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Reset to Setup Mode_. Antworte mit Nein, falls es anbietet, **Reset without saving** zu tun. |
| **ASRock** | _Security > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (oder _Boot Options_ auf OmniBook): **Clear All Secure Boot Keys**, dann bestätige, wenn du neu startest. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lasse **Enforce Secure Boot** eingeschaltet. |

### Windows und BitLocker

BitLocker ist Windows-Festplattenverschlüsselung, und es kann seinen Wiederherstellungsschlüssel verlangen, wenn sich das Boot-Setup ändert. Falls du also auch Windows mit BitLocker verwendest, setze es aus, während du Secure Boot einrichtest. (Aussetzen reicht hier aus. Omarchy neben Windows zu installieren ist anders: Dafür muss BitLocker [vollständig ausgeschaltet werden](04-dual-boot-install.md#bitlocker).)

Speichere zuerst deinen 48-stelligen Wiederherstellungsschlüssel irgendwo anders als auf diesem Computer. Öffne dann, bevor du irgendwelche UEFI-Einstellungen änderst, ein Terminal als Administrator in Windows und führe aus:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wenn du bereit bist, BitLocker wieder einzuschalten, starte Windows aus dem eigenen Boot-Menü deines Computers und führe dies in einem Administrator-Terminal aus.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ausschalten

1. Falls du Windows mit BitLocker verwendest, [setze es zuerst aus](#windows-and-bitlocker).
2. Starte mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu und setze **Secure Boot** auf **Disabled**.
3. Zurück in Omarchy führe aus:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Falls du BitLocker ausgesetzt hast, boote in Windows und [schalte es wieder ein](#windows-and-bitlocker).

### Fehlerbehebung

| Problem | Lösung |
|---|---|
| Die Prüfung erwähnt DKMS-Module | DKMS-Module sind Treiber, die dein Computer selbst gebaut hat, und Secure Boot kann diese nicht laden. Entferne das `-dkms`-Paket, das es nennt, und seinen übrig gebliebenen Ordner in `/var/lib/dkms`, oder ersetze es durch Omarchys signierte Version, wie `linux-omarchy-nvidia-open` für `nvidia-open-dkms`. Für Xbox-Controller führe `omarchy install gaming xbox-controllers` aus. Signierte Treiber brauchen `linux-omarchy` als deinen einzigen Kernel und nicht von Updates zurückgehalten. |
| TPM 2.0 fehlt | Schalte **TPM 2.0** (Intel PTT oder AMD fTPM) in deinen UEFI-Einstellungen ein. Falls es eine PCR-Bank-Einstellung gibt, wähle **SHA-256**. |
| IOMMU ist nicht verfügbar | Schalte **Intel VT-d** oder **AMD-Vi** in deinen UEFI-Einstellungen ein. |
| `iommu.passthrough=0 missing or overridden` | Führe `sudo omarchy boot rebuild` aus und starte neu. |
| Ein `immutable`-Schlüsselfehler während der Registrierung | Deine Firmware hat möglicherweise nur einen Schlüssel gelöscht. Falls du mit neuen Schlüsseln einrichtest, verwende die Option, die **alle** Secure-Boot-Schlüssel löscht. |
| Das Setup bittet dich immer wieder, die Schlüssel zu löschen, oder UEFI bietet nur **Audit Mode** an | Lösche auf betroffener Dell-Firmware alle Secure-Boot-Schlüssel und wähle **Audit Mode** in UEFI. Auf XPS 13 DX13260 InsydeH2O-Firmware (Registerkarte _Security_) setze **Secure Boot** auf **Enabled**, **Select Secure Mode** auf **Audit Mode**, dann setze unter _Expert Key Management_ **Custom Mode** auf **Enabled** und **Delete all Keys** auf **YES** und akzeptiere den Bestätigungscode, der beim Neustart gezeigt wird. Die Durchsetzung von Secure Boot bleibt ausgeschaltet, solange die Firmware im Audit Mode ist. Boote Omarchy und öffne _Setup > Security > Secure Boot_. Wähle **Re-enroll Secure Boot keys**, falls angeboten, dann bestätige **Enable Secure Boot now?** und folge den Neustart-Anweisungen des Assistenten. |
| `SecureBoot=0` nach dem Neustart | Schalte **Secure Boot** in deinen UEFI-Einstellungen ein. Auf ASUS-Boards setze auch **OS Type** auf **Windows UEFI Mode**. |
| Ein `extra signature`-Fehler | Ein anderes Werkzeug, wie `sbctl sign`, hat Omarchys Boot-Dateien neu signiert. Führe `sudo omarchy boot secure status` aus und verwende `sudo sbctl remove-file <path>` für jeden Pfad, der auf der `sbctl tracking`-Zeile aufgeführt ist. Falls der Fehler den Kernel nennt, installiere ihn mit `sudo pacman -S linux-omarchy` neu. Falls er den Loader nennt, führe `sudo pacman -S systemd-boot-omarchy-signed` aus. Dann führe `sudo omarchy boot rebuild` aus. Verwende `sbctl sign` nicht auf Omarchys Dateien. |
| Factory Reset oder Snapshot-Wiederherstellung weigert sich zu laufen | [Schalte Secure Boot zuerst aus](#turn-off-secure-boot). |
