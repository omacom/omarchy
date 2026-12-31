# Sicherheit

Omarchy nimmt Sicherheit extrem ernst. Das soll ein Betriebssystem sein, mit dem du _echte Arbeit_ in der _echten Welt_ erledigen kannst, wo ein verlorener Laptop nicht zu einem Sicherheitsnotfall führen darf. Direkt nach der Installation, ohne dass du irgendetwas einrichten musst:

- **Die aktuelle Omarchy-ISO verschlüsselt dein System und deine Dateien.** Sie verwendet LUKS, die Standard-Festplattenverschlüsselung unter Linux. Dein Festplattenpasswort schützt deine Dateien, falls dein Computer verloren geht oder gestohlen wird. Ältere Installationen wurden möglicherweise ohne Verschlüsselung eingerichtet.
- **Die Firewall ist eingeschaltet.** Der gesamte eingehende Datenverkehr wird blockiert, bis auf das Wenige, das ein Heimnetzwerk braucht. Siehe [die Firewall](#the-firewall).
- **Sicherheitskorrekturen kommen schnell.** Arch, die Distribution, auf der Omarchy basiert, ist eine Rolling Distribution, sodass eine Korrektur für jede Schwachstelle verfügbar ist, sobald sie paketiert wurde. Führe `omarchy update` aus, und du hast sie.
- **Deine Software kommt von einer kurzen Liste von Quellen.** Siehe [woher deine Software kommt](#where-your-software-comes-from).

Der Rest dieses Kapitels behandelt, was du ändern kannst: deine Passwörter, wann die Maschine nach ihnen fragt, wie du eine Maschine weitergibst und Secure Boot. Zu Fingerabdruck- und FIDO2-Anmeldung siehe [Hardware-Authentifizierung](38-hardware-authentication.md).

## Deine Passwörter ändern

Eine verschlüsselte Installation hat zwei Passwörter: eines entsperrt das Laufwerk beim Booten, das andere ist für die Anmeldung und `sudo`. Bei der Einrichtung werden sie gleich gesetzt, und _Update > Password_ im Omarchy-Menü (`Super + Space`) ändert beide zusammen, sodass sie gleich bleiben. Es fragt nach dem aktuellen Laufwerkspasswort, dann nach dem neuen, ändert das des Laufwerks und setzt dann dein Anmeldepasswort passend dazu.

- Auf einer Maschine ohne Laufwerksverschlüsselung ändert es nur dein Anmeldepasswort.
- Falls eine Änderung unterbrochen wird, führe _Update > Password_ erneut aus. Es fragt nach dem Passwort, das das Laufwerk jetzt entsperrt, schließt die Änderung ab und setzt dein Anmeldepasswort darauf.
- Um das Passwort eines anderen verschlüsselten Laufwerks zu ändern, führe `omarchy drive password` in einem Terminal aus.

## Passwortloses sudo

Manchmal willst du, dass `sudo` aufhört zu fragen, am häufigsten, wenn ein KI-Agent eine lange Strecke Systemarbeit für dich erledigt. _Setup > Security > Passwordless Sudo_ schaltet das ein, und es bleibt eingeschaltet, auch über Neustarts hinweg, bis du es ausschaltest. Ein Warnsymbol, in den meisten Themes rot, sitzt die ganze Zeit neben den anderen Anzeigen in der oberen Leiste. Klicke es an oder führe den Befehl erneut aus, um passwortloses sudo auszuschalten. Von einem Terminal aus ist es `omarchy security passwordless sudo`.

Falls der Befehl einen Autorisierungs- oder Bereinigungsfehler meldet, behebe ihn, bevor du es erneut versuchst: Ein Fehler bedeutet nicht, dass passwortloses sudo ausgeschaltet ist.

Sei dir dabei völlig im Klaren: Solange es eingeschaltet ist, kann alles, was als dein Benutzer läuft, ohne Nachfrage alles als root tun. Das ist der ganze Sinn, und es ist auch das ganze Risiko.

## Festplattensperre

Auf einem Computer mit einem TPM 2.0-Sicherheitschip bindet _Setup > Security > Disk Lock_ deine verschlüsselte Festplatte an diesen Computer. Du tippst beim Start weiterhin dasselbe Festplattenpasswort ein, aber es funktioniert nur zusammen mit dem Chip, sodass jemand, der die Festplatte ausbaut oder kopiert, sie mit dem Passwort allein nicht öffnen kann. Eine neue Installation schaltet das normalerweise von selbst ein, wenn der Computer es unterstützt, lässt es aber auf einer verschlüsselten Festplatte, die du selbst vorbereitet hast, ausgeschaltet.

Das Einschalten gibt dir einen Wiederherstellungsschlüssel, es sei denn, die Festplatte hat bereits einen. Speichere ihn in deinem Passwortmanager: Er öffnet die Festplatte, falls der Chip jemals zurückgesetzt oder ersetzt wird. Wähle Disk Lock erneut, um es auszuschalten, was du tun solltest, bevor du die Festplatte in einen anderen Computer einbaust oder das Motherboard austauschst. In einem Terminal macht `omarchy security tpm` dasselbe.

## Passwortlose Anmeldung

Manche Maschinen müssen starten, ohne dass jemand da ist, um das Festplattenpasswort einzugeben: eine Remote-Maschine, ein Heimserver oder eine, die du einem Agenten übergeben hast. _Setup > Security > Passwordless Login_ legt einen Schlüssel, der die Festplatte entsperrt, in das Boot-Image, sodass die Maschine direkt zu deinem Desktop bootet. Auch beim Aufwachen aus dem Ruhezustand fragt sie nicht mehr nach deinem Passwort. Es bleibt eingeschaltet, mit einem Warnsymbol in der oberen Leiste, bis du dieses Symbol anklickst oder es erneut ausführst, um es auszuschalten, was den Schlüssel von der Festplatte entfernt.

Solange es eingeschaltet ist, schützt die Verschlüsselung die Maschine nicht mehr gegen jemanden, der sie mitnimmt: Der Schlüssel reist mit ihr. Schalte es nur so lange ein, wie du es brauchst. (Für unbeaufsichtigte Installationen solcher Maschinen siehe [unbeaufsichtigte Installationen](06-unattended-installs.md).)

## SSH-Schlüssel

Jeder Computer mit einem TPM, dem Sicherheitschip, der seit 2016 in den meisten Laptops verbaut ist, kann einen eigenen SSH-Schlüssel haben, der an diesen Chip gebunden ist. Nichts Geheimes wird jemals zwischen deinen Computern kopiert, und einen Laptop zu verlieren bedeutet, einen Schlüssel zu entfernen. Führe `omarchy security ssh key` aus, um den öffentlichen Schlüssel dieses Computers zu sehen. Beim ersten Mal erstellt es einen.

Der Schlüssel funktioniert ohne Passphrase oder Nachfrage, und seine Datei ist auf jeder anderen Maschine nutzlos, sodass er nicht abgezogen und anderswo verwendet werden kann. Ein Programm, das als du auf diesem Computer läuft, kann ihn trotzdem verwenden, solange es läuft. TPM-Schlüssel sind ECDSA, nicht Ed25519, was sowohl GitHub als auch OpenSSH akzeptieren.

Ein Computer ohne TPM, wie ein Apple Silicon Mac, bekommt von Omarchy keinen Schlüssel. Bring deinen eigenen mit, mit einer Passphrase.

Um den Schlüssel zwischen deinen Computern zu verwenden, melde dich mit `gh auth login` an, damit Publish und Revoke im SSH-Menü angezeigt werden.

1. Wähle _Setup > Security > SSH > Publish Key to GitHub_ auf jedem Computer oder führe `omarchy security ssh publish` aus. Es erstellt den Schlüssel, falls noch keiner vorhanden ist, kopiert ihn und öffnet GitHubs Seite zum Hinzufügen. Benenne ihn mit dem Namen des Computers, damit du sie auseinanderhalten kannst. Das ist auch das, was dir `git push` über SSH ermöglicht.
2. Wähle auf einem Computer, auf dem du dich anmelden willst, _Setup > Security > SSH > Allow Logins_ und wähle aus, deine Schlüssel von GitHub zu holen.
3. Wenn du einen Computer hinzufügst oder ausmusterst, wähle _Setup > Security > SSH > Sync Keys from GitHub_ (oder führe `omarchy security ssh sync` aus) auf denen, auf denen du dich anmeldest. Es fügt die seitdem veröffentlichten Schlüssel hinzu und entfernt die, die du von GitHub gelöscht hast. Schlüssel, die du von Hand hinzugefügt hast, bleiben in Ruhe. Jedes Konto ist an seine GitHub-Konto-ID gebunden, sodass die Synchronisierung sich weigert, falls jemals jemand anderes deinen Benutzernamen übernimmt, statt dessen Schlüssel hereinzulassen. Nach dem Umbenennen deines eigenen Kontos synchronisiere den neuen Namen.

Um einen Computer auszumustern oder einen verlorenen abzusperren, wähle _Setup > Security > SSH > Revoke Key on GitHub_ (oder führe `omarchy security ssh revoke` aus). Es öffnet GitHubs Seite deiner Schlüssel und zeigt den Fingerabdruck dieses Computers, damit du den richtigen löschen kannst, dann synchronisiere wie in Schritt 3. Falls du den letzten Schlüssel auf deinem GitHub-Konto löschst, weigert sich die Synchronisierung, statt dich auszusperren, also entferne seine `github:`-Zeile von Hand aus `~/.ssh/authorized_keys`.

Falls jeder Schlüssel auf einem synchronisierten Konto bereits lokale SSH-Einschränkungen hat, zeichnet die Synchronisierung seine GitHub-Konto-ID in einem `# omarchy-ssh-sync`-Kommentar in `~/.ssh/authorized_keys` auf. Entferne diesen Kommentar, um die Synchronisierung zu stoppen, während du deine eingeschränkten Schlüssel behältst.

GitHub entfernt Schlüssel, die ein Jahr lang nicht mit ihm verwendet wurden. Ein Computer, der sich nur jemals auf deinen anderen Computern anmeldet, fällt auf diese Weise heraus, und die nächste Synchronisierung entfernt seinen Zugriff.

## SSH-Agent

Auf einem Computer mit einem TPM führt Omarchy von Haus aus einen SSH-Agenten aus: den TPM-Agenten, der den Schlüssel dieses Computers hält. Andere Schlüssel, die du mit `ssh-add` hinzufügst, landen dahinter bei OpenSSHs eigenem Agenten, sodass ein Agent beide bedient und du die Passphrase eines Schlüssels einmal pro Anmeldung eingibst.

Falls du vorher den älteren gcr-Agenten eingerichtet hast, hat Omarchy ihn in Ruhe gelassen. Wähle _Setup > Security > SSH > Switch to TPM_, um zu wechseln, dann melde dich ab und wieder an. Es erstellt den Schlüssel dieses Computers, und falls `~/.ssh/config` ssh an gcr sendet, richtet es diese Zeile auf den TPM-Agenten und behält die alte Datei als `~/.ssh/config.bak`. Führe nach jeder Anmeldung `ssh-add path/to/private-key` aus, um einen Schlüssel zu entsperren, den gcr früher aus deinem Schlüsselbund entsperrt hat.

Falls du 1Password für SSH verwendest, sendet seine `IdentityAgent`-Zeile in `~/.ssh/config` ssh am Schlüssel dieses Computers vorbei, und `omarchy security ssh key` sagt das auch. Entferne diese Zeile, um den TPM-Schlüssel zu verwenden, oder behalte beide: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` zeigt, wie der TPM-Agent auch 1Passwords Schlüssel erreichen kann.

## Die Firewall

Die Firewall ist standardmäßig eingeschaltet und blockiert den gesamten eingehenden Datenverkehr, mit ein paar Ausnahmen:

| Eingehend erlaubt | Warum |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) Dateifreigabe |
| Multicast DNS (Port 5353) | Lässt Drucker und andere Geräte in deinem Netzwerk einander finden. Es gibt dort auch den Namen deines Computers bekannt. |
| Ping, DHCP und UPnP-Erkennung | UFWs Standardfreigaben, einschließlich des Beziehens einer Adresse von deinem Router |
| DNS-Anfragen von Docker-Containern | Werden nur an der Docker-Bridge-Adresse (172.17.0.1), dem eigenen Resolver des Computers, aus den privaten Adressbereichen akzeptiert, die Docker seinen Containern gibt |

Zwei weitere Dinge sind abgeriegelt, von denen du vielleicht erwarten würdest, dass sie offen sind:

- **SSH ist ausgeschaltet**, bis du es über _Setup > Security > SSH > Allow Logins_ einschaltest, was deinen SSH-Schlüssel autorisiert, Passwort-Anmeldungen ausschaltet und erst dann Port 22 öffnet (ratelimitiert gegen Brute Force). _Stop Logins_ im selben Menü schaltet es wieder aus.
- **Docker kann nicht versehentlich Ports zur Welt öffnen.** Omarchy verwendet das [ufw-docker](https://github.com/chaifeng/ufw-docker)-Setup, um zu verhindern, dass deine Container exponiert werden.

## Woher deine Software kommt

Standardmäßig verlässt sich Omarchy nur auf Pakete aus Archs eigenen core/extra/multilib-Repositories (auf ARM-Maschinen denen von Arch Linux ARM) und seinem eigenen Omarchy Package Repository. Die eingebauten Browser- und Editor-Installer verwenden diese Repositories ebenfalls. Du kannst trotzdem Software aus dem AUR über _Install > AUR_ installieren.

Omarchys Distributionsinfrastruktur (die ISOs, die Omarchy-Pakete, der Arch-Mirror) wird auf Cloudflares CDN gehostet, hinter dessen DDoS-Schutz, was sie verfügbar hält. Alles ist signiert, siehe [Signaturschlüssel](#signing-keys).

## Eine Maschine weitergeben, die du bereits benutzt hast

Falls du deine Maschine an jemand anderen weitergibst, musst du sie nicht neu installieren. Führe _Remove > Factory Reset_ im Omarchy-Menü aus, tippe `reset` zur Bestätigung ein, gib dein Laufwerksverschlüsselungspasswort ein, falls gefragt, und starte neu.

Das löscht jedes Benutzerkonto und alles in `/home`, wirft alle Pakete und Systemänderungen weg, die du seit der Installation gemacht hast, und löscht die Identität der Maschine: Netzwerkverbindungen, Host-Schlüssel und alles. Was wieder hochfährt, ist der Einrichtungsassistent vom ersten Boot, bereit für seinen neuen Besitzer, seinen eigenen Namen und ein Passwort einzugeben, das auch das Laufwerk entsperrt, falls es verschlüsselt ist.

Drei Dinge, die du vorher wissen solltest:

- Es funktioniert, indem es den Baseline-[Snapshot](48-system-snapshots.md) wiederherstellt, den der Installer aufnimmt, sodass es nur auf Maschinen verfügbar ist, die von der Omarchy-ISO installiert wurden.
- Das Zurücksetzen auf Werkseinstellungen ist kein sicheres Löschen. Auf einem unverschlüsselten Laufwerk löscht es deine Dateien, und auf einem verschlüsselten ändert es das Passwort, ohne das, was dort war, neu zu verschlüsseln. Falls die Daten sensibel waren, verwende das Secure-Erase-Verfahren des Laufwerksherstellers, bevor du neu installierst und die Maschine weitergibst.
- Falls du Secure Boot eingeschaltet hast, [schalte es aus](#turn-off-secure-boot), bevor du zurücksetzt. Eine Maschine, die für Secure Boot zu systemd-boot gewechselt wurde, geht zu ihrem ursprünglichen Bootloader zurück, sodass ihr nächster Besitzer Secure Boot von Anfang an einrichtet.

## Signaturschlüssel

Jede Omarchy-ISO und jedes Paket ist signiert, sodass du prüfen kannst, dass das, was du heruntergeladen hast, das ist, was Omarchy veröffentlicht hat. Der öffentliche Schlüssel für alle ISO-Signaturen und Omarchy-Repo-Pakete ist `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bei openpgp.org verifizieren](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Das Paket `omarchy/omarchy-keyring` enthält ihn ebenfalls und ist der Weg, über den jede zukünftige Schlüsseländerung deine Maschine erreicht.

Du findest die Signatur für jede ISO-Version, indem du `.sig` zu ihrer URL hinzufügst, wie `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` oder `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Die ISOs der China-Edition beginnen stattdessen mit `omarchy-cn`, wie `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot lässt deinen Computer prüfen, dass der Bootloader (das kleine Programm, das Omarchy startet) und der Kernel signiert sind, bevor er sie startet, sodass beim Booten nichts Manipuliertes laden kann. Du brauchst es nicht für den alltäglichen Gebrauch, aber manche Spiele schon, wie [Fortnite](23-gaming.md#fortnite).

Es funktioniert auf den meisten Intel- und AMD-PCs und auf UEFI-ARM64-Maschinen mit TPM 2.0, ARM SMMU und dem signierten ARM64-Kernel (`linux-omarchy-efi-signed`, wie unterstützte Snapdragon-Laptops). Es ist nicht verfügbar auf Macs, dem Raspberry Pi, dem Steam Deck oder ARM-Maschinen ohne TPM 2.0 oder UEFI-Secure-Boot-Schlüsselverwaltung.

Der einfachste Weg, es einzurichten, ist _Setup > Security > Secure Boot_ im Omarchy-Menü (`Super + Space`), das dich durch die Einrichtung führt und sich nach jedem Neustart wieder öffnet. Falls dieser Menüpunkt nicht da ist, ist Secure Boot auf dieser Installation nicht verfügbar. Die Schritte unten sind dasselbe von Hand gemacht. Auf MSI-Boards prüfe auch das Firmware-Preset in Schritt 4 von [Secure Boot einschalten](#turn-on-secure-boot).

Mehrere Schritte passieren in deinen UEFI-Einstellungen, dem Firmware-Einrichtungsbildschirm, der früher BIOS genannt wurde. `systemctl reboot --firmware-setup` startet direkt dorthin neu.

### Bevor du anfängst

Wisse, worauf du verzichtest:

- Ruhezustand funktioniert nicht, solange Secure Boot eingeschaltet ist.
- Manche älteren Snapshots können nicht wiederhergestellt werden.

Prüfe dann jeden dieser Punkte:

- **Windows mit BitLocker?** [BitLocker aussetzen](#windows-and-bitlocker), bevor du irgendetwas in deinen UEFI-Einstellungen änderst.
- **Aktuell?** Führe `omarchy update` aus und starte neu, falls es dich dazu auffordert.
- **TPM 2.0 und IOMMU eingeschaltet?** Schalte in deinen UEFI-Einstellungen **TPM 2.0**, den Sicherheitschip in deinem Computer (oft Intel PTT oder AMD fTPM genannt), und **IOMMU** ein, das abriegelt, was Geräte im Speicher erreichen können (Intel VT-d oder AMD-Vi).
- **Kannst du die Secure-Boot-Schlüssel löschen?** Deine UEFI-Einstellungen müssen dich das machen lassen. Manche Laptops, wie viele Razer Blades, tun das nicht und können Secure Boot noch nicht verwenden.
- **Noch auf Limine mit einer MBR-Festplatte?** Bevor Omarchy für Secure Boot zu systemd-boot wechseln kann, muss die Festplatte, die deine EFI-Systempartition enthält, GPT verwenden. Der Wechsel stoppt, bevor er Änderungen macht, falls er MBR (`dos`) findet.
- **Welcher Bootloader?** Führe `omarchy boot backend` aus. Falls es `limine` sagt, musst du das Menü statt der Schritte unten verwenden, weil es deinen Computer zuerst zu systemd-boot wechselt, dem Bootloader, den Secure Boot braucht. Das braucht zwei Neustarts und kann nicht rückgängig gemacht werden. Der Wechsel löscht deine älteren Snapshots, und Windows kann aus dem Boot-Menü fallen, also stelle sicher, dass das eigene Boot-Menü deines Computers Windows starten kann, bevor du anfängst.

### Secure Boot einschalten

1. Prüfe, ob dein Computer bereit ist.

   ```bash
   sudo omarchy boot secure --check
   ```

   Falls es nichts ausgibt, bist du bereit. Falls es ein Problem meldet, behebe es (siehe [Fehlerbehebung](#troubleshooting)) und führe die Prüfung erneut aus.

2. Falls du Omarchy Secure Boot bereits eingerichtet und seine Schlüssel behalten hast oder deine Schlüssel mit `sbctl` verwaltest, springe zu Schritt 3. Falls du auf andere benutzerdefinierte Secure-Boot-Schlüssel angewiesen bist, stoppe hier und sprich mit demjenigen, der diese Schlüssel verwaltet. Sie zu ändern kann ein anderes Betriebssystem am Booten hindern. Andernfalls starte mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu und befolge die Schritte für deine Firmware unten, um in den Setup Mode zu gelangen. Speichere deine finalen Änderungen und boote Omarchy.

3. Zurück in Omarchy, registriere die Secure-Boot-Schlüssel:

   ```bash
   sudo omarchy boot secure enable
   ```

   Auf dem Snapdragon X2 HP OmniBook Ultra 14 starte mit `systemctl reboot --firmware-setup` direkt in die UEFI-Einstellungen neu und setze **Secure Boot** auf **Enabled**, bevor du Omarchy bootest. Beim ersten Boot unmittelbar nach **Clear All Secure Boot Keys** kann die HP-Firmware neu registrierte Schlüssel einmal löschen (selbst beim direkten Betreten des UEFI); falls das UEFI immer noch **Platform Key: Not Enrolled** zeigt, verlasse es ohne zu speichern, registriere dich noch einmal und aktiviere dann **Secure Boot** im UEFI. Auf anderen Modellen starte normal neu.

4. Die meisten Computer schalten Secure Boot danach von selbst ein. Falls deiner das nicht tut, schalte es in deinen UEFI-Einstellungen ein. Setze auf ASUS-Boards auch **OS Type** auf **Windows UEFI Mode**.

   Stelle auf MSI-Boards, falls deine UEFI-Einstellungen eine **Secure Boot Preset**-Option haben, sicher, dass sie auf **Maximum Security** gesetzt ist, selbst wenn Secure Boot sich automatisch eingeschaltet hat. Mache das, bevor du BitLocker wieder aufnimmst, falls du es ausgesetzt hast. Das **Hardware/OS Compatibility**-Preset kann Boot-Komponenten erlauben, die Signaturprüfungen nicht bestehen.

5. Prüfe, dass es funktioniert. Jede Zeile sollte `PASS` sagen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Falls du BitLocker ausgesetzt hast, boote in Windows und [schalte es wieder ein](#windows-and-bitlocker).

### Secure-Boot-Schlüssel löschen

Verwende die Schritte für deine Firmware, um in den Setup Mode zu gelangen. Wähle bei anderen Marken die Option, die **alle** Secure-Boot-Schlüssel löscht. Wähle **Restore Factory Keys** nur, wenn diese Schritte es verlangen. Vermeide **Reset All Keys** und **Reset BIOS Defaults**. Menünamen variieren zwischen Modellen, also prüfe das Handbuch deines Computers, falls du die Option nicht findest.

| Marke | Wo du es findest |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: Aktiviere **Custom Mode**, dann **Delete All Keys**. Lasse Custom Mode eingeschaltet. Setze auf Modellen mit einem InsydeH2O-_Security_-Menü (wie dem XPS 13 DX13260) **Secure Boot** auf **Enabled**, **Select Secure Mode** auf **Audit Mode**, aktiviere dann unter _Expert Key Management_ **Custom Mode** und setze **Delete all Keys** auf **YES**; akzeptiere jeden Bestätigungscode, der beim Neustart angezeigt wird. Siehe [Fehlerbehebung](#troubleshooting). Falls der Bildschirm danach beim Start auf einem Desktop mit einer Grafikkarte schwarz bleibt, stecke den Monitor stattdessen ins Motherboard. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Auf manchen Modellen löscht **Reset to Setup Mode** sie nicht alle. |
| **ASUS** | _Boot > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, schalte **Provision Factory Default Keys** aus, dann _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Reset to Setup Mode_. Antworte mit Nein, falls es **Reset without saving** anbietet. |
| **ASRock** | _Security > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (oder _Boot Options_ auf dem OmniBook): **Clear All Secure Boot Keys**, dann bestätige, wenn du neu startest. |
| **Framework** | _Security > Secure Boot > PK Options_: Lösche nur den **Platform Key (PK)**. Lasse **Enforce Secure Boot**, wie es ist, während du den PK löschst. Vermeide **Erase all Secure Boot Settings**, was den Secure-Boot-Status auf betroffener Firmware vor Linux verbergen kann. Falls du die Schlüssel bereits gelöscht hast, schalte **Enforce Secure Boot** aus, wähle **Restore Secure Boot to Factory Settings**, dann speichere und boote Omarchy einmal. Kehre zur Firmware zurück, um den PK zu löschen, und lasse **Enforce Secure Boot** ausgeschaltet, bis Omarchy seine Schlüssel registriert. Schalte nach dem Registrieren und Neustarten **Enforce Secure Boot** im UEFI wieder ein, falls Secure Boot ausgeschaltet bleibt. |

### Windows und BitLocker

BitLocker ist Windows' Festplattenverschlüsselung, und es kann seinen Wiederherstellungsschlüssel verlangen, wenn sich die Boot-Einrichtung ändert. Falls du also auch Windows mit BitLocker verwendest, setze es aus, während du Secure Boot einrichtest. (Aussetzen reicht hier. Omarchy neben Windows zu installieren ist anders: Dafür muss BitLocker [vollständig ausgeschaltet](04-dual-boot-install.md#bitlocker) werden.)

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
3. Zurück in Omarchy, führe aus:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Falls du BitLocker ausgesetzt hast, boote in Windows und [schalte es wieder ein](#windows-and-bitlocker).

### Fehlerbehebung

| Problem | Behebung |
|---|---|
| Die Prüfung erwähnt DKMS-Module | DKMS-Module sind Treiber, die dein Computer selbst gebaut hat, und Secure Boot kann diese nicht laden. Entferne das `-dkms`-Paket, das sie nennt, und seinen übrig gebliebenen Ordner in `/var/lib/dkms`, oder ersetze es durch Omarchys signierte Version, wie `linux-omarchy-nvidia-open` für `nvidia-open-dkms`. Führe für Xbox-Controller `omarchy install gaming xbox-controllers` aus. Signierte Treiber brauchen `linux-omarchy` als deinen einzigen Kernel, der nicht von Updates zurückgehalten wird. |
| TPM 2.0 fehlt | Schalte **TPM 2.0** (Intel PTT oder AMD fTPM) in deinen UEFI-Einstellungen ein. Falls es eine PCR-Bank-Einstellung gibt, wähle **SHA-256**. |
| IOMMU ist nicht verfügbar | Schalte **Intel VT-d** oder **AMD-Vi** in deinen UEFI-Einstellungen ein. |
| `iommu.passthrough=0 missing or overridden` | Führe `sudo omarchy boot rebuild` aus und starte neu. |
| Ein `immutable`-Schlüsselfehler während der Registrierung | Ein vorhandener Firmware-Schlüssel blockiert möglicherweise die Registrierung. Falls du mit neuen Schlüsseln einrichtest, befolge die [Anweisungen für deine Firmware](#clearing-secure-boot-keys), um in den Setup Mode zu gelangen. |
| Die Einrichtung fragt dich immer wieder, die Schlüssel zu löschen, oder das UEFI bietet nur **Audit Mode** an | Lösche auf betroffener Dell-Firmware alle Secure-Boot-Schlüssel und wähle **Audit Mode** im UEFI. Setze auf der XPS 13 DX13260 InsydeH2O-Firmware (Tab _Security_) **Secure Boot** auf **Enabled**, **Select Secure Mode** auf **Audit Mode**, setze dann unter _Expert Key Management_ **Custom Mode** auf **Enabled** und **Delete all Keys** auf **YES** und akzeptiere den Bestätigungscode, der beim Neustart angezeigt wird. Die Secure-Boot-Durchsetzung bleibt ausgeschaltet, solange die Firmware im Audit Mode ist. Boote Omarchy und öffne _Setup > Security > Secure Boot_. Wähle **Re-enroll Secure Boot keys**, falls angeboten, bestätige dann **Enable Secure Boot now?** und befolge die Neustart-Anweisungen des Assistenten. |
| `SecureBoot=0` nach dem Neustart | Schalte **Secure Boot** in deinen UEFI-Einstellungen ein. Setze auf ASUS-Boards auch **OS Type** auf **Windows UEFI Mode**. |
| Ein `extra signature`-Fehler | Ein anderes Tool, wie `sbctl sign`, hat Omarchys Boot-Dateien erneut signiert. Führe `sudo omarchy boot secure status` aus und verwende `sudo sbctl remove-file <path>` für jeden Pfad, der in der `sbctl tracking`-Zeile aufgeführt ist. Falls der Fehler den Kernel nennt, installiere ihn mit `sudo pacman -S linux-omarchy` neu. Falls er den Loader nennt, führe `sudo pacman -S systemd-boot-omarchy-signed` aus. Führe dann `sudo omarchy boot rebuild` aus. Verwende `sbctl sign` nicht auf Omarchys Dateien. |
| Das Zurücksetzen auf Werkseinstellungen oder die Snapshot-Wiederherstellung weigert sich zu laufen | [Schalte Secure Boot zuerst aus](#turn-off-secure-boot). |
