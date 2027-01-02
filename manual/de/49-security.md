# Sicherheit

Omarchy nimmt Sicherheit extrem ernst. Dies soll ein Betriebssystem sein, mit dem du in der _Realen Welt_ _Echte Arbeit_ erledigen kannst, wo ein verlorener Laptop nicht zu einem Sicherheitsnotfall führen darf. Direkt nach der Installation, ohne dass du irgendetwas einrichten musst:

- **Das aktuelle Omarchy ISO verschlüsselt dein System und deine Dateien.** Es verwendet LUKS, die Standard-Festplattenverschlüsselung unter Linux. Dein Festplattenpasswort schützt deine Dateien, falls dein Computer verloren geht oder gestohlen wird. Ältere Installationen wurden möglicherweise ohne Verschlüsselung eingerichtet.
- **Die Firewall ist eingeschaltet.** Der gesamte eingehende Datenverkehr wird blockiert, bis auf das wenige, das ein Heimnetzwerk benötigt. Siehe [die Firewall](#the-firewall).
- **Sicherheitskorrekturen kommen schnell an.** Arch, die Distribution, auf der Omarchy basiert, ist eine Rolling Distribution, sodass eine Korrektur für jede Schwachstelle verfügbar ist, sobald sie paketiert wurde. Führe `omarchy update` aus, und du hast sie.
- **Deine Software kommt von einer kurzen Liste von Quellen.** Siehe [woher deine Software kommt](#where-your-software-comes-from).

Der Rest dieses Kapitels behandelt, was du ändern kannst: deine Passwörter, wann die Maschine danach fragt, wie du eine Maschine weitergibst und Secure Boot. Für Fingerabdruck- und FIDO2-Anmeldung siehe [Hardware-Authentifizierung](38-hardware-authentication.md).

## Deine Passwörter ändern

Eine verschlüsselte Installation hat zwei Passwörter: Eines entsperrt das Laufwerk beim Booten, das andere ist für die Anmeldung und `sudo`. Die Einrichtung macht sie gleich, und _Update > Password_ im Omarchy-Menü (`Super + Space`) ändert beide gemeinsam, sodass sie gleich bleiben. Es fragt nach dem aktuellen Laufwerkspasswort, dann nach dem neuen, ändert das des Laufwerks und setzt dann dein Anmeldepasswort passend dazu.

- Auf einer Maschine ohne Laufwerksverschlüsselung ändert es nur dein Anmeldepasswort.
- Wenn eine Änderung unterbrochen wird, führe _Update > Password_ erneut aus. Es fragt nach dem Passwort, das das Laufwerk jetzt entsperrt, schließt die Änderung ab und setzt dein Anmeldepasswort darauf.
- Um das Passwort eines anderen verschlüsselten Laufwerks zu ändern, führe `omarchy drive password` in einem Terminal aus.

## Einen Computer teilen

_Setup > Users > Add_ gibt jemand anderem ein Konto auf deinem Computer. Jede Person wählt ein eigenes Passwort, und dieses Passwort ist alles, was nötig ist, um zu sagen, wer du bist: Tippe deins ein, wenn der Computer startet, und es öffnet deinen Desktop, tippe ihres ein, und es öffnet ihren. Der Anmeldebildschirm funktioniert genauso.

Um die Person zu wechseln, sperre den Bildschirm und lass sie ihr Passwort eintippen. Dein Desktop bleibt hinter ihrem geöffnet und kommt so zurück, wie du ihn verlassen hast, wenn du ihren sperrst und deins eintippst. Das Personensymbol am rechten Ende der oberen Leiste zeigt, wer angemeldet ist und wie viel Platz die Dateien aller belegen; wenn du dort jemanden auswählst, wird der Bildschirm für dich gesperrt. Beim Herunterfahren oder Neustarten wirst du gewarnt, wenn noch jemand anderes angemeldet ist.

- **Administratoren** können das System ändern und Personen hinzufügen oder löschen. **Standard**-Benutzer können das nicht.
- Jedes Passwort muss sich von denen aller anderen unterscheiden. Ein Administrator kann für jeden unter _Setup > Users_ ein neues festlegen. Standardbenutzer ändern ihr eigenes unter _Update > Password_, außer auf einem verschlüsselten Computer, wo ein Administrator das übernimmt.
- Auf einem verschlüsselten Computer öffnet das Passwort jeder Person die Festplatte, sodass die Festplatte nur so sicher ist wie das schwächste von ihnen. Konten halten Personen im Alltag aus den Dateien der anderen heraus, aber jemand, der die Festplatte öffnen kann und weiß, wie es geht, kann alles darauf lesen, also teile einen Computer mit Menschen, denen du vertraust.
- Disk Lock (unten) funktioniert für eine Person. Das Hinzufügen einer zweiten schaltet es aus, zusammen mit seinem Wiederherstellungsschlüssel.
- Wenn du jemanden löschst, öffnet sein Passwort die Festplatte nicht mehr. Du kannst seine Dateien behalten, die dann zu deinen werden.

## Passwortloses sudo

Manchmal willst du, dass `sudo` aufhört zu fragen, am häufigsten, wenn ein KI-Agent eine lange Strecke Systemarbeit für dich erledigt. _Setup > Security > Passwordless Sudo_ schaltet das ein, und es bleibt eingeschaltet, auch über Neustarts hinweg, bis du es ausschaltest. Ein Warnsymbol, in den meisten Themes rot, sitzt die ganze Zeit neben den anderen Anzeigen in der oberen Leiste. Klicke darauf, oder führe den Befehl erneut aus, um passwortloses sudo auszuschalten. Von einem Terminal aus ist es `omarchy security passwordless sudo`.

Wenn der Befehl einen Autorisierungs- oder Bereinigungsfehler meldet, behebe ihn, bevor du es erneut versuchst: Ein Fehler bedeutet nicht, dass passwortloses sudo ausgeschaltet ist.

Sei dir bei dieser Sache im Klaren: Solange es eingeschaltet ist, kann alles, was als dein Benutzer läuft, ohne Nachfrage alles als root tun. Das ist der ganze Sinn, und es ist auch das ganze Risiko.

## Disk Lock

Auf einem Computer mit einem TPM 2.0-Sicherheitschip bindet _Setup > Security > Disk Lock_ deine verschlüsselte Festplatte an diesen Computer. Du tippst beim Start immer noch dasselbe Festplattenpasswort ein, aber es funktioniert nur zusammen mit dem Chip, sodass jemand, der die Festplatte ausbaut oder kopiert, sie nicht allein mit dem Passwort öffnen kann. Eine neue Installation schaltet dies normalerweise von selbst ein, wenn der Computer es unterstützt, lässt es aber auf einer verschlüsselten Festplatte ausgeschaltet, die du selbst vorbereitet hast.

Wenn du es einschaltest, erhältst du einen Wiederherstellungsschlüssel, es sei denn, die Festplatte hat bereits einen. Speichere ihn in deinem Passwortmanager: Er öffnet die Festplatte, falls der Chip jemals zurückgesetzt oder ersetzt wird. Wähle Disk Lock erneut, um es auszuschalten, was du tun solltest, bevor du die Festplatte in einen anderen Computer einbaust oder das Motherboard austauschst. In einem Terminal erledigt `omarchy security tpm` dasselbe.

## Passwortlose Anmeldung

Manche Maschinen müssen starten, ohne dass jemand da ist, um das Festplattenpasswort einzutippen: eine entfernte Maschine, ein Heimserver oder eine, die du einem Agenten überlassen hast. _Setup > Security > Passwordless Login_ legt einen Schlüssel, der die Festplatte entsperrt, in das Boot-Image, sodass die Maschine direkt zu deinem Desktop bootet. Auch beim Aufwachen aus dem Ruhezustand oder von einem inaktiven Bildschirm hört sie auf, nach deinem Passwort zu fragen, sodass du nur noch gefragt wirst, wenn du den Bildschirm selbst gesperrt hast. Es bleibt eingeschaltet, mit einem Warnsymbol in der oberen Leiste, bis du auf dieses Symbol klickst oder es erneut ausführst, um es auszuschalten, wodurch der Schlüssel von der Festplatte entfernt wird.

Solange es eingeschaltet ist, schützt die Verschlüsselung die Maschine nicht mehr gegen jemanden, der sie mitnimmt: Der Schlüssel reist mit ihr. Schalte es nur so lange ein, wie du es brauchst. (Für unbeaufsichtigte Installationen solcher Maschinen siehe [unbeaufsichtigte Installationen](06-unattended-installs.md).)

## SSH-Schlüssel

Jeder Computer mit einem TPM, dem Sicherheitschip, der seit 2016 in den meisten Laptops eingebaut ist, kann einen eigenen SSH-Schlüssel haben, der an diesen Chip gebunden ist. Nichts Geheimes wird jemals zwischen deinen Computern kopiert, und einen Laptop zu verlieren bedeutet, einen Schlüssel zu entfernen. Führe `omarchy security ssh key` aus, um den öffentlichen Schlüssel dieses Computers zu sehen. Beim ersten Mal erstellt es einen.

Der Schlüssel funktioniert ohne Passphrase oder Nachfrage, und seine Datei ist auf jeder anderen Maschine nutzlos, sodass er nicht herauskopiert und anderswo verwendet werden kann. Ein Programm, das auf diesem Computer als du läuft, kann ihn trotzdem verwenden, solange es läuft. TPM-Schlüssel sind ECDSA, nicht Ed25519, was sowohl GitHub als auch OpenSSH akzeptieren.

Ein Computer ohne TPM, wie etwa ein Apple Silicon Mac, erhält von Omarchy keinen Schlüssel. Bring deinen eigenen mit, mit einer Passphrase.

Um den Schlüssel zwischen deinen Computern zu verwenden, melde dich mit `gh auth login` an, damit Publish und Revoke im SSH-Menü angezeigt werden.

1. Wähle auf jedem Computer _Setup > Security > SSH > Publish Key to GitHub_ oder führe `omarchy security ssh publish` aus. Es erstellt den Schlüssel, falls noch keiner vorhanden ist, kopiert ihn und öffnet die GitHub-Seite zum Hinzufügen. Benenne ihn mit dem Namen des Computers, damit du sie auseinanderhalten kannst. Das ist es auch, was dir `git push` über SSH ermöglicht.
2. Wähle auf einem Computer, auf dem du dich anmelden willst, _Setup > Security > SSH > Allow Logins_ und wähle aus, deine Schlüssel von GitHub zu holen.
3. Wenn du einen Computer hinzufügst oder außer Betrieb nimmst, wähle _Setup > Security > SSH > Sync Keys from GitHub_ (oder führe `omarchy security ssh sync` aus) auf denen, auf denen du dich anmeldest. Es fügt die seitdem veröffentlichten Schlüssel hinzu und entfernt die, die du von GitHub gelöscht hast. Von Hand hinzugefügte Schlüssel bleiben in Ruhe. Jedes Konto ist an seine GitHub-Konto-ID gebunden, sodass die Synchronisierung sich weigert, statt die Schlüssel hereinzulassen, falls jemals jemand anderes deinen Benutzernamen übernimmt. Synchronisiere nach dem Umbenennen deines eigenen Kontos den neuen Namen.

Um einen Computer außer Betrieb zu nehmen oder einen verlorenen abzutrennen, wähle _Setup > Security > SSH > Revoke Key on GitHub_ (oder führe `omarchy security ssh revoke` aus). Es öffnet die GitHub-Seite mit deinen Schlüsseln und zeigt den Fingerabdruck dieses Computers, damit du den richtigen löschen kannst, und synchronisiere dann wie in Schritt 3. Wenn du den letzten Schlüssel auf deinem GitHub-Konto löschst, weigert sich die Synchronisierung, statt dich auszusperren, also entferne seine `github:`-Zeile von Hand aus `~/.ssh/authorized_keys`.

Wenn jeder Schlüssel auf einem synchronisierten Konto bereits lokale SSH-Einschränkungen hat, zeichnet die Synchronisierung seine GitHub-Konto-ID in einem `# omarchy-ssh-sync`-Kommentar in `~/.ssh/authorized_keys` auf. Entferne diesen Kommentar, um die Synchronisierung zu stoppen, während du deine eingeschränkten Schlüssel behältst.

GitHub entfernt Schlüssel, die ein Jahr lang nicht mit ihm verwendet wurden. Ein Computer, der sich nur jemals bei deinen anderen Computern anmeldet, fällt auf diese Weise heraus, und die nächste Synchronisierung entfernt seinen Zugang.

## SSH-Agent

Auf einem Computer mit einem TPM führt Omarchy direkt nach der Installation einen SSH-Agenten aus: den TPM-Agenten, der den Schlüssel dieses Computers enthält. Andere Schlüssel, die du mit `ssh-add` hinzufügst, landen dahinter beim eigenen Agenten von OpenSSH, sodass ein Agent beide bedient und du die Passphrase eines Schlüssels einmal pro Anmeldung eintippst.

Wenn du zuvor den älteren gcr-Agenten eingerichtet hast, hat Omarchy ihn in Ruhe gelassen. Wähle _Setup > Security > SSH > Switch to TPM_, um zu wechseln, und melde dich dann ab und wieder an. Es erstellt den Schlüssel dieses Computers, und wenn `~/.ssh/config` ssh an gcr sendet, zeigt diese Zeile auf den TPM-Agenten und behält die alte Datei als `~/.ssh/config.bak`. Führe nach jeder Anmeldung `ssh-add path/to/private-key` aus, um einen Schlüssel zu entsperren, den gcr früher aus deinem Schlüsselbund entsperrt hat.

Wenn du 1Password für SSH verwendest, sendet seine `IdentityAgent`-Zeile in `~/.ssh/config` ssh am Schlüssel dieses Computers vorbei, und `omarchy security ssh key` sagt das auch. Entferne diese Zeile, um den TPM-Schlüssel zu verwenden, oder behalte beide: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` zeigt, wie du den TPM-Agenten auch auf die Schlüssel von 1Password zugreifen lassen kannst.

## Die Firewall

Die Firewall ist standardmäßig eingeschaltet und blockiert den gesamten eingehenden Datenverkehr, mit wenigen Ausnahmen:

| Eingehend erlaubt | Warum |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) Dateifreigabe |
| Multicast DNS (Port 5353) | Ermöglicht Druckern und anderen Geräten in deinem Netzwerk, einander zu finden. Es gibt dort auch den Namen deines Computers bekannt. |
| Ping, DHCP und UPnP-Erkennung | Die Standardfreigaben von UFW, einschließlich des Abrufens einer Adresse von deinem Router |
| DNS-Anfragen von Docker-Containern | Nur an der Docker-Bridge-Adresse (172.17.0.1), dem eigenen Resolver des Computers, aus den privaten Adressbereichen akzeptiert, die Docker seinen Containern gibt |

Zwei weitere Dinge sind gesperrt, von denen du erwarten könntest, dass sie offen sind:

- **SSH ist ausgeschaltet**, bis du es über _Setup > Security > SSH > Allow Logins_ einschaltest, was deinen SSH-Schlüssel autorisiert, Passwortanmeldungen ausschaltet und erst dann Port 22 öffnet (gegen Brute Force ratenbegrenzt). _Stop Logins_ im selben Menü schaltet es wieder aus.
- **Docker kann nicht versehentlich Ports zur Welt öffnen.** Omarchy verwendet das [ufw-docker](https://github.com/chaifeng/ufw-docker)-Setup, um zu verhindern, dass deine Container exponiert werden.

## Woher deine Software kommt

Standardmäßig verlässt sich Omarchy nur auf Pakete aus Archs eigenen core/extra/multilib-Repositories (auf ARM-Maschinen denen von Arch Linux ARM) und seinem eigenen Omarchy Package Repository. Die eingebauten Browser- und Editor-Installer verwenden diese Repositories ebenfalls. Du kannst weiterhin Software aus dem AUR über _Install > AUR_ installieren.

Die Distributionsinfrastruktur von Omarchy (die ISOs, die Omarchy-Pakete, der Arch-Mirror) wird auf Cloudflares CDN gehostet, hinter seinem DDoS-Schutz, was sie verfügbar hält. Alles ist signiert, siehe [Signaturschlüssel](#signing-keys).

## Eine Maschine weitergeben, die du bereits benutzt hast

Wenn du deine Maschine an jemand anderen weitergibst, musst du sie nicht neu installieren. Führe _Remove > Factory Reset_ im Omarchy-Menü aus, tippe `reset` zur Bestätigung ein, gib dein Festplattenverschlüsselungspasswort ein, falls du danach gefragt wirst, und starte neu.

Das löscht jedes Benutzerkonto und alles in `/home`, wirft alle Pakete und Systemänderungen weg, die du seit der Installation vorgenommen hast, und löscht die Identität der Maschine: Netzwerkverbindungen, Hostschlüssel und alles. Was wieder hochfährt, ist der Einrichtungsassistent vom ersten Booten, bereit für seinen neuen Besitzer, seinen eigenen Namen und ein Passwort einzugeben, das auch das Laufwerk entsperrt, falls es verschlüsselt ist.

Drei Dinge, die du vorher wissen solltest:

- Es funktioniert, indem es den Basis-[Snapshot](48-system-snapshots.md) wiederherstellt, den das Installationsprogramm erstellt, sodass es nur auf Maschinen verfügbar ist, die vom Omarchy ISO installiert wurden.
- Ein Factory Reset ist kein sicheres Löschen. Auf einem unverschlüsselten Laufwerk löscht er deine Dateien, und auf einem verschlüsselten ändert er das Passwort, ohne das, was dort war, neu zu verschlüsseln. Wenn die Daten sensibel waren, verwende das Secure-Erase-Verfahren des Laufwerksherstellers, bevor du neu installierst und die Maschine weitergibst.
- Wenn du Secure Boot eingeschaltet hast, [schalte es aus](#turn-off-secure-boot), bevor du zurücksetzt. Eine Maschine, die für Secure Boot zu systemd-boot gewechselt wurde, geht zu ihrem ursprünglichen Bootloader zurück, sodass ihr nächster Besitzer Secure Boot von Anfang an einrichtet.

## Signaturschlüssel

Jedes Omarchy ISO und Paket ist signiert, sodass du prüfen kannst, ob das, was du heruntergeladen hast, das ist, was Omarchy veröffentlicht hat. Der öffentliche Schlüssel für alle ISO-Signaturen und Pakete des Omarchy-Repos ist `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bei openpgp.org verifizieren](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Das Paket `omarchy/omarchy-keyring` enthält ihn ebenfalls und ist der Weg, auf dem dich jede zukünftige Schlüsseländerung erreicht.

Du findest die Signatur für jede ISO-Version, indem du `.sig` zu ihrer URL hinzufügst, wie `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` oder `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Die ISOs der China-Edition beginnen stattdessen mit `omarchy-cn`, wie `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot lässt deinen Computer prüfen, ob der Bootloader (das kleine Programm, das Omarchy startet) und der Kernel signiert sind, bevor er sie startet, sodass beim Booten nichts Manipuliertes geladen werden kann. Du brauchst es nicht für den Alltag, aber manche Spiele schon, wie [Fortnite](23-gaming.md#fortnite).

Es funktioniert auf den meisten Intel- und AMD-PCs und auf UEFI ARM64-Maschinen mit TPM 2.0, ARM SMMU und dem signierten ARM64-Kernel (`linux-omarchy-efi-signed`, wie etwa unterstützte Snapdragon-Laptops). Es ist nicht verfügbar auf Macs, dem Raspberry Pi, dem Steam Deck oder ARM-Maschinen ohne TPM 2.0 oder UEFI Secure Boot-Schlüsselverwaltung.

Am einfachsten richtest du es über _Setup > Security > Secure Boot_ im Omarchy-Menü (`Super + Space`) ein, das dich durch die Einrichtung führt und sich nach jedem Neustart wieder öffnet. Wenn dieser Menüpunkt nicht da ist, ist Secure Boot auf dieser Installation nicht verfügbar. Die folgenden Schritte sind dasselbe von Hand gemacht. Überprüfe auf MSI-Boards auch das Firmware-Preset in Schritt 4 von [Secure Boot einschalten](#turn-on-secure-boot).

Mehrere Schritte finden in deinen UEFI-Einstellungen statt, dem Firmware-Einrichtungsbildschirm, der früher BIOS genannt wurde. `systemctl reboot --firmware-setup` startet direkt dorthin neu.

### Bevor du beginnst

Wisse, worauf du verzichtest:

- Der Ruhezustand funktioniert nicht, solange Secure Boot eingeschaltet ist.
- Manche älteren Snapshots können nicht wiederhergestellt werden.

Überprüfe dann jeden dieser Punkte:

- **Windows mit BitLocker?** [BitLocker aussetzen](#windows-and-bitlocker), bevor du irgendetwas in deinen UEFI-Einstellungen änderst.
- **Aktuell?** Führe `omarchy update` aus und starte neu, falls es dich dazu auffordert.
- **TPM 2.0 und IOMMU eingeschaltet?** Schalte in deinen UEFI-Einstellungen **TPM 2.0**, den Sicherheitschip in deinem Computer (oft Intel PTT oder AMD fTPM genannt), und **IOMMU** ein, das abgrenzt, worauf Geräte im Speicher zugreifen können (Intel VT-d oder AMD-Vi).
- **Kannst du die Secure Boot-Schlüssel löschen?** Deine UEFI-Einstellungen müssen dich das tun lassen. Manche Laptops, wie viele Razer Blades, tun das nicht und können Secure Boot noch nicht verwenden.
- **Immer noch auf Limine mit einer MBR-Festplatte?** Bevor Omarchy für Secure Boot zu systemd-boot wechseln kann, muss die Festplatte, die deine EFI-Systempartition enthält, GPT verwenden. Der Wechsel stoppt, bevor er Änderungen vornimmt, wenn er MBR (`dos`) findet.
- **Welcher Bootloader?** Führe `omarchy boot backend` aus. Wenn es `limine` sagt, musst du das Menü statt der folgenden Schritte verwenden, weil es deinen Computer zuerst zu systemd-boot wechselt, dem Bootloader, den Secure Boot benötigt. Das dauert zwei Neustarts und kann nicht rückgängig gemacht werden. Der Wechsel löscht deine älteren Snapshots, und Windows kann aus dem Boot-Menü fallen, also stelle sicher, dass das eigene Boot-Menü deines Computers Windows starten kann, bevor du beginnst.

### Secure Boot einschalten

1. Überprüfe, ob dein Computer bereit ist.

   ```bash
   sudo omarchy boot secure --check
   ```

   Wenn es nichts ausgibt, bist du bereit. Wenn es ein Problem meldet, behebe es (siehe [Fehlerbehebung](#troubleshooting)) und führe die Überprüfung erneut aus.

2. Wenn du Omarchy Secure Boot bereits eingerichtet und seine Schlüssel behalten hast oder deine Schlüssel mit `sbctl` verwaltest, überspringe zu Schritt 3. Wenn du auf andere benutzerdefinierte Secure Boot-Schlüssel angewiesen bist, halte hier an und sprich mit demjenigen, der diese Schlüssel verwaltet. Sie zu ändern kann ein anderes Betriebssystem am Booten hindern. Starte andernfalls mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu und befolge die folgenden Schritte für deine Firmware, um in den Setup Mode zu gelangen. Speichere deine finalen Änderungen und boote Omarchy.

3. Zurück in Omarchy, registriere die Secure Boot-Schlüssel:

   ```bash
   sudo omarchy boot secure enable
   ```

   Auf dem Snapdragon X2 HP OmniBook Ultra 14 starte mit `systemctl reboot --firmware-setup` direkt in die UEFI-Einstellungen neu und stelle **Secure Boot** auf **Enabled**, bevor du Omarchy bootest. Beim ersten Booten unmittelbar nach **Clear All Secure Boot Keys** kann die HP-Firmware neu registrierte Schlüssel einmalig löschen (selbst wenn du direkt in die UEFI gehst); wenn die UEFI immer noch **Platform Key: Not Enrolled** zeigt, verlasse sie ohne zu speichern, registriere sie noch einmal und aktiviere dann **Secure Boot** in der UEFI. Starte auf anderen Modellen normal neu.

4. Die meisten Computer schalten Secure Boot danach von selbst ein. Wenn deiner es nicht tut, schalte es in deinen UEFI-Einstellungen ein. Stelle auf ASUS-Boards auch **OS Type** auf **Windows UEFI Mode**.

   Wenn deine UEFI-Einstellungen auf MSI-Boards eine **Secure Boot Preset**-Option haben, stelle sicher, dass sie auf **Maximum Security** eingestellt ist, selbst wenn sich Secure Boot automatisch eingeschaltet hat. Tue dies, bevor du BitLocker wieder aufnimmst, falls du es ausgesetzt hast. Das **Hardware/OS Compatibility**-Preset kann Boot-Komponenten erlauben, die Signaturprüfungen nicht bestehen.

5. Überprüfe, ob es funktioniert. Jede Zeile sollte `PASS` sagen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Wenn du BitLocker ausgesetzt hast, boote in Windows und [schalte es wieder ein](#windows-and-bitlocker).

### Secure Boot-Schlüssel löschen

Verwende die Schritte für deine Firmware, um in den Setup Mode zu gelangen. Wähle bei anderen Marken die Option, die **alle** Secure Boot-Schlüssel löscht. Wähle **Restore Factory Keys** nur, wenn diese Schritte es verlangen. Vermeide **Reset All Keys** und **Reset BIOS Defaults**. Die Menünamen variieren zwischen den Modellen, also sieh im Handbuch deines Computers nach, wenn du die Option nicht finden kannst.

| Marke | Wo du es findest |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktiviere **Custom Mode** und dann **Delete All Keys**. Lasse Custom Mode eingeschaltet. Stelle bei Modellen mit einem InsydeH2O-_Security_-Menü (wie dem XPS 13 DX13260) **Secure Boot** auf **Enabled**, **Select Secure Mode** auf **Audit Mode**, aktiviere dann unter _Expert Key Management_ **Custom Mode** und stelle **Delete all Keys** auf **YES**; akzeptiere jeden Bestätigungscode, der beim Neustart angezeigt wird. Siehe [Fehlerbehebung](#troubleshooting). Wenn der Bildschirm danach beim Start auf einem Desktop mit Grafikkarte schwarz bleibt, schließe den Monitor stattdessen an das Motherboard an. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bei manchen Modellen löscht **Reset to Setup Mode** sie nicht alle. |
| **ASUS** | _Boot > Secure Boot_: stelle **Secure Boot Mode** auf **Custom** und dann _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stelle **Secure Boot Mode** auf **Custom**, schalte **Provision Factory Default Keys** aus und dann _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stelle **Secure Boot Mode** auf **Custom** und dann _Key Management > Reset to Setup Mode_. Antworte mit Nein, wenn es anbietet, **Reset without saving** zu tun. |
| **ASRock** | _Security > Secure Boot_: stelle **Secure Boot Mode** auf **Custom** und dann _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (oder _Boot Options_ auf dem OmniBook): **Clear All Secure Boot Keys**, und bestätige dann, wenn du neu startest. |
| **Framework** | _Security > Secure Boot > PK Options_: lösche nur den **Platform Key (PK)**. Lasse **Enforce Secure Boot** so, wie es ist, während du den PK löschst. Vermeide **Erase all Secure Boot Settings**, was den Secure Boot-Status auf betroffener Firmware vor Linux verbergen kann. Wenn du die Schlüssel bereits gelöscht hast, schalte **Enforce Secure Boot** aus, wähle **Restore Secure Boot to Factory Settings**, speichere dann und boote Omarchy einmal. Kehre zur Firmware zurück, um den PK zu löschen, und lasse **Enforce Secure Boot** ausgeschaltet, bis Omarchy seine Schlüssel registriert. Schalte **Enforce Secure Boot** nach der Registrierung und dem Neustart in der UEFI wieder ein, wenn Secure Boot ausgeschaltet bleibt. |

### Windows und BitLocker

BitLocker ist die Festplattenverschlüsselung von Windows und kann seinen Wiederherstellungsschlüssel verlangen, wenn sich das Boot-Setup ändert. Wenn du also auch Windows mit BitLocker verwendest, setze es aus, während du Secure Boot einrichtest. (Aussetzen reicht hier aus. Omarchy neben Windows zu installieren ist etwas anderes: Dafür muss BitLocker [vollständig ausgeschaltet](04-dual-boot-install.md#bitlocker) werden.)

Speichere zuerst deinen 48-stelligen Wiederherstellungsschlüssel irgendwo anders als auf diesem Computer. Öffne dann, bevor du irgendwelche UEFI-Einstellungen änderst, ein Terminal als Administrator in Windows und führe aus:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Wenn du bereit bist, BitLocker wieder einzuschalten, starte Windows aus dem eigenen Boot-Menü deines Computers und führe dies in einem Administrator-Terminal aus.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ausschalten

1. Wenn du Windows mit BitLocker verwendest, [setze es zuerst aus](#windows-and-bitlocker).
2. Starte mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu und stelle **Secure Boot** auf **Disabled**.
3. Zurück in Omarchy, führe aus:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Wenn du BitLocker ausgesetzt hast, boote in Windows und [schalte es wieder ein](#windows-and-bitlocker).

### Fehlerbehebung

| Problem | Lösung |
|---|---|
| Die Überprüfung erwähnt DKMS-Module | DKMS-Module sind Treiber, die dein Computer selbst gebaut hat, und Secure Boot kann diese nicht laden. Entferne das `-dkms`-Paket, das sie nennt, und seinen übrig gebliebenen Ordner in `/var/lib/dkms`, oder ersetze es durch Omarchys signierte Version, wie etwa `linux-omarchy-nvidia-open` für `nvidia-open-dkms`. Führe für Xbox-Controller `omarchy install gaming xbox-controllers` aus. Signierte Treiber benötigen, dass `linux-omarchy` dein einziger Kernel ist und nicht von Updates zurückgehalten wird. |
| TPM 2.0 fehlt | Schalte **TPM 2.0** (Intel PTT oder AMD fTPM) in deinen UEFI-Einstellungen ein. Wenn es eine PCR-Bank-Einstellung gibt, wähle **SHA-256**. |
| IOMMU ist nicht verfügbar | Schalte **Intel VT-d** oder **AMD-Vi** in deinen UEFI-Einstellungen ein. |
| `iommu.passthrough=0 missing or overridden` | Führe `sudo omarchy boot rebuild` aus und starte neu. |
| Ein `immutable`-Schlüsselfehler während der Registrierung | Ein vorhandener Firmware-Schlüssel blockiert möglicherweise die Registrierung. Wenn du mit neuen Schlüsseln einrichtest, befolge die [Anweisungen für deine Firmware](#clearing-secure-boot-keys), um in den Setup Mode zu gelangen. |
| Die Einrichtung fragt dich immer wieder, die Schlüssel zu löschen, oder die UEFI bietet nur **Audit Mode** an | Lösche auf betroffener Dell-Firmware alle Secure Boot-Schlüssel und wähle **Audit Mode** in der UEFI. Stelle auf der XPS 13 DX13260 InsydeH2O-Firmware (Registerkarte _Security_) **Secure Boot** auf **Enabled**, **Select Secure Mode** auf **Audit Mode**, stelle dann unter _Expert Key Management_ **Custom Mode** auf **Enabled** und **Delete all Keys** auf **YES** und akzeptiere den Bestätigungscode, der beim Neustart angezeigt wird. Die Secure Boot-Durchsetzung bleibt ausgeschaltet, solange die Firmware im Audit Mode ist. Boote Omarchy und öffne _Setup > Security > Secure Boot_. Wähle **Re-enroll Secure Boot keys**, falls angeboten, bestätige dann **Enable Secure Boot now?** und befolge die Neustart-Anweisungen des Assistenten. |
| `SecureBoot=0` nach dem Neustart | Schalte **Secure Boot** in deinen UEFI-Einstellungen ein. Stelle auf ASUS-Boards auch **OS Type** auf **Windows UEFI Mode**. |
| Ein `extra signature`-Fehler | Ein anderes Werkzeug, wie etwa `sbctl sign`, hat Omarchys Boot-Dateien erneut signiert. Führe `sudo omarchy boot secure status` aus und verwende `sudo sbctl remove-file <path>` für jeden Pfad, der in der `sbctl tracking`-Zeile aufgeführt ist. Wenn der Fehler den Kernel nennt, installiere ihn mit `sudo pacman -S linux-omarchy` neu. Wenn er den Loader nennt, führe `sudo pacman -S systemd-boot-omarchy-signed` aus. Führe dann `sudo omarchy boot rebuild` aus. Verwende `sbctl sign` nicht für Omarchys Dateien. |
| Factory Reset oder Snapshot-Wiederherstellung weigert sich zu laufen | [Schalte Secure Boot zuerst aus](#turn-off-secure-boot). |
