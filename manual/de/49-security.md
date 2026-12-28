# Sicherheit

Omarchy nimmt Sicherheit äußerst ernst. Dies soll ein Betriebssystem sein, mit dem du _echte Arbeit_ in der _realen Welt_ erledigen kannst, bei dem ein verlorener Laptop nicht zu einem Sicherheitsnotfall führen darf. Direkt nach der Installation, ohne dass du irgendetwas einrichten musst:

- **Die aktuelle Omarchy-ISO verschlüsselt dein System und deine Dateien.** Sie verwendet LUKS, die standardmäßige Linux-Festplattenverschlüsselung. Dein Festplattenpasswort schützt deine Dateien, wenn dein Computer verloren geht oder gestohlen wird. Ältere Installationen wurden möglicherweise ohne Verschlüsselung eingerichtet.
- **Die Firewall ist eingeschaltet.** Der gesamte eingehende Datenverkehr wird blockiert, mit Ausnahme des wenigen, das ein Heimnetzwerk braucht. Siehe [die Firewall](#the-firewall).
- **Sicherheitskorrekturen kommen schnell an.** Arch, die Distribution, auf der Omarchy basiert, ist eine Rolling Distribution, sodass eine Korrektur für jede Schwachstelle verfügbar ist, sobald sie paketiert wurde. Führe `omarchy update` aus, und du hast sie.
- **Deine Software kommt von einer kurzen Liste von Quellen.** Siehe [woher deine Software kommt](#where-your-software-comes-from).

Im Rest dieses Kapitels geht es um das, was du ändern kannst: deine Passwörter, wann der Computer danach fragt, wie du einen Computer weitergibst und Secure Boot. Zur Anmeldung per Fingerabdruck und FIDO2 siehe [Hardware-Authentifizierung](38-hardware-authentication.md).

## Passwörter ändern

Eine verschlüsselte Installation hat zwei Passwörter: eines entsperrt das Laufwerk beim Booten, das andere ist für die Anmeldung und `sudo`. Die Einrichtung macht sie gleich, und _Update > Password_ im Omarchy-Menü (`Super + Space`) ändert beide zusammen, sodass sie gleich bleiben. Es fragt nach dem aktuellen Laufwerkspasswort, dann nach dem neuen, ändert das des Laufwerks und setzt dann dein Anmeldepasswort passend dazu.

- Auf einem Computer ohne Laufwerksverschlüsselung ändert es nur dein Anmeldepasswort.
- Wenn eine Änderung unterbrochen wird, führe _Update > Password_ erneut aus. Es fragt nach dem Passwort, das das Laufwerk jetzt entsperrt, schließt die Änderung ab und setzt dein Anmeldepasswort darauf.
- Um das Passwort eines anderen verschlüsselten Laufwerks zu ändern, führe `omarchy drive password` in einem Terminal aus.

## Passwortloses sudo

Manchmal willst du, dass `sudo` aufhört zu fragen, am häufigsten, wenn ein KI-Agent für dich eine lange Strecke Systemarbeit erledigt. _Setup > Security > Passwordless Sudo_ schaltet das ein, und es bleibt eingeschaltet, auch über Neustarts hinweg, bis du es ausschaltest. Die ganze Zeit sitzt ein Warnsymbol, in den meisten Themes rot, neben den anderen Anzeigen in der oberen Leiste. Klicke es an oder führe den Befehl erneut aus, um passwortloses sudo auszuschalten. In einem Terminal ist es `omarchy security passwordless sudo`.

Wenn der Befehl einen Autorisierungs- oder Aufräumfehler meldet, behebe ihn, bevor du es erneut versuchst: Ein Fehler bedeutet nicht, dass passwortloses sudo ausgeschaltet ist.

Sei dir bei dieser Sache im Klaren: Solange sie eingeschaltet ist, kann alles, was als dein Benutzer läuft, alles als root tun, ohne gefragt zu werden. Das ist der ganze Sinn, und es ist auch das ganze Risiko.

## Festplattensperre

Auf einem Computer mit einem TPM 2.0-Sicherheitschip bindet _Setup > Security > Disk Lock_ deine verschlüsselte Festplatte an diesen Computer. Du tippst beim Start weiterhin dasselbe Festplattenpasswort ein, aber es funktioniert nur zusammen mit dem Chip, sodass jemand, der die Festplatte herausnimmt oder kopiert, sie nicht allein mit dem Passwort öffnen kann. Eine neue Installation schaltet dies normalerweise von selbst ein, wenn der Computer es unterstützt, lässt es aber auf einer verschlüsselten Festplatte ausgeschaltet, die du selbst vorbereitet hast.

Beim Einschalten erhältst du einen Wiederherstellungsschlüssel, sofern die Festplatte nicht bereits einen hat. Speichere ihn in deinem Passwortmanager: Er öffnet die Festplatte, falls der Chip jemals zurückgesetzt oder ersetzt wird. Wähle Disk Lock erneut, um es auszuschalten, was du tun solltest, bevor du die Festplatte in einen anderen Computer einbaust oder die Hauptplatine ersetzt. In einem Terminal tut `omarchy security tpm` dasselbe.

## Passwortlose Anmeldung

Manche Computer müssen starten, ohne dass jemand da ist, der das Festplattenpasswort eintippt: ein entfernter Computer, ein Heimserver oder einer, den du einem Agenten überlassen hast. _Setup > Security > Passwordless Login_ legt einen Schlüssel, der die Festplatte entsperrt, in das Boot-Image, sodass der Computer direkt zu deinem Desktop bootet. Auch das Aufwachen aus dem Ruhezustand hört auf, nach deinem Passwort zu fragen. Es bleibt mit einem Warnsymbol in der oberen Leiste eingeschaltet, bis du dieses Symbol anklickst oder es erneut ausführst, um es auszuschalten, wodurch der Schlüssel von der Festplatte entfernt wird.

Solange es eingeschaltet ist, schützt die Verschlüsselung den Computer nicht mehr gegen jemanden, der ihn mitnimmt: Der Schlüssel reist mit ihm. Schalte es nur so lange ein, wie du es brauchst. (Für unbeaufsichtigte Installationen solcher Computer siehe [unbeaufsichtigte Installationen](06-unattended-installs.md).)

## SSH-Schlüssel

Jeder Computer mit einem TPM, dem seit 2016 in die meisten Laptops eingebauten Sicherheitschip, kann einen eigenen SSH-Schlüssel haben, der an diesen Chip gebunden ist. Es wird nie etwas Geheimes zwischen deinen Computern kopiert, und einen Laptop zu verlieren bedeutet, einen Schlüssel zu entfernen. Führe `omarchy security ssh key` aus, um den öffentlichen Schlüssel dieses Computers zu sehen. Beim ersten Mal erstellt es einen.

Der Schlüssel funktioniert ohne Passphrase oder Rückfrage, und seine Datei ist auf jedem anderen Computer nutzlos, sodass er nicht abgezogen und anderswo verwendet werden kann. Ein Programm, das auf diesem Computer als du läuft, kann ihn trotzdem verwenden, während es läuft. TPM-Schlüssel sind ECDSA, nicht Ed25519, was sowohl GitHub als auch OpenSSH akzeptieren.

Ein Computer ohne TPM, etwa ein Apple Silicon Mac, erhält von Omarchy keinen Schlüssel. Bringe deinen eigenen mit, mit einer Passphrase.

Um den Schlüssel zwischen deinen Computern zu verwenden, melde dich mit `gh auth login` an, damit Publish und Revoke im SSH-Menü erscheinen.

1. Wähle auf jedem Computer _Setup > Security > SSH > Publish Key to GitHub_ oder führe `omarchy security ssh publish` aus. Es erstellt den Schlüssel, falls noch keiner vorhanden ist, kopiert ihn und öffnet GitHubs Seite zum Hinzufügen. Benenne ihn mit dem Namen des Computers, damit du sie auseinanderhalten kannst. Das ist auch das, was dir `git push` über SSH ermöglicht.
2. Wähle auf einem Computer, bei dem du dich anmelden willst, _Setup > Security > SSH > Allow Logins_ und entscheide dich dafür, deine Schlüssel von GitHub zu holen.
3. Wenn du einen Computer hinzufügst oder ausmusterst, wähle auf denen, bei denen du dich anmeldest, _Setup > Security > SSH > Sync Keys from GitHub_ (oder führe `omarchy security ssh sync` aus). Es fügt die seitdem veröffentlichten Schlüssel hinzu und entfernt die, die du von GitHub gelöscht hast. Schlüssel, die du von Hand hinzugefügt hast, bleiben unberührt. Jedes Konto ist an seine GitHub-Konto-ID gebunden, sodass sync sich weigert, falls jemals jemand anderes deinen Benutzernamen übernimmt, statt dessen Schlüssel hereinzulassen. Synchronisiere nach dem Umbenennen deines eigenen Kontos den neuen Namen.

Um einen Computer auszumustern oder einen verlorenen abzusperren, wähle _Setup > Security > SSH > Revoke Key on GitHub_ (oder führe `omarchy security ssh revoke` aus). Es öffnet GitHubs Seite mit deinen Schlüsseln und zeigt den Fingerabdruck dieses Computers, damit du den richtigen löschen kannst, und synchronisiere dann wie in Schritt 3. Wenn du den letzten Schlüssel auf deinem GitHub-Konto löschst, weigert sich sync, statt dich auszusperren, also entferne seine `github:`-Zeile von Hand aus `~/.ssh/authorized_keys`.

Wenn jeder Schlüssel auf einem synchronisierten Konto bereits lokale SSH-Einschränkungen hat, zeichnet sync seine GitHub-Konto-ID in einem `# omarchy-ssh-sync`-Kommentar in `~/.ssh/authorized_keys` auf. Entferne diesen Kommentar, um das Synchronisieren zu stoppen und dabei deine eingeschränkten Schlüssel zu behalten.

GitHub entfernt Schlüssel, die ein Jahr lang nicht mit ihm verwendet wurden. Ein Computer, der sich nur je bei deinen anderen Computern anmeldet, fällt auf diese Weise heraus, und die nächste Synchronisierung entfernt seinen Zugang.

## SSH-Agent

Auf einem Computer mit einem TPM betreibt Omarchy direkt nach der Installation einen SSH-Agenten: den TPM-Agenten, der den Schlüssel dieses Computers hält. Andere Schlüssel, die du mit `ssh-add` hinzufügst, gehen weiter an OpenSSHs eigenen Agenten dahinter, sodass ein Agent beide bedient und du die Passphrase eines Schlüssels einmal pro Anmeldung eintippst.

Falls du zuvor den älteren gcr-Agenten eingerichtet hast, hat Omarchy ihn in Ruhe gelassen. Wähle _Setup > Security > SSH > Switch to TPM_, um zu wechseln, und melde dich dann ab und wieder an. Es erstellt den Schlüssel dieses Computers, und falls `~/.ssh/config` ssh an gcr sendet, zeigt es diese Zeile auf den TPM-Agenten und behält die alte Datei als `~/.ssh/config.bak`. Führe nach jeder Anmeldung `ssh-add path/to/private-key` aus, um einen Schlüssel zu entsperren, den gcr früher aus deiner Schlüsselverwaltung entsperrt hat.

Wenn du 1Password für SSH verwendest, sendet seine `IdentityAgent`-Zeile in `~/.ssh/config` ssh am Schlüssel dieses Computers vorbei, und `omarchy security ssh key` sagt das auch. Entferne diese Zeile, um den TPM-Schlüssel zu verwenden, oder behalte beide: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` zeigt, wie der TPM-Agent auch die Schlüssel von 1Password erreichen kann.

## Die Firewall

Die Firewall ist standardmäßig eingeschaltet und blockiert den gesamten eingehenden Datenverkehr, mit einigen Ausnahmen:

| Eingehend erlaubt | Warum |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) Dateifreigabe |
| Multicast DNS (Port 5353) | Lässt Drucker und andere Geräte in deinem Netzwerk einander finden. Es kündigt dort auch den Namen deines Computers an. |
| Ping, DHCP und UPnP-Erkennung | UFWs Standardfreigaben, einschließlich des Beziehens einer Adresse von deinem Router |
| DNS-Abfragen von Docker-Containern | Nur an der Docker-Bridge-Adresse (172.17.0.1), dem eigenen Resolver des Computers, aus den privaten Adressbereichen akzeptiert, die Docker seinen Containern gibt |

Zwei weitere Dinge sind abgeriegelt, von denen du vielleicht erwartest, dass sie offen sind:

- **SSH ist ausgeschaltet**, bis du es über _Setup > Security > SSH > Allow Logins_ einschaltest, was deinen SSH-Schlüssel autorisiert, Passwortanmeldungen ausschaltet und erst dann Port 22 öffnet (ratelimitiert gegen Brute Force). _Stop Logins_ im selben Menü schaltet es wieder aus.
- **Docker kann nicht versehentlich Ports zur Welt öffnen.** Omarchy verwendet das [ufw-docker](https://github.com/chaifeng/ufw-docker)-Setup, um zu verhindern, dass deine Container offengelegt werden.

## Woher deine Software kommt

Standardmäßig verlässt sich Omarchy nur auf Pakete aus Archs eigenen core/extra/multilib-Repositories (auf ARM-Computern denen von Arch Linux ARM) und seinem eigenen Omarchy Package Repository. Du kannst Software aus dem AUR installieren, aber die Basisinstallation tut es nicht. Nur einige optionale Installationen, wie die Browser von Drittanbietern, ziehen aus dem AUR.

Omarchys Distributionsinfrastruktur (die ISOs, die Omarchy-Pakete, der Arch-Mirror) wird auf Cloudflares CDN gehostet, hinter dessen DDoS-Schutz, was sie verfügbar hält. Alles ist signiert, siehe [Signierschlüssel](#signing-keys).

## Einen bereits genutzten Computer weitergeben

Wenn du deinen Computer an jemand anderen weitergibst, musst du ihn nicht neu installieren. Führe _Remove > Factory Reset_ im Omarchy-Menü aus, tippe zur Bestätigung `reset` ein, gib falls gefragt dein Laufwerksverschlüsselungspasswort ein und starte neu.

Das löscht jedes Benutzerkonto und alles in `/home`, wirft alle Pakete und Systemänderungen weg, die du seit der Installation gemacht hast, und löscht die Identität des Computers: Netzwerkverbindungen, Host-Schlüssel und alles. Was wieder hochfährt, ist der Einrichtungsassistent vom ersten Boot, bereit für seinen neuen Besitzer, seinen eigenen Namen und ein Passwort einzugeben, das auch das Laufwerk entsperrt, falls es verschlüsselt ist.

Drei Dinge, die du vorher wissen solltest:

- Es funktioniert, indem es den Basis-[Snapshot](48-system-snapshots.md) wiederherstellt, den das Installationsprogramm erstellt, sodass es nur auf Computern verfügbar ist, die von der Omarchy-ISO installiert wurden.
- Werksreset ist kein sicheres Löschen. Auf einem unverschlüsselten Laufwerk löscht es deine Dateien, und auf einem verschlüsselten ändert es das Passwort, ohne das Vorhandene neu zu verschlüsseln. Wenn die Daten sensibel waren, verwende das Verfahren zum sicheren Löschen des Laufwerksherstellers, bevor du neu installierst und den Computer weitergibst.
- Wenn du Secure Boot eingeschaltet hast, [schalte es aus](#turn-off-secure-boot), bevor du zurücksetzt. Ein Computer, der für Secure Boot zu systemd-boot gewechselt ist, geht zu seinem ursprünglichen Bootloader zurück, sodass sein nächster Besitzer Secure Boot von Anfang an einrichtet.

## Signierschlüssel

Jede Omarchy-ISO und jedes Paket ist signiert, sodass du prüfen kannst, dass das, was du heruntergeladen hast, das ist, was Omarchy veröffentlicht hat. Der öffentliche Schlüssel für alle ISO-Signaturen und Pakete des Omarchy-Repos ist `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bei openpgp.org prüfen](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Das Paket `omarchy/omarchy-keyring` enthält ihn ebenfalls und ist der Weg, auf dem jede künftige Schlüsseländerung deinen Computer erreicht.

Du findest die Signatur für jede ISO-Veröffentlichung, indem du `.sig` an ihre URL anhängst, wie `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` oder `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Die ISOs der China-Edition beginnen stattdessen mit `omarchy-cn`, wie `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot lässt deinen Computer prüfen, ob der Bootloader (das kleine Programm, das Omarchy startet) und der Kernel signiert sind, bevor er sie startet, sodass nichts Manipuliertes beim Booten laden kann. Du brauchst es nicht für den Alltagsgebrauch, aber manche Spiele tun es, wie [Fortnite](23-gaming.md#fortnite).

Es funktioniert auf den meisten Intel- und AMD-PCs und auf UEFI-ARM64-Computern mit TPM 2.0, ARM SMMU und dem signierten ARM64-Kernel (`linux-omarchy-efi-signed`, etwa unterstützte Snapdragon-Laptops). Es ist nicht verfügbar auf Macs, dem Raspberry Pi, dem Steam Deck oder ARM-Computern ohne TPM 2.0 oder UEFI-Secure-Boot-Schlüsselverwaltung.

Die einfachste Art, es einzurichten, ist _Setup > Security > Secure Boot_ im Omarchy-Menü (`Super + Space`), das dich durch die Einrichtung führt und sich nach jedem Neustart wieder öffnet. Wenn dieser Menüpunkt nicht da ist, ist Secure Boot auf dieser Installation nicht verfügbar. Die folgenden Schritte sind dasselbe von Hand gemacht. Prüfe auf MSI-Boards auch die Firmware-Voreinstellung in Schritt 4 von [Secure Boot einschalten](#turn-on-secure-boot).

Mehrere Schritte geschehen in deinen UEFI-Einstellungen, dem Firmware-Einrichtungsbildschirm, der früher BIOS genannt wurde. `systemctl reboot --firmware-setup` startet direkt dorthin neu.

### Bevor du beginnst

Wisse, was du aufgibst:

- Ruhezustand funktioniert nicht, solange Secure Boot eingeschaltet ist.
- Manche älteren Snapshots können nicht wiederhergestellt werden.

Prüfe dann jeden dieser Punkte:

- **Windows mit BitLocker?** [Setze BitLocker aus](#windows-and-bitlocker), bevor du irgendetwas in deinen UEFI-Einstellungen änderst.
- **Auf dem neuesten Stand?** Führe `omarchy update` aus und starte neu, falls es dich dazu auffordert.
- **TPM 2.0 und IOMMU eingeschaltet?** Schalte in deinen UEFI-Einstellungen **TPM 2.0**, den Sicherheitschip in deinem Computer (oft Intel PTT oder AMD fTPM genannt), und **IOMMU** ein, das abgrenzt, worauf Geräte im Speicher zugreifen können (Intel VT-d oder AMD-Vi).
- **Kannst du die Secure-Boot-Schlüssel löschen?** Deine UEFI-Einstellungen müssen es dir erlauben. Manche Laptops, wie viele Razer Blades, tun es nicht und können Secure Boot noch nicht verwenden.
- **Immer noch auf Limine mit einer MBR-Festplatte?** Bevor Omarchy für Secure Boot zu systemd-boot wechseln kann, muss die Festplatte, die deine EFI-Systempartition enthält, GPT verwenden. Der Wechsel stoppt, bevor er Änderungen macht, wenn er MBR (`dos`) findet.
- **Welcher Bootloader?** Führe `omarchy boot backend` aus. Wenn es `limine` sagt, musst du das Menü statt der folgenden Schritte verwenden, weil es deinen Computer zuerst zu systemd-boot verschiebt, dem Bootloader, den Secure Boot braucht. Das braucht zwei Neustarts und kann nicht rückgängig gemacht werden. Der Wechsel löscht deine älteren Snapshots, und Windows kann aus dem Boot-Menü fallen, stelle also sicher, dass das eigene Boot-Menü deines Computers Windows starten kann, bevor du beginnst.

### Secure Boot einschalten

1. Prüfe, ob dein Computer bereit ist.

   ```bash
   sudo omarchy boot secure --check
   ```

   Wenn es nichts ausgibt, bist du bereit. Wenn es ein Problem meldet, behebe es (siehe [Fehlerbehebung](#troubleshooting)) und führe die Prüfung erneut aus.

2. Wenn du Omarchy Secure Boot bereits eingerichtet und seine Schlüssel behalten hast oder deine Schlüssel mit `sbctl` verwaltest, springe zu Schritt 3. Wenn du dich auf andere benutzerdefinierte Secure-Boot-Schlüssel verlässt, halte hier an und sprich mit demjenigen, der diese Schlüssel verwaltet. Sie zu löschen kann ein anderes Betriebssystem am Booten hindern. Starte andernfalls mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu, lösche alle Secure-Boot-Schlüssel wie in der Tabelle unten gezeigt, speichere dann und beende.

3. Registriere zurück in Omarchy die Secure-Boot-Schlüssel:

   ```bash
   sudo omarchy boot secure enable
   ```

   Starte auf dem Snapdragon X2 HP OmniBook Ultra 14 mit `systemctl reboot --firmware-setup` direkt in die UEFI-Einstellungen neu und stelle **Secure Boot** auf **Enabled**, bevor du Omarchy bootest. Beim ersten Boot unmittelbar nach **Clear All Secure Boot Keys** kann die HP-Firmware neu registrierte Schlüssel einmal löschen (selbst wenn du UEFI direkt betrittst); falls UEFI weiterhin **Platform Key: Not Enrolled** zeigt, beende ohne zu speichern, registriere einmal mehr erneut und aktiviere dann **Secure Boot** in UEFI. Starte auf anderen Modellen normal neu.

4. Die meisten Computer schalten Secure Boot danach von selbst ein. Wenn deiner es nicht tut, schalte es in deinen UEFI-Einstellungen ein. Stelle auf ASUS-Boards auch **OS Type** auf **Windows UEFI Mode**.

   Stelle auf MSI-Boards, falls deine UEFI-Einstellungen eine Option **Secure Boot Preset** haben, sicher, dass sie auf **Maximum Security** steht, selbst wenn sich Secure Boot automatisch eingeschaltet hat. Tue dies, bevor du BitLocker wieder aufnimmst, falls du es ausgesetzt hast. Die Voreinstellung **Hardware/OS Compatibility** kann Boot-Komponenten erlauben, die Signaturprüfungen nicht bestehen.

5. Prüfe, dass es funktioniert. Jede Zeile sollte `PASS` sagen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Wenn du BitLocker ausgesetzt hast, boote in Windows und [schalte es wieder ein](#windows-and-bitlocker).

### Secure-Boot-Schlüssel löschen

Wähle die Option, die **alle** Schlüssel löscht. Wähle nicht **Restore Factory Keys**, **Reset All Keys** oder **Reset BIOS Defaults**. Die Menünamen variieren zwischen Modellen, also sieh im Handbuch deines Computers nach, wenn du sie nicht findest.

| Marke | Wo du es findest |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: Aktiviere **Custom Mode**, dann **Delete All Keys**. Lasse Custom Mode eingeschaltet. Stelle auf Modellen mit einem InsydeH2O-_Security_-Menü (etwa dem XPS 13 DX13260) **Secure Boot** auf **Enabled**, **Select Secure Mode** auf **Audit Mode**, aktiviere dann unter _Expert Key Management_ **Custom Mode** und stelle **Delete all Keys** auf **YES**; akzeptiere jeden beim Neustart gezeigten Bestätigungscode. Siehe [Fehlerbehebung](#troubleshooting). Wenn der Bildschirm danach beim Start auf einem Desktop mit einer Grafikkarte schwarz bleibt, stecke den Monitor stattdessen in die Hauptplatine. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Auf manchen Modellen löscht **Reset to Setup Mode** sie nicht alle. |
| **ASUS** | _Boot > Secure Boot_: Stelle **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: Stelle **Secure Boot Mode** auf **Custom**, schalte **Provision Factory Default Keys** aus, dann _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: Stelle **Secure Boot Mode** auf **Custom**, dann _Key Management > Reset to Setup Mode_. Antworte mit Nein, wenn es anbietet, **Reset without saving** zu tun. |
| **ASRock** | _Security > Secure Boot_: Stelle **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (oder _Boot Options_ auf dem OmniBook): **Clear All Secure Boot Keys**, bestätige dann, wenn du neu startest. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lasse **Enforce Secure Boot** eingeschaltet. |

### Windows und BitLocker

BitLocker ist Windows’ Festplattenverschlüsselung, und es kann seinen Wiederherstellungsschlüssel verlangen, wenn sich die Boot-Einrichtung ändert. Wenn du also auch Windows mit BitLocker verwendest, setze es aus, während du Secure Boot einrichtest. (Aussetzen reicht hier aus. Omarchy neben Windows zu installieren ist anders: Dafür muss BitLocker [vollständig ausgeschaltet](04-dual-boot-install.md#bitlocker) werden.)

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
3. Führe zurück in Omarchy aus:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Wenn du BitLocker ausgesetzt hast, boote in Windows und [schalte es wieder ein](#windows-and-bitlocker).

### Fehlerbehebung

| Problem | Lösung |
|---|---|
| Die Prüfung erwähnt DKMS-Module | DKMS-Module sind Treiber, die dein Computer selbst gebaut hat, und Secure Boot kann diese nicht laden. Entferne das von ihm genannte `-dkms`-Paket und seinen übrig gebliebenen Ordner in `/var/lib/dkms` oder ersetze es durch Omarchys signierte Version, etwa `linux-omarchy-nvidia-open` für `nvidia-open-dkms`. Führe für Xbox-Controller `omarchy install gaming xbox-controllers` aus. Signierte Treiber brauchen `linux-omarchy` als deinen einzigen Kernel und nicht von Updates zurückgehalten. |
| TPM 2.0 fehlt | Schalte **TPM 2.0** (Intel PTT oder AMD fTPM) in deinen UEFI-Einstellungen ein. Wenn es eine PCR-Bank-Einstellung gibt, wähle **SHA-256**. |
| IOMMU ist nicht verfügbar | Schalte **Intel VT-d** oder **AMD-Vi** in deinen UEFI-Einstellungen ein. |
| `iommu.passthrough=0 missing or overridden` | Führe `sudo omarchy boot rebuild` aus und starte neu. |
| Ein `immutable`-Schlüsselfehler während der Registrierung | Deine Firmware hat möglicherweise nur einen Schlüssel gelöscht. Wenn du mit neuen Schlüsseln einrichtest, verwende die Option, die **alle** Secure-Boot-Schlüssel löscht. |
| Die Einrichtung bittet dich immer wieder, die Schlüssel zu löschen, oder die UEFI bietet nur **Audit Mode** an | Lösche auf betroffener Dell-Firmware alle Secure-Boot-Schlüssel und wähle in UEFI **Audit Mode**. Stelle auf XPS 13 DX13260 InsydeH2O-Firmware (Registerkarte _Security_) **Secure Boot** auf **Enabled**, **Select Secure Mode** auf **Audit Mode**, stelle dann unter _Expert Key Management_ **Custom Mode** auf **Enabled** und **Delete all Keys** auf **YES** und akzeptiere den beim Neustart gezeigten Bestätigungscode. Die Durchsetzung von Secure Boot bleibt ausgeschaltet, solange die Firmware im Audit Mode ist. Boote Omarchy und öffne _Setup > Security > Secure Boot_. Wähle **Re-enroll Secure Boot keys**, falls angeboten, bestätige dann **Enable Secure Boot now?** und folge den Neustart-Anweisungen des Assistenten. |
| `SecureBoot=0` nach dem Neustart | Schalte **Secure Boot** in deinen UEFI-Einstellungen ein. Stelle auf ASUS-Boards auch **OS Type** auf **Windows UEFI Mode**. |
| Ein `extra signature`-Fehler | Ein anderes Werkzeug, etwa `sbctl sign`, hat Omarchys Boot-Dateien erneut signiert. Führe `sudo omarchy boot secure status` aus und verwende `sudo sbctl remove-file <path>` für jeden auf der `sbctl tracking`-Zeile aufgeführten Pfad. Wenn der Fehler den Kernel nennt, installiere ihn mit `sudo pacman -S linux-omarchy` neu. Wenn er den Loader nennt, führe `sudo pacman -S systemd-boot-omarchy-signed` aus. Führe dann `sudo omarchy boot rebuild` aus. Verwende `sbctl sign` nicht für Omarchys Dateien. |
| Werksreset oder Snapshot-Wiederherstellung weigert sich zu laufen | [Schalte Secure Boot zuerst aus](#turn-off-secure-boot). |
