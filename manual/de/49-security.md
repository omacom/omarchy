# Sicherheit

Omarchy nimmt Sicherheit extrem ernst. Dies soll ein Betriebssystem sein, das du für _Real Work_ in der _Real World_ verwenden kannst, wo der Verlust eines Laptops nicht zu einem Sicherheitsnotfall führen kann. Sofort nach der Installation, ohne dass du etwas einrichten musst:

- **Die aktuelle Omarchy ISO verschlüsselt dein System und deine Dateien.** Sie verwendet LUKS, die Standard-Festplattenverschlüsselung von Linux. Dein Festplattenpasswort schützt deine Dateien, wenn dein Computer verloren geht oder gestohlen wird. Ältere Installationen wurden möglicherweise ohne Verschlüsselung eingerichtet.
- **Die Firewall ist aktiviert.** Der gesamte eingehende Verkehr wird blockiert, außer dem wenigen, das ein Heimnetzwerk braucht. Siehe [die Firewall](#the-firewall).
- **Sicherheitsfixes kommen schnell.** Arch, die Distribution, auf der Omarchy basiert, ist eine Rolling-Release-Distribution, so ist ein Fix für jede Schwachstelle verfügbar, sobald er paketiert ist. Führe `omarchy update` aus und du hast ihn.
- **Deine Software kommt von einer kurzen Liste von Quellen.** Siehe [woher deine Software kommt](#where-your-software-comes-from).

Der Rest dieses Kapitels beschreibt, was du ändern kannst: deine Passwörter, wann die Maschine nach ihnen fragt, wie du eine Maschine weitergibst und Secure Boot. Für Fingerabdruck- und FIDO2-Anmeldung siehe [Hardware-Authentifizierung](38-hardware-authentication.md).

## Passwörter ändern

Eine verschlüsselte Installation hat zwei Passwörter: eines entsperrt das Laufwerk beim Booten, das andere ist für die Anmeldung und `sudo`. Das Setup macht sie gleich, und _Update > Password_ im Omarchy-Menü (`Super + Space`) ändert beide zusammen, so bleiben sie gleich. Es fragt nach dem aktuellen Laufwerkspasswort, dann nach dem neuen, ändert das des Laufwerks und setzt dann dein Anmeldepasswort passend dazu.

- Auf einer Maschine ohne Laufwerksverschlüsselung ändert es nur dein Anmeldepasswort.
- Wenn eine Änderung unterbrochen wird, führe _Update > Password_ erneut aus. Es fragt nach dem Passwort, das das Laufwerk jetzt entsperrt, schließt die Änderung ab und setzt dein Anmeldepasswort darauf.
- Um das Passwort eines anderen verschlüsselten Laufwerks zu ändern, führe `omarchy drive password` in einem Terminal aus.

## Passwortloses sudo

Manchmal willst du, dass `sudo` aufhört zu fragen, am häufigsten, wenn ein KI-Agent eine lange Strecke Systemarbeit für dich erledigt. _Setup > Security > Passwordless Sudo_ fragt, wie lange du Zugriff erlauben willst: **15 minutes**, **1 Hour**, **1 Day** oder **Permanently**. Ein rotes Warnsymbol erscheint neben den anderen Anzeigen in der oberen Leiste, solange der Zugriff aktiv ist. Klicke es an oder führe den Befehl erneut aus, um den Zugriff auszuschalten. Du kannst auch deine eigene Anzahl Minuten (von 1 bis 1440) mit `omarchy security passwordless sudo 30` übergeben oder `omarchy security passwordless sudo permanent` verwenden.

Zeitlich begrenzter Zugriff läuft automatisch ab, auch unmittelbar nach dem Aufwachen aus einem Standby, der die Frist überschritten hat. Ein Neustart des Computers beendet ihn frühzeitig. Dauerhafter Zugriff überlebt Neustarts und bleibt aktiviert, bis du ihn deaktivierst.

Ein Omarchy-Update kann zeitlich begrenzten Zugriff frühzeitig beenden. Und wenn der Befehl einen Autorisierungs- oder Bereinigungsfehler meldet, behebe ihn, bevor du es erneut versuchst: Ein Fehler bedeutet nicht, dass der passwortlose Zugriff ausgeschaltet ist.

Sei dir hierüber im Klaren: Solange es aktiviert ist, kann alles, was als dein Benutzer läuft, alles als root tun, ohne gefragt zu werden. Das ist der ganze Sinn, und es ist auch das ganze Risiko.

## Passwortlose Anmeldung

Manche Maschinen müssen starten, ohne dass jemand da ist, der das Festplattenpasswort eingeben könnte: eine entfernte Maschine, ein Heimserver oder eine, die du einem Agenten übergeben hast. _Setup > Security > Passwordless Login_ legt einen Schlüssel, der die Festplatte entsperrt, in das Boot-Image, so bootet die Maschine direkt zu deinem Desktop, für den **Next boot**, die **Next 3 boots** oder **Always**. Das Aufwachen aus dem Schlaf fragt auch nicht mehr nach deinem Passwort. Führe es erneut aus, um es auszuschalten, was den Schlüssel von der Festplatte entfernt.

Solange es aktiviert ist, schützt die Verschlüsselung die Maschine nicht mehr gegen jemanden, der sie nimmt: Der Schlüssel reist mit ihr. Schalte es nur so lange ein, wie du es brauchst. (Für unbeaufsichtigte Installationen solcher Maschinen siehe [unbeaufsichtigte Installationen](06-unattended-installs.md).)

## SSH keys

Jeder Computer mit einem TPM, dem Sicherheitschip, der seit 2016 in den meisten Laptops eingebaut ist, kann seinen eigenen SSH-Schlüssel haben, gebunden an diesen Chip. Nichts Geheimes wird je zwischen deinen Computern kopiert, und einen Laptop zu verlieren bedeutet, einen Schlüssel zu entfernen. Führe `omarchy security ssh key` aus, um den öffentlichen Schlüssel dieses Computers zu sehen. Beim ersten Mal erstellt es einen.

Der Schlüssel funktioniert ohne Passphrase oder Abfrage, und seine Datei ist auf jeder anderen Maschine nutzlos, so kann er nicht abgekopiert und anderswo verwendet werden. Ein Programm, das als du auf diesem Computer läuft, kann ihn trotzdem verwenden, solange es läuft. TPM-Schlüssel sind ECDSA, nicht Ed25519, was GitHub und OpenSSH beide akzeptieren.

Ein Computer ohne TPM, wie ein Apple Silicon Mac, bekommt von Omarchy keinen Schlüssel. Bringe deinen eigenen mit, mit einer Passphrase.

Um den Schlüssel zwischen deinen Computern zu verwenden, melde dich mit `gh auth login` an, um Publish und Revoke im SSH-Menü anzuzeigen.

1. Wähle _Setup > Security > SSH > Publish SSH Key to GitHub_ auf jedem Computer oder führe `omarchy security ssh publish` aus. Es erstellt den Schlüssel, falls noch keiner vorhanden ist, kopiert ihn und öffnet GitHubs Seite zum Hinzufügen. Benenne ihn mit dem Namen des Computers, so kannst du sie auseinanderhalten. Das ist auch das, was dir `git push` über SSH ermöglicht.
2. Wähle auf einem Computer, auf dem du dich anmelden willst, _Setup > Security > SSH > Allow SSH Logins_ und wähle, deine Schlüssel von GitHub zu holen.
3. Wenn du einen Computer hinzufügst oder ausmusterst, wähle _Setup > Security > SSH > Sync SSH Keys from GitHub_ (oder führe `omarchy security ssh sync` aus) auf denen, auf denen du dich anmeldest. Es fügt die seitdem veröffentlichten Schlüssel hinzu und entfernt die, die du von GitHub gelöscht hast. Schlüssel, die du von Hand hinzugefügt hast, bleiben in Ruhe. Jedes Konto wird an seine GitHub-Konto-ID gebunden, so verweigert die Synchronisierung, statt ihre Schlüssel hereinzulassen, wenn jemand anderes jemals deinen Benutzernamen übernimmt. Nach dem Umbenennen deines eigenen Kontos synchronisiere den neuen Namen.

Um einen Computer auszumustern oder einen verlorenen abzusperren, wähle _Setup > Security > SSH > Revoke SSH Key on GitHub_ (oder führe `omarchy security ssh revoke` aus). Es öffnet GitHubs Seite deiner Schlüssel und zeigt den Fingerabdruck dieses Computers, so kannst du den richtigen löschen, dann synchronisiere wie in Schritt 3. Wenn du den letzten Schlüssel auf deinem GitHub-Konto löschst, verweigert die Synchronisierung, statt dich auszusperren, so entferne seine `github:`-Zeile von Hand aus `~/.ssh/authorized_keys`.

Wenn jeder Schlüssel auf einem synchronisierten Konto bereits lokale SSH-Einschränkungen hat, zeichnet die Synchronisierung seine GitHub-Konto-ID in einem `# omarchy-ssh-sync`-Kommentar in `~/.ssh/authorized_keys` auf. Entferne diesen Kommentar, um die Synchronisierung zu stoppen, während du deine eingeschränkten Schlüssel behältst.

GitHub entfernt Schlüssel, die ein Jahr lang nicht mit ihm verwendet wurden. Ein Computer, der sich nur je bei deinen anderen Computern anmeldet, fällt auf diese Weise heraus, und die nächste Synchronisierung entfernt seinen Zugriff.

## SSH agent

Auf einem Computer mit einem TPM führt Omarchy sofort einen SSH-Agenten aus: den TPM-Agenten, der den Schlüssel dieses Computers hält. Andere Schlüssel, die du mit `ssh-add` hinzufügst, gehen an OpenSSHs eigenen Agenten dahinter, so dient ein Agent beiden, und du gibst die Passphrase eines Schlüssels einmal pro Anmeldung ein.

Wenn du vorher den älteren gcr-Agenten eingerichtet hast, hat Omarchy ihn in Ruhe gelassen. Wähle _Setup > Security > SSH > Switch SSH to TPM_, um zu wechseln, dann melde dich ab und wieder an. Es erstellt den Schlüssel dieses Computers, und falls `~/.ssh/config` ssh an gcr sendet, zeigt diese Zeile auf den TPM-Agenten und behält die alte Datei als `~/.ssh/config.bak`. Führe `ssh-add path/to/private-key` nach jeder Anmeldung aus, um einen Schlüssel zu entsperren, den gcr früher aus deinem Schlüsselbund entsperrt hat.

Wenn du 1Password für SSH verwendest, sendet seine `IdentityAgent`-Zeile in `~/.ssh/config` ssh an dem Schlüssel dieses Computers vorbei, und `omarchy security ssh key` sagt das. Entferne diese Zeile, um den TPM-Schlüssel zu verwenden, oder behalte beide: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` zeigt, wie du den TPM-Agenten auch die Schlüssel von 1Password erreichen lässt.

## Die Firewall

Die Firewall ist standardmäßig aktiviert und blockiert den gesamten eingehenden Verkehr, mit wenigen Ausnahmen:

| Allowed in | Why |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) Dateifreigabe |
| Multicast DNS (port 5353) | Lässt Drucker und andere Geräte in deinem Netzwerk einander finden. Es kündigt dort auch den Namen deines Computers an. |
| Ping, DHCP, and UPnP discovery | UFWs Standardfreigaben, einschließlich, eine Adresse von deinem Router zu bekommen |
| DNS queries from Docker containers | Nur an der Docker-Bridge-Adresse (172.17.0.1) akzeptiert, dem eigenen Resolver des Computers, aus den privaten Adressbereichen, die Docker seinen Containern gibt |

Zwei weitere Dinge sind gesperrt, von denen du vielleicht erwartest, dass sie offen sind:

- **SSH ist aus**, bis du es über _Setup > Security > SSH > Allow SSH Logins_ einschaltest, was deinen SSH-Schlüssel autorisiert, Passwort-Anmeldungen ausschaltet und erst dann Port 22 öffnet (ratenbegrenzt gegen Brute Force). _Stop SSH Logins_ im selben Menü schaltet es wieder aus.
- **Docker kann nicht versehentlich Ports zur Welt öffnen.** Omarchy verwendet das [ufw-docker](https://github.com/chaifeng/ufw-docker)-Setup, um zu verhindern, dass deine Container exponiert werden.

## Woher deine Software kommt

Standardmäßig verlässt sich Omarchy nur auf Pakete aus Archs eigenen core/extra/multilib-Repositories (auf ARM-Maschinen denen von Arch Linux ARM) und seinem eigenen Omarchy Package Repository. Du kannst Software aus dem AUR installieren, aber die Basisinstallation tut es nicht. Nur wenige optionale Installationen, wie die Browser von Drittanbietern, ziehen aus dem AUR.

Omarchys Distributionsinfrastruktur (die ISOs, die Omarchy-Pakete, der Arch-Mirror) wird auf Cloudflares CDN gehostet, hinter seinem DDoS-Schutz, was sie verfügbar hält. Alles ist signiert, siehe [Signaturschlüssel](#signing-keys).

## Eine Maschine weitergeben, die du bereits verwendet hast

Wenn du deine Maschine an jemand anderen übergibst, musst du sie nicht neu installieren. Führe _Remove > Factory Reset_ im Omarchy-Menü aus, tippe `reset` zur Bestätigung, gib dein Laufwerksverschlüsselungspasswort ein, falls du gefragt wirst, und starte neu.

Das löscht jedes Benutzerkonto und alles in `/home`, wirft alle Pakete und Systemänderungen weg, die du seit der Installation gemacht hast, und löscht die Identität der Maschine: Netzwerkverbindungen, Host-Schlüssel und alles. Was wieder hochkommt, ist der Setup-Assistent vom ersten Start, bereit für seinen neuen Besitzer, seinen eigenen Namen und ein Passwort einzugeben, das auch das Laufwerk entsperrt, falls es verschlüsselt ist.

Drei Dinge, die du vorher wissen solltest:

- Es funktioniert, indem es den Basis-[Snapshot](48-system-snapshots.md) wiederherstellt, den das Installationsprogramm aufnimmt, so ist es nur auf Maschinen verfügbar, die von der Omarchy ISO installiert wurden.
- Ein Zurücksetzen auf Werkseinstellungen ist kein sicheres Löschen. Auf einem unverschlüsselten Laufwerk löscht es deine Dateien, und auf einem verschlüsselten ändert es das Passwort, ohne das, was dort war, neu zu verschlüsseln. Wenn die Daten sensibel waren, verwende das sichere Löschverfahren des Laufwerksherstellers, bevor du neu installierst und die Maschine übergibst.
- Wenn du Secure Boot eingeschaltet hast, [schalte es aus](#turn-off-secure-boot), bevor du zurücksetzt. Eine Maschine, die für Secure Boot zu systemd-boot verschoben wurde, geht zu ihrem ursprünglichen Bootloader zurück, so richtet ihr nächster Besitzer Secure Boot von Anfang an ein.

## Signing Keys

Jedes Omarchy ISO und Paket ist signiert, so kannst du prüfen, dass das, was du heruntergeladen hast, das ist, was Omarchy veröffentlicht hat. Der öffentliche Schlüssel für alle ISO-Signaturen und Pakete des Omarchy-Repos ist `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bei openpgp.org verifizieren](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Das Paket `omarchy/omarchy-keyring` enthält ihn ebenfalls, und so erreicht jede zukünftige Schlüsseländerung deine Maschine.

Du findest die Signatur für jede ISO-Veröffentlichung, indem du `.sig` zu ihrer URL hinzufügst, wie `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` oder `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Die ISOs der China-Edition beginnen stattdessen mit `omarchy-cn`, wie `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot lässt deinen Computer prüfen, dass der Bootloader (das kleine Programm, das Omarchy startet) und der Kernel signiert sind, bevor er sie startet, so kann nichts Manipuliertes beim Booten laden. Du brauchst es nicht für den täglichen Gebrauch, aber manche Spiele tun es, wie [Fortnite](23-gaming.md#fortnite).

Es funktioniert auf den meisten Intel- und AMD-PCs und auf UEFI-ARM64-Maschinen mit TPM 2.0, ARM SMMU und dem signierten ARM64-Kernel (`linux-omarchy-efi-signed`, wie unterstützte Snapdragon-Laptops). Es ist nicht verfügbar auf Macs, dem Raspberry Pi, dem Steam Deck, dem HP ZBook Ultra G3a 16 oder ARM-Maschinen ohne TPM 2.0 oder UEFI-Secure-Boot-Schlüsselverwaltung. Das ZBook braucht einen Schlaf-Workaround, der mit Secure Boot in Konflikt steht.

Der einfachste Weg, es einzurichten, ist _Setup > Security > Secure Boot_ im Omarchy-Menü (`Super + Space`), das dich durch alles unten führt und sich nach jedem Neustart wieder öffnet. Wenn dieser Menüpunkt nicht da ist, ist Secure Boot auf dieser Installation nicht verfügbar. Die Schritte unten sind dasselbe, von Hand gemacht.

Mehrere Schritte passieren in deinen UEFI-Einstellungen, dem Firmware-Setup-Bildschirm, der früher BIOS genannt wurde. `systemctl reboot --firmware-setup` startet direkt dorthin neu.

### Bevor du beginnst

Wisse, was du aufgibst:

- Der Ruhezustand funktioniert nicht, solange Secure Boot aktiviert ist.
- Manche älteren Snapshots können nicht wiederhergestellt werden.

Prüfe dann jeden dieser Punkte:

- **Windows with BitLocker?** [Setze BitLocker aus](#windows-and-bitlocker), bevor du etwas in deinen UEFI-Einstellungen änderst.
- **Up to date?** Führe `omarchy update` aus und starte neu, falls es dich darum bittet.
- **TPM 2.0 and IOMMU on?** Schalte in deinen UEFI-Einstellungen **TPM 2.0**, den Sicherheitschip in deinem Computer (oft Intel PTT oder AMD fTPM genannt), und **IOMMU** ein, was abgrenzt, was Geräte im Speicher erreichen können (Intel VT-d oder AMD-Vi).
- **Can you clear the Secure Boot keys?** Deine UEFI-Einstellungen müssen dich lassen. Manche Laptops, wie viele Razer Blades, tun es nicht und können Secure Boot noch nicht verwenden.
- **Still on Limine with an MBR disk?** Bevor Omarchy für Secure Boot zu systemd-boot wechseln kann, muss die Festplatte, die deine EFI-Systempartition hält, GPT verwenden. Der Wechsel stoppt, bevor er Änderungen macht, falls er MBR (`dos`) findet.
- **Which bootloader?** Führe `omarchy boot backend` aus. Wenn es `limine` sagt, musst du das Menü statt der Schritte unten verwenden, weil es deinen Computer zuerst zu systemd-boot verschiebt, dem Bootloader, den Secure Boot braucht. Das braucht zwei Neustarts und kann nicht rückgängig gemacht werden. Der Wechsel löscht deine älteren Snapshots, und Windows kann aus dem Boot-Menü fallen, so stelle sicher, dass das eigene Boot-Menü deines Computers Windows starten kann, bevor du beginnst.

### Secure Boot einschalten

1. Prüfe, ob dein Computer bereit ist.

   ```bash
   sudo omarchy boot secure --check
   ```

   Wenn es nichts ausgibt, bist du bereit. Wenn es ein Problem meldet, behebe es (siehe [Fehlerbehebung](#troubleshooting)) und führe die Prüfung erneut aus.

2. Wenn du Omarchy Secure Boot bereits eingerichtet und seine Schlüssel behalten hast oder du deine Schlüssel mit `sbctl` verwaltest, überspringe zu Schritt 3. Wenn du dich auf andere benutzerdefinierte Secure-Boot-Schlüssel verlässt, halte hier an und prüfe mit demjenigen, der diese Schlüssel verwaltet. Sie zu löschen kann ein anderes Betriebssystem am Booten hindern. Andernfalls starte mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu, lösche alle Secure-Boot-Schlüssel, wie in der Tabelle unten gezeigt, dann speichere und beende.

3. Zurück in Omarchy registriere die Secure-Boot-Schlüssel:

   ```bash
   sudo omarchy boot secure enable
   ```

   Auf dem Snapdragon X2 HP OmniBook Ultra 14 starte mit `systemctl reboot --firmware-setup` direkt in die UEFI-Einstellungen neu und setze **Secure Boot** auf **Enabled**, bevor du Omarchy bootest. Beim ersten Start unmittelbar nach **Clear All Secure Boot Keys** kann HP-Firmware neu registrierte Schlüssel einmal löschen (auch wenn du UEFI direkt betrittst); falls UEFI immer noch **Platform Key: Not Enrolled** zeigt, beende ohne zu speichern, registriere noch einmal erneut, dann aktiviere **Secure Boot** in UEFI. Auf anderen Modellen starte normal neu.

4. Die meisten Computer schalten Secure Boot danach von selbst ein. Wenn deiner es nicht tut, schalte es in deinen UEFI-Einstellungen ein. Setze auf ASUS-Boards auch **OS Type** auf **Windows UEFI Mode**.

5. Prüfe, dass es funktioniert. Jede Zeile sollte `PASS` sagen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Wenn du BitLocker ausgesetzt hast, boote in Windows und [schalte es wieder ein](#windows-and-bitlocker).

### Secure-Boot-Schlüssel löschen

Wähle die Option, die **alle** Schlüssel löscht. Wähle nicht **Restore Factory Keys**, **Reset All Keys** oder **Reset BIOS Defaults**. Menünamen variieren zwischen Modellen, so prüfe das Handbuch deines Computers, falls du sie nicht finden kannst.

| Brand | Where to find it |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: Aktiviere **Custom Mode**, dann **Delete All Keys**. Lasse Custom Mode an. Auf Modellen mit einem InsydeH2O-_Security_-Menü (wie dem XPS 13 DX13260) setze **Secure Boot** auf **Enabled**, **Select Secure Mode** auf **Audit Mode**, dann aktiviere unter _Expert Key Management_ **Custom Mode** und setze **Delete all Keys** auf **YES**; akzeptiere jeden Bestätigungscode, der beim Neustart gezeigt wird. Siehe [Fehlerbehebung](#troubleshooting). Wenn der Bildschirm danach beim Start auf einem Desktop mit einer Grafikkarte schwarz bleibt, stecke den Monitor stattdessen in das Mainboard. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Auf manchen Modellen löscht **Reset to Setup Mode** sie nicht alle. |
| **ASUS** | _Boot > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, schalte **Provision Factory Default Keys** aus, dann _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Reset to Setup Mode_. Antworte Nein, wenn es **Reset without saving** anbietet. |
| **ASRock** | _Security > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (oder _Boot Options_ auf OmniBook): **Clear All Secure Boot Keys**, dann bestätige, wenn du neu startest. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lasse **Enforce Secure Boot** an. |

### Windows und BitLocker

BitLocker ist Windows' Festplattenverschlüsselung, und es kann seinen Wiederherstellungsschlüssel verlangen, wenn sich das Boot-Setup ändert. So setze es aus, während du Secure Boot einrichtest, falls du auch Windows mit BitLocker verwendest. (Aussetzen reicht hier. Omarchy neben Windows zu installieren ist anders: Dafür muss BitLocker [vollständig ausgeschaltet](04-dual-boot-install.md#bitlocker) werden.)

Speichere zuerst deinen 48-stelligen Wiederherstellungsschlüssel irgendwo anders als auf diesem Computer. Dann, bevor du irgendwelche UEFI-Einstellungen änderst, öffne ein Terminal als Administrator in Windows und führe aus:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wenn du bereit bist, BitLocker wieder einzuschalten, starte Windows aus dem eigenen Boot-Menü deines Computers und führe dies in einem Administrator-Terminal aus.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ausschalten

1. Wenn du Windows mit BitLocker verwendest, [setze es zuerst aus](#windows-and-bitlocker).
2. Starte mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu und setze **Secure Boot** auf **Disabled**.
3. Zurück in Omarchy führe aus:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Wenn du BitLocker ausgesetzt hast, boote in Windows und [schalte es wieder ein](#windows-and-bitlocker).

### Fehlerbehebung

| Problem | Fix |
|---|---|
| Die Prüfung erwähnt DKMS-Module | DKMS-Module sind Treiber, die dein Computer selbst gebaut hat, und Secure Boot kann diese nicht laden. Entferne das `-dkms`-Paket, das es nennt, und seinen übrig gebliebenen Ordner in `/var/lib/dkms`, oder ersetze es durch Omarchys signierte Version, wie `linux-omarchy-nvidia-open` für `nvidia-open-dkms`. Für Xbox-Controller führe `omarchy install gaming xbox-controllers` aus. Signierte Treiber brauchen `linux-omarchy` als deinen einzigen Kernel und dass er nicht von Updates zurückgehalten wird. |
| TPM 2.0 fehlt | Schalte **TPM 2.0** (Intel PTT oder AMD fTPM) in deinen UEFI-Einstellungen ein. Wenn es eine PCR-Bank-Einstellung gibt, wähle **SHA-256**. |
| IOMMU ist nicht verfügbar | Schalte **Intel VT-d** oder **AMD-Vi** in deinen UEFI-Einstellungen ein. |
| `iommu.passthrough=0 missing or overridden` | Führe `sudo omarchy boot rebuild` aus und starte neu. |
| Ein `immutable`-Schlüsselfehler während der Registrierung | Deine Firmware hat vielleicht nur einen Schlüssel gelöscht. Wenn du mit neuen Schlüsseln einrichtest, verwende die Option, die **alle** Secure-Boot-Schlüssel löscht. |
| Das Setup fragt dich immer wieder, die Schlüssel zu löschen, oder die UEFI bietet nur **Audit Mode** an | Lösche auf betroffener Dell-Firmware alle Secure-Boot-Schlüssel und wähle **Audit Mode** in UEFI. Setze auf XPS 13 DX13260 InsydeH2O-Firmware (Registerkarte _Security_) **Secure Boot** auf **Enabled**, **Select Secure Mode** auf **Audit Mode**, dann setze unter _Expert Key Management_ **Custom Mode** auf **Enabled** und **Delete all Keys** auf **YES** und akzeptiere den Bestätigungscode, der beim Neustart gezeigt wird. Die Secure-Boot-Durchsetzung bleibt aus, solange die Firmware im Audit Mode ist. Boote Omarchy und öffne _Setup > Security > Secure Boot_. Wähle **Re-enroll Secure Boot keys**, falls es angeboten wird, dann bestätige **Enable Secure Boot now?** und folge den Neustart-Anweisungen des Assistenten. |
| `SecureBoot=0` nach dem Neustart | Schalte **Secure Boot** in deinen UEFI-Einstellungen ein. Setze auf ASUS-Boards auch **OS Type** auf **Windows UEFI Mode**. |
| Ein `extra signature`-Fehler | Ein anderes Werkzeug, wie `sbctl sign`, hat Omarchys Boot-Dateien erneut signiert. Führe `sudo omarchy boot secure status` aus und verwende `sudo sbctl remove-file <path>` für jeden Pfad, der auf der `sbctl tracking`-Zeile aufgeführt ist. Wenn der Fehler den Kernel nennt, installiere ihn mit `sudo pacman -S linux-omarchy` erneut. Wenn er den Loader nennt, führe `sudo pacman -S systemd-boot-omarchy-signed` aus. Dann führe `sudo omarchy boot rebuild` aus. Verwende `sbctl sign` nicht für Omarchys Dateien. |
| Das Zurücksetzen auf Werkseinstellungen oder die Snapshot-Wiederherstellung verweigert die Ausführung | [Schalte Secure Boot zuerst aus](#turn-off-secure-boot). |
