# Sicherheit

Omarchy nimmt Sicherheit extrem ernst. Das soll ein Betriebssystem sein, mit dem du in der _echten Welt_ _echte Arbeit_ erledigen kannst und bei dem ein verlorener Laptop nicht zu einem Sicherheitsnotfall führen kann. Direkt nach der Installation, ohne dass du irgendetwas einrichten musst:

- **Das aktuelle Omarchy-ISO verschlüsselt dein System und deine Dateien.** Es nutzt LUKS, die Standardverschlüsselung für Festplatten unter Linux. Dein Festplattenpasswort schützt deine Dateien, falls dein Computer verloren geht oder gestohlen wird. Ältere Installationen wurden möglicherweise ohne Verschlüsselung eingerichtet.
- **Die Firewall ist eingeschaltet.** Der gesamte eingehende Datenverkehr wird blockiert, mit Ausnahme des wenigen, das ein Heimnetzwerk braucht. Siehe [die Firewall](#the-firewall).
- **Sicherheitsfixes treffen schnell ein.** Arch, die Distribution, auf der Omarchy aufbaut, ist eine Rolling-Release-Distribution, sodass ein Fix für eine Schwachstelle verfügbar ist, sobald er paketiert wurde. Führe `omarchy update` aus, und du hast ihn.
- **Deine Software stammt aus einer kurzen Liste von Quellen.** Siehe [woher deine Software kommt](#where-your-software-comes-from).

Im Rest dieses Kapitels geht es um das, was du ändern kannst: deine Passwörter, wann der Rechner danach fragt, wie du einen Rechner weitergibst und Secure Boot. Für die Anmeldung per Fingerabdruck und FIDO2 siehe [Hardware-Authentifizierung](38-hardware-authentication.md).

## Deine Passwörter ändern

Eine verschlüsselte Installation hat zwei Passwörter: Eines entsperrt das Laufwerk beim Booten, das andere ist für die Anmeldung und `sudo`. Das Setup legt sie gleich an, und _Update > Password_ im Omarchy-Menü (`Super + Space`) ändert beide gemeinsam, sodass sie gleich bleiben. Es fragt nach dem aktuellen Festplattenpasswort, dann nach dem neuen, ändert das der Festplatte und setzt dann dein Anmeldepasswort passend dazu.

- Auf einem Rechner ohne Festplattenverschlüsselung ändert es nur dein Anmeldepasswort.
- Wenn eine Änderung unterbrochen wird, führe _Update > Password_ erneut aus. Es fragt nach dem Passwort, das das Laufwerk jetzt entsperrt, schließt die Änderung ab und setzt dein Anmeldepasswort darauf.
- Um das Passwort eines anderen verschlüsselten Laufwerks zu ändern, führe `omarchy drive password` in einem Terminal aus.

## Passwortloses sudo

Manchmal willst du, dass `sudo` aufhört zu fragen, am häufigsten dann, wenn ein KI-Agent für dich eine lange Strecke Systemarbeit erledigt. _Setup > Security > Passwordless Sudo_ schaltet das ein, und es bleibt eingeschaltet, auch über Neustarts hinweg, bis du es ausschaltest. Die ganze Zeit sitzt ein Warnsymbol, in den meisten Themes rot, neben den anderen Anzeigen in der oberen Leiste. Klicke es an oder führe den Befehl erneut aus, um passwortloses sudo auszuschalten. Aus einem Terminal ist es `omarchy security passwordless sudo`.

Wenn der Befehl einen Autorisierungs- oder Aufräumfehler meldet, behebe ihn, bevor du es erneut versuchst: Ein Fehler bedeutet nicht, dass passwortloses sudo ausgeschaltet ist.

Sei dir bei dieser Sache im Klaren: Solange es eingeschaltet ist, kann alles, was als dein Benutzer läuft, ohne Nachfrage alles als root tun. Das ist der ganze Sinn, und es ist auch das ganze Risiko.

## Festplattensperre

Auf einem Computer mit einem TPM 2.0-Sicherheitschip bindet _Setup > Security > Disk Lock_ deine verschlüsselte Festplatte an diesen Computer. Du tippst beim Start weiterhin dasselbe Festplattenpasswort ein, aber es funktioniert nur zusammen mit dem Chip, sodass jemand, der die Festplatte ausbaut oder kopiert, sie nicht allein mit dem Passwort öffnen kann. Eine neue Installation schaltet das normalerweise von selbst ein, wenn der Computer es unterstützt, lässt es aber auf einer verschlüsselten Festplatte ausgeschaltet, die du selbst vorbereitet hast.

Wenn du es einschaltest, erhältst du einen Wiederherstellungsschlüssel, es sei denn, die Festplatte hat bereits einen. Speichere ihn in deinem Passwortmanager: Er öffnet die Festplatte, falls der Chip jemals zurückgesetzt oder ersetzt wird. Wähle Disk Lock erneut, um es auszuschalten, was du tun solltest, bevor du die Festplatte in einen anderen Computer einbaust oder das Mainboard austauschst. In einem Terminal erledigt `omarchy security tpm` dasselbe.

## Passwortlose Anmeldung

Manche Rechner müssen starten, ohne dass jemand da ist, um das Festplattenpasswort einzutippen: ein entfernter Rechner, ein Heimserver oder einer, den du einem Agenten übergeben hast. _Setup > Security > Passwordless Login_ legt einen Schlüssel, der die Festplatte entsperrt, in das Boot-Image, sodass der Rechner direkt zu deinem Desktop bootet. Auch das Aufwachen aus dem Ruhezustand oder von einem inaktiven Bildschirm hört auf, nach deinem Passwort zu fragen, sodass du nur noch gefragt wirst, wenn du den Bildschirm selbst gesperrt hast. Es bleibt eingeschaltet, mit einem Warnsymbol in der oberen Leiste, bis du auf dieses Symbol klickst oder es erneut ausführst, um es auszuschalten, was den Schlüssel von der Festplatte entfernt.

Solange es eingeschaltet ist, schützt die Verschlüsselung den Rechner nicht mehr gegen jemanden, der ihn mitnimmt: Der Schlüssel reist mit ihm. Schalte es nur so lange ein, wie du es brauchst. (Für Installationen ohne Eingriffe bei solchen Rechnern siehe [unbeaufsichtigte Installationen](06-unattended-installs.md).)

## SSH-Schlüssel

Jeder Computer mit einem TPM, dem Sicherheitschip, der seit 2016 in den meisten Laptops verbaut ist, kann einen eigenen SSH-Schlüssel haben, der an diesen Chip gebunden ist. Nie wird etwas Geheimes zwischen deinen Computern kopiert, und einen Laptop zu verlieren bedeutet, einen Schlüssel zu entfernen. Führe `omarchy security ssh key` aus, um den öffentlichen Schlüssel dieses Computers zu sehen. Beim ersten Mal erstellt es einen.

Der Schlüssel funktioniert ohne Passphrase oder Nachfrage, und seine Datei ist auf jedem anderen Rechner nutzlos, sodass er nicht abgezogen und anderswo verwendet werden kann. Ein Programm, das auf diesem Computer als du läuft, kann ihn trotzdem verwenden, solange es läuft. TPM-Schlüssel sind ECDSA, nicht Ed25519, was sowohl GitHub als auch OpenSSH akzeptieren.

Ein Computer ohne TPM, wie ein Apple Silicon Mac, bekommt von Omarchy keinen Schlüssel. Bringe deinen eigenen mit, mit einer Passphrase.

Um den Schlüssel zwischen deinen Computern zu verwenden, melde dich mit `gh auth login` an, damit Publish und Revoke im SSH-Menü angezeigt werden.

1. Wähle auf jedem Computer _Setup > Security > SSH > Publish Key to GitHub_ oder führe `omarchy security ssh publish` aus. Es erstellt den Schlüssel, falls es noch keinen gibt, kopiert ihn und öffnet die GitHub-Seite zum Hinzufügen. Betitle ihn mit dem Namen des Computers, damit du sie auseinanderhalten kannst. Das ist auch das, was dir `git push` über SSH ermöglicht.
2. Wähle auf einem Computer, auf dem du dich anmelden willst, _Setup > Security > SSH > Allow Logins_ und wähle, deine Schlüssel von GitHub zu holen.
3. Wenn du einen Computer hinzufügst oder außer Betrieb nimmst, wähle _Setup > Security > SSH > Sync Keys from GitHub_ (oder führe `omarchy security ssh sync` aus) auf denen, auf denen du dich anmeldest. Es fügt die seitdem veröffentlichten Schlüssel hinzu und entfernt die, die du von GitHub gelöscht hast. Schlüssel, die du von Hand hinzugefügt hast, bleiben in Ruhe. Jedes Konto ist an seine GitHub-Konto-ID gebunden, sodass die Synchronisierung verweigert, statt ihre Schlüssel hereinzulassen, falls jemals jemand anderes deinen Benutzernamen übernimmt. Nach dem Umbenennen deines eigenen Kontos synchronisiere den neuen Namen.

Um einen Computer außer Betrieb zu nehmen oder einen verlorenen abzusperren, wähle _Setup > Security > SSH > Revoke Key on GitHub_ (oder führe `omarchy security ssh revoke` aus). Es öffnet die GitHub-Seite deiner Schlüssel und zeigt den Fingerabdruck dieses Computers, damit du den richtigen löschen kannst, und synchronisiere dann wie in Schritt 3. Wenn du den letzten Schlüssel auf deinem GitHub-Konto löschst, verweigert die Synchronisierung, statt dich auszusperren, also entferne seine `github:`-Zeile von Hand aus `~/.ssh/authorized_keys`.

Wenn jeder Schlüssel auf einem synchronisierten Konto bereits lokale SSH-Einschränkungen hat, zeichnet die Synchronisierung seine GitHub-Konto-ID in einem `# omarchy-ssh-sync`-Kommentar in `~/.ssh/authorized_keys` auf. Entferne diesen Kommentar, um die Synchronisierung zu stoppen und dabei deine eingeschränkten Schlüssel zu behalten.

GitHub entfernt Schlüssel, die ein Jahr lang nicht mit ihm verwendet wurden. Ein Computer, der sich nur jemals auf deinen anderen Computern anmeldet, fällt auf diese Weise heraus, und die nächste Synchronisierung entfernt seinen Zugriff.

## SSH-Agent

Auf einem Computer mit einem TPM betreibt Omarchy direkt nach der Installation einen SSH-Agenten: den TPM-Agenten, der den Schlüssel dieses Computers hält. Andere Schlüssel, die du mit `ssh-add` hinzufügst, gehen weiter an OpenSSHs eigenen Agenten dahinter, sodass ein Agent beide bedient und du die Passphrase eines Schlüssels einmal pro Anmeldung eintippst.

Wenn du vorher den älteren gcr-Agenten eingerichtet hast, hat Omarchy ihn in Ruhe gelassen. Wähle _Setup > Security > SSH > Switch to TPM_, um zu wechseln, und melde dich dann ab und wieder an. Es erstellt den Schlüssel dieses Computers, und falls `~/.ssh/config` ssh an gcr sendet, zeigt diese Zeile auf den TPM-Agenten und behält die alte Datei als `~/.ssh/config.bak`. Führe nach jeder Anmeldung `ssh-add path/to/private-key` aus, um einen Schlüssel zu entsperren, den gcr früher aus deinem Schlüsselbund entsperrt hat.

Wenn du 1Password für SSH verwendest, sendet seine `IdentityAgent`-Zeile in `~/.ssh/config` ssh am Schlüssel dieses Computers vorbei, und `omarchy security ssh key` sagt das auch. Entferne diese Zeile, um den TPM-Schlüssel zu verwenden, oder behalte beide: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` zeigt, wie du den TPM-Agenten auch die Schlüssel von 1Password erreichen lässt.

## Die Firewall

Die Firewall ist standardmäßig eingeschaltet und blockiert den gesamten eingehenden Datenverkehr, mit ein paar Ausnahmen:

| Eingehend erlaubt | Warum |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) Dateifreigabe |
| Multicast DNS (Port 5353) | Lässt Drucker und andere Geräte in deinem Netzwerk einander finden. Es meldet dort auch den Namen deines Computers. |
| Ping, DHCP und UPnP-Erkennung | Die Standardfreigaben von UFW, einschließlich des Bezugs einer Adresse von deinem Router |
| DNS-Anfragen von Docker-Containern | Nur an der Docker-Bridge-Adresse (172.17.0.1) akzeptiert, dem eigenen Resolver des Computers, aus den privaten Adressbereichen, die Docker seinen Containern gibt |

Zwei weitere Dinge sind gesperrt, von denen du vielleicht erwartest, dass sie offen sind:

- **SSH ist ausgeschaltet**, bis du es über _Setup > Security > SSH > Allow Logins_ einschaltest, was deinen SSH-Schlüssel autorisiert, Passwort-Anmeldungen ausschaltet und erst dann Port 22 öffnet (gegen Brute Force ratelimitiert). _Stop Logins_ im selben Menü schaltet es wieder aus.
- **Docker kann nicht versehentlich Ports zur Welt öffnen.** Omarchy nutzt das [ufw-docker](https://github.com/chaifeng/ufw-docker)-Setup, um zu verhindern, dass deine Container exponiert werden.

## Woher deine Software kommt

Standardmäßig verlässt sich Omarchy nur auf Pakete aus Archs eigenen core/extra/multilib-Repositories (auf ARM-Rechnern denen von Arch Linux ARM) und seinem eigenen Omarchy Package Repository. Die eingebauten Browser- und Editor-Installer nutzen ebenfalls diese Repositories. Du kannst trotzdem Software aus dem AUR mit _Install > AUR_ installieren.

Omarchys Distributionsinfrastruktur (die ISOs, die Omarchy-Pakete, der Arch-Mirror) wird auf Cloudflares CDN gehostet, hinter dessen DDoS-Schutz, was sie verfügbar hält. Alles ist signiert, siehe [Signaturschlüssel](#signing-keys).

## Einen bereits genutzten Rechner weitergeben

Wenn du deinen Rechner an jemand anderen weitergibst, musst du ihn nicht neu installieren. Führe _Remove > Factory Reset_ im Omarchy-Menü aus, tippe `reset` zur Bestätigung, gib dein Festplattenverschlüsselungspasswort ein, falls danach gefragt wird, und starte neu.

Das löscht jedes Benutzerkonto und alles in `/home`, wirft alle Pakete und Systemänderungen weg, die du seit der Installation vorgenommen hast, und löscht die Identität des Rechners: Netzwerkverbindungen, Host-Schlüssel und alles. Was wieder hochfährt, ist der Setup-Assistent vom ersten Booten, bereit für seinen neuen Besitzer, seinen eigenen Namen und ein Passwort einzugeben, das auch das Laufwerk entsperrt, falls es verschlüsselt ist.

Drei Dinge, die du vorher wissen solltest:

- Es funktioniert, indem es den Basis-[Snapshot](48-system-snapshots.md) wiederherstellt, den der Installer anlegt, sodass es nur auf Rechnern verfügbar ist, die vom Omarchy-ISO installiert wurden.
- Ein Factory Reset ist kein sicheres Löschen. Auf einem unverschlüsselten Laufwerk löscht es deine Dateien, und auf einem verschlüsselten ändert es das Passwort, ohne das, was dort war, neu zu verschlüsseln. Wenn die Daten sensibel waren, verwende die Secure-Erase-Prozedur des Laufwerksherstellers, bevor du neu installierst und den Rechner weitergibst.
- Wenn du Secure Boot eingeschaltet hast, [schalte es aus](#turn-off-secure-boot), bevor du zurücksetzt. Ein Rechner, der für Secure Boot zu systemd-boot gewechselt ist, geht zu seinem ursprünglichen Bootloader zurück, sodass sein nächster Besitzer Secure Boot von Anfang an einrichtet.

## Signaturschlüssel

Jedes Omarchy-ISO und -Paket ist signiert, sodass du prüfen kannst, dass das, was du heruntergeladen hast, das ist, was Omarchy veröffentlicht hat. Der öffentliche Schlüssel für alle ISO-Signaturen und Pakete des Omarchy-Repos ist `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bei openpgp.org überprüfen](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Das Paket `omarchy/omarchy-keyring` enthält ihn ebenfalls, und über es erreicht jede künftige Schlüsseländerung deinen Rechner.

Du findest die Signatur für jede ISO-Version, indem du `.sig` an ihre URL anhängst, wie `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` oder `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Die ISOs der China-Edition beginnen stattdessen mit `omarchy-cn`, wie `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot lässt deinen Computer prüfen, dass der Bootloader (das kleine Programm, das Omarchy startet) und der Kernel signiert sind, bevor er sie startet, sodass beim Booten nichts Manipuliertes laden kann. Du brauchst es nicht für den alltäglichen Gebrauch, aber manche Spiele tun es, wie [Fortnite](23-gaming.md#fortnite).

Es funktioniert auf den meisten Intel- und AMD-PCs und auf UEFI-ARM64-Rechnern mit TPM 2.0, ARM SMMU und dem signierten ARM64-Kernel (`linux-omarchy-efi-signed`, wie unterstützte Snapdragon-Laptops). Es ist nicht auf Macs, dem Raspberry Pi, dem Steam Deck oder ARM-Rechnern ohne TPM 2.0 oder UEFI-Secure-Boot-Schlüsselverwaltung verfügbar.

Der einfachste Weg, es einzurichten, ist _Setup > Security > Secure Boot_ im Omarchy-Menü (`Super + Space`), das dich durch das Setup führt und sich nach jedem Neustart wieder öffnet. Wenn dieser Menüpunkt nicht da ist, ist Secure Boot auf dieser Installation nicht verfügbar. Die Schritte unten sind dasselbe von Hand gemacht. Prüfe auf MSI-Boards auch das Firmware-Preset in Schritt 4 von [Secure Boot einschalten](#turn-on-secure-boot).

Mehrere Schritte passieren in deinen UEFI-Einstellungen, dem Firmware-Setup-Bildschirm, der früher BIOS genannt wurde. `systemctl reboot --firmware-setup` startet direkt dorthin neu.

### Bevor du beginnst

Wisse, was du aufgibst:

- Der Ruhezustand funktioniert nicht, solange Secure Boot eingeschaltet ist.
- Manche älteren Snapshots können nicht wiederhergestellt werden.

Prüfe dann jeden dieser Punkte:

- **Windows mit BitLocker?** [Setze BitLocker aus](#windows-and-bitlocker), bevor du irgendetwas in deinen UEFI-Einstellungen änderst.
- **Auf dem neuesten Stand?** Führe `omarchy update` aus und starte neu, falls es dich dazu auffordert.
- **TPM 2.0 und IOMMU eingeschaltet?** Schalte in deinen UEFI-Einstellungen **TPM 2.0** ein, den Sicherheitschip in deinem Computer (oft Intel PTT oder AMD fTPM genannt), und **IOMMU**, das einzäunt, was Geräte im Speicher erreichen können (Intel VT-d oder AMD-Vi).
- **Kannst du die Secure-Boot-Schlüssel löschen?** Deine UEFI-Einstellungen müssen dich das lassen. Manche Laptops, wie viele Razer Blades, tun es nicht und können Secure Boot noch nicht verwenden.
- **Noch auf Limine mit einer MBR-Festplatte?** Bevor Omarchy für Secure Boot zu systemd-boot wechseln kann, muss die Festplatte, die deine EFI-Systempartition hält, GPT verwenden. Der Wechsel stoppt, bevor er Änderungen vornimmt, falls er MBR (`dos`) findet.
- **Welcher Bootloader?** Führe `omarchy boot backend` aus. Wenn es `limine` sagt, musst du das Menü statt der Schritte unten verwenden, weil es deinen Computer zuerst zu systemd-boot bewegt, dem Bootloader, den Secure Boot braucht. Das braucht zwei Neustarts und kann nicht rückgängig gemacht werden. Der Wechsel löscht deine älteren Snapshots, und Windows kann aus dem Boot-Menü fallen, also stelle sicher, dass das eigene Boot-Menü deines Computers Windows starten kann, bevor du beginnst.

### Secure Boot einschalten

1. Prüfe, ob dein Computer bereit ist.

   ```bash
   sudo omarchy boot secure --check
   ```

   Wenn es nichts ausgibt, bist du bereit. Wenn es ein Problem meldet, behebe es (siehe [Fehlerbehebung](#troubleshooting)) und führe die Prüfung erneut aus.

2. Wenn du Omarchy Secure Boot bereits eingerichtet und seine Schlüssel behalten hast oder deine Schlüssel mit `sbctl` verwaltest, überspringe zu Schritt 3. Wenn du auf andere benutzerdefinierte Secure-Boot-Schlüssel angewiesen bist, stoppe hier und kläre es mit demjenigen, der diese Schlüssel verwaltet. Sie zu ändern kann ein anderes Betriebssystem am Booten hindern. Starte andernfalls mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu und folge den Schritten für deine Firmware unten, um in den Setup Mode zu gelangen. Speichere deine finalen Änderungen und boote Omarchy.

3. Zurück in Omarchy schreibe die Secure-Boot-Schlüssel ein:

   ```bash
   sudo omarchy boot secure enable
   ```

   Starte auf dem Snapdragon X2 HP OmniBook Ultra 14 direkt mit `systemctl reboot --firmware-setup` in die UEFI-Einstellungen neu und stelle **Secure Boot** auf **Enabled**, bevor du Omarchy bootest. Beim ersten Booten unmittelbar nach **Clear All Secure Boot Keys** kann die HP-Firmware neu eingeschriebene Schlüssel einmal löschen (selbst wenn du UEFI direkt betrittst); falls UEFI weiterhin **Platform Key: Not Enrolled** zeigt, verlasse es ohne zu speichern, schreibe sie noch einmal ein und aktiviere dann **Secure Boot** in UEFI. Starte auf anderen Modellen normal neu.

4. Die meisten Computer schalten Secure Boot danach von selbst ein. Wenn deiner es nicht tut, schalte es in deinen UEFI-Einstellungen ein. Stelle auf ASUS-Boards auch **OS Type** auf **Windows UEFI Mode**.

   Wenn deine UEFI-Einstellungen auf MSI-Boards eine Option **Secure Boot Preset** haben, stelle sicher, dass sie auf **Maximum Security** steht, selbst wenn Secure Boot sich automatisch eingeschaltet hat. Tue das, bevor du BitLocker wieder aufnimmst, falls du es ausgesetzt hast. Das Preset **Hardware/OS Compatibility** kann Boot-Komponenten erlauben, die Signaturprüfungen nicht bestehen.

5. Prüfe, dass es funktioniert. Jede Zeile sollte `PASS` sagen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Wenn du BitLocker ausgesetzt hast, boote in Windows und [schalte es wieder ein](#windows-and-bitlocker).

### Secure-Boot-Schlüssel löschen

Verwende die Schritte für deine Firmware, um in den Setup Mode zu gelangen. Wähle bei anderen Marken die Option, die **alle** Secure-Boot-Schlüssel löscht. Wähle **Restore Factory Keys** nur, wenn diese Schritte es verlangen. Vermeide **Reset All Keys** und **Reset BIOS Defaults**. Menünamen variieren zwischen Modellen, also sieh im Handbuch deines Computers nach, falls du die Option nicht findest.

| Marke | Wo du es findest |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: Aktiviere **Custom Mode**, dann **Delete All Keys**. Lasse Custom Mode eingeschaltet. Stelle bei Modellen mit einem InsydeH2O-_Security_-Menü (wie dem XPS 13 DX13260) **Secure Boot** auf **Enabled**, **Select Secure Mode** auf **Audit Mode**, aktiviere dann unter _Expert Key Management_ **Custom Mode** und stelle **Delete all Keys** auf **YES**; akzeptiere jeden Bestätigungscode, der beim Neustart gezeigt wird. Siehe [Fehlerbehebung](#troubleshooting). Wenn der Bildschirm danach beim Start auf einem Desktop mit einer Grafikkarte schwarz bleibt, stecke den Monitor stattdessen ins Mainboard. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bei manchen Modellen löscht **Reset to Setup Mode** sie nicht alle. |
| **ASUS** | _Boot > Secure Boot_: Stelle **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: Stelle **Secure Boot Mode** auf **Custom**, schalte **Provision Factory Default Keys** aus, dann _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: Stelle **Secure Boot Mode** auf **Custom**, dann _Key Management > Reset to Setup Mode_. Antworte mit Nein, falls es **Reset without saving** anbietet. |
| **ASRock** | _Security > Secure Boot_: Stelle **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (oder _Boot Options_ auf dem OmniBook): **Clear All Secure Boot Keys**, dann bestätige, wenn du neu startest. |
| **Framework** | _Security > Secure Boot > PK Options_: Lösche nur den **Platform Key (PK)**. Lasse **Enforce Secure Boot** unverändert, während du den PK löschst. Vermeide **Erase all Secure Boot Settings**, was den Secure-Boot-Zustand auf betroffener Firmware vor Linux verbergen kann. Wenn du die Schlüssel bereits gelöscht hast, schalte **Enforce Secure Boot** aus, wähle **Restore Secure Boot to Factory Settings**, speichere dann und boote Omarchy einmal. Kehre zur Firmware zurück, um den PK zu löschen, und lasse **Enforce Secure Boot** aus, bis Omarchy seine Schlüssel einschreibt. Schalte **Enforce Secure Boot** in UEFI nach dem Einschreiben und Neustarten wieder ein, falls Secure Boot aus bleibt. |

### Windows und BitLocker

BitLocker ist Windows' Festplattenverschlüsselung, und es kann seinen Wiederherstellungsschlüssel verlangen, wenn sich das Boot-Setup ändert. Wenn du also auch Windows mit BitLocker verwendest, setze es aus, während du Secure Boot einrichtest. (Aussetzen reicht hier. Omarchy neben Windows zu installieren ist anders: Dafür muss BitLocker [vollständig ausgeschaltet](04-dual-boot-install.md#bitlocker) werden.)

Speichere zuerst deinen 48-stelligen Wiederherstellungsschlüssel irgendwo anders als auf diesem Computer. Öffne dann, bevor du irgendwelche UEFI-Einstellungen änderst, in Windows ein Terminal als Administrator und führe aus:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wenn du bereit bist, BitLocker wieder einzuschalten, starte Windows aus dem eigenen Boot-Menü deines Computers und führe das in einem Administrator-Terminal aus.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ausschalten

1. Wenn du Windows mit BitLocker verwendest, [setze es zuerst aus](#windows-and-bitlocker).
2. Starte mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu und stelle **Secure Boot** auf **Disabled**.
3. Zurück in Omarchy führe aus:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Wenn du BitLocker ausgesetzt hast, boote in Windows und [schalte es wieder ein](#windows-and-bitlocker).

### Fehlerbehebung

| Problem | Lösung |
|---|---|
| Die Prüfung erwähnt DKMS-Module | DKMS-Module sind Treiber, die dein Computer selbst gebaut hat, und Secure Boot kann diese nicht laden. Entferne das `-dkms`-Paket, das es nennt, und seinen übrig gebliebenen Ordner in `/var/lib/dkms`, oder ersetze es durch Omarchys signierte Version, wie `linux-omarchy-nvidia-open` für `nvidia-open-dkms`. Führe für Xbox-Controller `omarchy install gaming xbox-controllers` aus. Signierte Treiber brauchen `linux-omarchy` als deinen einzigen Kernel, der nicht von Updates zurückgehalten wird. |
| TPM 2.0 fehlt | Schalte **TPM 2.0** (Intel PTT oder AMD fTPM) in deinen UEFI-Einstellungen ein. Wenn es eine PCR-Bank-Einstellung gibt, wähle **SHA-256**. |
| IOMMU ist nicht verfügbar | Schalte **Intel VT-d** oder **AMD-Vi** in deinen UEFI-Einstellungen ein. |
| `iommu.passthrough=0 missing or overridden` | Führe `sudo omarchy boot rebuild` aus und starte neu. |
| Ein `immutable`-Schlüsselfehler beim Einschreiben | Ein vorhandener Firmware-Schlüssel kann das Einschreiben blockieren. Wenn du mit neuen Schlüsseln einrichtest, folge den [Anweisungen für deine Firmware](#clearing-secure-boot-keys), um in den Setup Mode zu gelangen. |
| Das Setup bittet dich immer wieder, die Schlüssel zu löschen, oder UEFI bietet nur **Audit Mode** an | Lösche auf betroffener Dell-Firmware alle Secure-Boot-Schlüssel und wähle in UEFI **Audit Mode**. Stelle auf der XPS 13 DX13260 InsydeH2O-Firmware (Registerkarte _Security_) **Secure Boot** auf **Enabled**, **Select Secure Mode** auf **Audit Mode**, stelle dann unter _Expert Key Management_ **Custom Mode** auf **Enabled** und **Delete all Keys** auf **YES** und akzeptiere den Bestätigungscode, der beim Neustart gezeigt wird. Die Secure-Boot-Durchsetzung bleibt aus, solange die Firmware im Audit Mode ist. Boote Omarchy und öffne _Setup > Security > Secure Boot_. Wähle **Re-enroll Secure Boot keys**, falls angeboten, bestätige dann **Enable Secure Boot now?** und folge den Neustart-Anweisungen des Assistenten. |
| `SecureBoot=0` nach dem Neustarten | Schalte **Secure Boot** in deinen UEFI-Einstellungen ein. Stelle auf ASUS-Boards auch **OS Type** auf **Windows UEFI Mode**. |
| Ein `extra signature`-Fehler | Ein anderes Werkzeug, wie `sbctl sign`, hat Omarchys Boot-Dateien erneut signiert. Führe `sudo omarchy boot secure status` aus und verwende `sudo sbctl remove-file <path>` für jeden Pfad, der in der Zeile `sbctl tracking` aufgeführt ist. Wenn der Fehler den Kernel nennt, installiere ihn mit `sudo pacman -S linux-omarchy` neu. Wenn er den Loader nennt, führe `sudo pacman -S systemd-boot-omarchy-signed` aus. Führe dann `sudo omarchy boot rebuild` aus. Verwende `sbctl sign` nicht auf Omarchys Dateien. |
| Factory Reset oder Snapshot-Wiederherstellung verweigert die Ausführung | [Schalte Secure Boot zuerst aus](#turn-off-secure-boot). |
