# Sicherheit

Omarchy nimmt Sicherheit äußerst ernst. Dies soll ein Betriebssystem sein, mit dem du _echte Arbeit_ in der _echten Welt_ erledigen kannst, wo der Verlust eines Laptops nicht zu einem Sicherheitsnotfall führen darf. Sofort nach der Installation, ohne dass du irgendetwas einrichten musst:

- **Die aktuelle Omarchy-ISO verschlüsselt dein System und deine Dateien.** Sie verwendet LUKS, die Standard-Festplattenverschlüsselung unter Linux. Dein Festplattenpasswort schützt deine Dateien, falls dein Computer verloren geht oder gestohlen wird. Ältere Installationen wurden möglicherweise ohne Verschlüsselung eingerichtet.
- **Die Firewall ist eingeschaltet.** Der gesamte eingehende Datenverkehr wird blockiert, bis auf das wenige, was ein Heimnetzwerk braucht. Siehe [die Firewall](#the-firewall).
- **Sicherheitskorrekturen kommen schnell an.** Arch, die Distribution, auf der Omarchy aufbaut, ist eine Rolling-Release-Distribution, sodass eine Korrektur für jede Schwachstelle verfügbar ist, sobald sie paketiert wurde. Führe `omarchy update` aus, und du hast sie.
- **Deine Software kommt von einer kurzen Liste von Quellen.** Siehe [woher deine Software kommt](#where-your-software-comes-from).

Der Rest dieses Kapitels beschreibt, was du ändern kannst: deine Passwörter, wann der Rechner danach fragt, wie du einen Rechner weitergibst und Secure Boot. Informationen zur Anmeldung per Fingerabdruck und FIDO2 findest du unter [Hardware-Authentifizierung](38-hardware-authentication.md).

## Deine Passwörter ändern

Eine verschlüsselte Installation hat zwei Passwörter: eines entsperrt das Laufwerk beim Booten, das andere dient zur Anmeldung und für `sudo`. Die Einrichtung macht sie gleich, und _Update > Password_ im Omarchy-Menü (`Super + Space`) ändert beide gemeinsam, sodass sie gleich bleiben. Es fragt nach dem aktuellen Festplattenpasswort, dann nach dem neuen, ändert das der Festplatte und setzt dann dein Anmeldepasswort passend dazu.

- Auf einem Rechner ohne Festplattenverschlüsselung ändert es nur dein Anmeldepasswort.
- Wenn eine Änderung unterbrochen wird, führe _Update > Password_ erneut aus. Es fragt nach dem Passwort, das das Laufwerk jetzt entsperrt, schließt die Änderung ab und setzt dein Anmeldepasswort darauf.
- Um das Passwort eines anderen verschlüsselten Laufwerks zu ändern, führe `omarchy drive password` in einem Terminal aus.

## Passwortloses sudo

Manchmal willst du, dass `sudo` aufhört zu fragen, am häufigsten, wenn ein KI-Agent für dich eine lange Strecke Systemarbeit erledigt. _Setup > Security > Passwordless Sudo_ schaltet das ein, und es bleibt eingeschaltet, auch über Neustarts hinweg, bis du es ausschaltest. Die ganze Zeit sitzt ein rotes Warnsymbol neben den anderen Indikatoren in der oberen Leiste. Klicke es an oder führe den Befehl erneut aus, um passwortloses sudo auszuschalten. Von einem Terminal aus ist es `omarchy security passwordless sudo`.

Wenn der Befehl einen Autorisierungs- oder Bereinigungsfehler meldet, behebe ihn, bevor du es erneut versuchst: Ein Fehler bedeutet nicht, dass passwortloses sudo ausgeschaltet ist.

Sei dir bei dieser Sache im Klaren: Solange es eingeschaltet ist, kann alles, was als dein Benutzer läuft, alles als root tun, ohne gefragt zu werden. Das ist der ganze Sinn, und es ist auch das ganze Risiko.

## Passwortlose Anmeldung

Manche Rechner müssen starten, ohne dass jemand da ist, um das Festplattenpasswort einzutippen: ein Remote-Rechner, ein Heimserver oder einer, den du einem Agenten übergeben hast. _Setup > Security > Passwordless Login_ legt einen Schlüssel, der die Festplatte entsperrt, in das Boot-Image, sodass der Rechner direkt zu deinem Desktop bootet. Auch beim Aufwachen aus dem Ruhezustand fragt er nicht mehr nach deinem Passwort. Es bleibt eingeschaltet, mit einem roten Warnsymbol in der oberen Leiste, bis du auf dieses Symbol klickst oder es erneut ausführst, um es auszuschalten, was den Schlüssel von der Festplatte entfernt.

Solange es eingeschaltet ist, schützt die Verschlüsselung den Rechner nicht mehr gegen jemanden, der ihn an sich nimmt: Der Schlüssel reist mit ihm. Schalte es nur so lange ein, wie du es brauchst. (Informationen zu unbeaufsichtigten Installationen solcher Rechner findest du unter [unbeaufsichtigte Installationen](06-unattended-installs.md).)

## SSH-Schlüssel

Jeder Computer mit einem TPM, dem Sicherheitschip, der seit 2016 in den meisten Laptops eingebaut ist, kann einen eigenen SSH-Schlüssel haben, der an diesen Chip gebunden ist. Nichts Geheimes wird je zwischen deinen Computern kopiert, und der Verlust eines Laptops bedeutet, einen Schlüssel zu entfernen. Führe `omarchy security ssh key` aus, um den öffentlichen Schlüssel dieses Computers zu sehen. Beim ersten Mal erstellt es einen.

Der Schlüssel funktioniert ohne Passphrase oder Abfrage, und seine Datei ist auf jedem anderen Rechner nutzlos, sodass er nicht abgezogen und anderswo verwendet werden kann. Ein Programm, das als du auf diesem Computer läuft, kann ihn trotzdem verwenden, solange es läuft. TPM-Schlüssel sind ECDSA, nicht Ed25519, was GitHub und OpenSSH beide akzeptieren.

Ein Computer ohne TPM, wie ein Apple Silicon Mac, bekommt von Omarchy keinen Schlüssel. Bring deinen eigenen mit, mit einer Passphrase.

Um den Schlüssel zwischen deinen Computern zu verwenden, melde dich mit `gh auth login` an, damit Publish und Revoke im SSH-Menü angezeigt werden.

1. Wähle _Setup > Security > SSH > Publish SSH Key to GitHub_ auf jedem Computer aus oder führe `omarchy security ssh publish` aus. Es erstellt den Schlüssel, falls noch keiner vorhanden ist, kopiert ihn und öffnet GitHubs Seite zum Hinzufügen. Betitle ihn mit dem Namen des Computers, damit du sie unterscheiden kannst. Das ermöglicht dir auch `git push` über SSH.
2. Auf einem Computer, bei dem du dich anmelden willst, wähle _Setup > Security > SSH > Allow SSH Logins_ und wähle aus, deine Schlüssel von GitHub zu holen.
3. Wenn du einen Computer hinzufügst oder außer Betrieb nimmst, wähle _Setup > Security > SSH > Sync SSH Keys from GitHub_ (oder führe `omarchy security ssh sync` aus) auf denen, bei denen du dich anmeldest. Es fügt die seitdem veröffentlichten Schlüssel hinzu und entfernt die, die du von GitHub gelöscht hast. Schlüssel, die du von Hand hinzugefügt hast, bleiben unberührt. Jedes Konto ist an seine GitHub-Konto-ID gebunden, sodass sync sich weigert, falls jemand anderes jemals deinen Benutzernamen übernimmt, anstatt deren Schlüssel hereinzulassen. Nach Umbenennung deines eigenen Kontos synchronisiere den neuen Namen.

Um einen Computer außer Betrieb zu nehmen oder einen verlorenen abzutrennen, wähle _Setup > Security > SSH > Revoke SSH Key on GitHub_ (oder führe `omarchy security ssh revoke` aus). Es öffnet GitHubs Seite deiner Schlüssel und zeigt den Fingerabdruck dieses Computers, damit du den richtigen löschen kannst, dann synchronisiere wie in Schritt 3. Wenn du den letzten Schlüssel auf deinem GitHub-Konto löschst, weigert sich sync, anstatt dich auszusperren, also entferne seine `github:`-Zeile von Hand aus `~/.ssh/authorized_keys`.

Wenn jeder Schlüssel auf einem synchronisierten Konto bereits lokale SSH-Einschränkungen hat, zeichnet sync seine GitHub-Konto-ID in einem `# omarchy-ssh-sync`-Kommentar in `~/.ssh/authorized_keys` auf. Entferne diesen Kommentar, um die Synchronisierung zu stoppen, während du deine eingeschränkten Schlüssel behältst.

GitHub entfernt Schlüssel, die ein Jahr lang nicht mit ihm verwendet wurden. Ein Computer, der sich nur je bei deinen anderen Computern anmeldet, fällt auf diese Weise heraus, und die nächste Synchronisierung entfernt seinen Zugriff.

## SSH-Agent

Auf einem Computer mit einem TPM führt Omarchy sofort einen SSH-Agenten aus: den TPM-Agenten, der den Schlüssel dieses Computers hält. Andere Schlüssel, die du mit `ssh-add` hinzufügst, gehen weiter an OpenSSHs eigenen Agenten dahinter, sodass ein Agent beide bedient und du die Passphrase eines Schlüssels einmal pro Anmeldung eingibst.

Wenn du vorher den älteren gcr-Agenten eingerichtet hast, hat Omarchy ihn in Ruhe gelassen. Wähle _Setup > Security > SSH > Switch SSH to TPM_, um zu wechseln, melde dich dann ab und wieder an. Es erstellt den Schlüssel dieses Computers, und wenn `~/.ssh/config` ssh an gcr sendet, richtet es diese Zeile auf den TPM-Agenten und behält die alte Datei als `~/.ssh/config.bak`. Führe nach jeder Anmeldung `ssh-add path/to/private-key` aus, um einen Schlüssel zu entsperren, den gcr früher aus deinem Schlüsselbund entsperrt hat.

Wenn du 1Password für SSH verwendest, sendet seine `IdentityAgent`-Zeile in `~/.ssh/config` ssh an dem Schlüssel dieses Computers vorbei, und `omarchy security ssh key` sagt das. Entferne diese Zeile, um den TPM-Schlüssel zu verwenden, oder behalte beide: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` zeigt, wie du dem TPM-Agenten auch erlaubst, 1Passwords Schlüssel zu erreichen.

## Die Firewall

Die Firewall ist standardmäßig eingeschaltet und blockiert den gesamten eingehenden Datenverkehr, mit wenigen Ausnahmen:

| Erlaubt eingehend | Warum |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) Dateifreigabe |
| Multicast DNS (Port 5353) | Lässt Drucker und andere Geräte in deinem Netzwerk einander finden. Es kündigt dort auch den Namen deines Computers an. |
| Ping, DHCP und UPnP-Discovery | UFWs Standardfreigaben, einschließlich des Beziehens einer Adresse von deinem Router |
| DNS-Anfragen von Docker-Containern | Nur an der Docker-Bridge-Adresse (172.17.0.1), dem eigenen Resolver des Computers, aus den privaten Adressbereichen akzeptiert, die Docker seinen Containern gibt |

Zwei weitere Dinge sind abgeriegelt, bei denen du vielleicht erwartest, dass sie offen sind:

- **SSH ist ausgeschaltet**, bis du es über _Setup > Security > SSH > Allow SSH Logins_ einschaltest, was deinen SSH-Schlüssel autorisiert, Passwort-Anmeldungen ausschaltet und erst dann Port 22 öffnet (ratenbegrenzt gegen Brute-Force). _Stop SSH Logins_ im selben Menü schaltet es wieder aus.
- **Docker kann nicht versehentlich Ports zur Welt öffnen.** Omarchy verwendet das [ufw-docker](https://github.com/chaifeng/ufw-docker)-Setup, um zu verhindern, dass deine Container offengelegt werden.

## Woher deine Software kommt

Standardmäßig verlässt sich Omarchy nur auf Pakete aus Archs eigenen core/extra/multilib-Repositories (auf ARM-Rechnern denen von Arch Linux ARM) und seinem eigenen Omarchy Package Repository. Du kannst Software aus dem AUR installieren, aber die Basisinstallation tut es nicht. Nur wenige optionale Installationen, wie die Drittanbieter-Browser, beziehen aus dem AUR.

Omarchys Distributionsinfrastruktur (die ISOs, die Omarchy-Pakete, der Arch-Mirror) wird auf Cloudflares CDN gehostet, hinter seinem DDoS-Schutz, was sie verfügbar hält. Alles ist signiert, siehe [Signaturschlüssel](#signing-keys).

## Einen Rechner weitergeben, den du bereits verwendet hast

Wenn du deinen Rechner an jemand anderen übergibst, musst du ihn nicht neu installieren. Führe _Remove > Factory Reset_ im Omarchy-Menü aus, tippe `reset` zur Bestätigung, gib dein Festplattenverschlüsselungspasswort ein, falls gefragt, und starte neu.

Das löscht jedes Benutzerkonto und alles in `/home`, wirft alle Pakete und Systemänderungen weg, die du seit der Installation gemacht hast, und löscht die Identität des Rechners: Netzwerkverbindungen, Host-Schlüssel und alles. Was wieder hochfährt, ist der Einrichtungsassistent vom ersten Boot, bereit für seinen neuen Besitzer, seinen eigenen Namen und ein Passwort einzugeben, das auch das Laufwerk entsperrt, falls es verschlüsselt ist.

Drei Dinge, die du vorher wissen solltest:

- Es funktioniert, indem es den Baseline-[Snapshot](48-system-snapshots.md) wiederherstellt, den das Installationsprogramm aufnimmt, sodass es nur auf Rechnern verfügbar ist, die von der Omarchy-ISO installiert wurden.
- Factory Reset ist kein sicheres Löschen. Auf einem unverschlüsselten Laufwerk löscht es deine Dateien, und auf einem verschlüsselten ändert es das Passwort, ohne das, was dort war, neu zu verschlüsseln. Wenn die Daten sensibel waren, verwende das Secure-Erase-Verfahren des Laufwerkherstellers, bevor du neu installierst und den Rechner weitergibst.
- Wenn du Secure Boot eingeschaltet hast, [schalte es aus](#turn-off-secure-boot), bevor du zurücksetzt. Ein Rechner, der für Secure Boot zu systemd-boot gewechselt wurde, geht zurück zu seinem ursprünglichen Bootloader, sodass sein nächster Besitzer Secure Boot von Anfang an einrichtet.

## Signaturschlüssel

Jedes Omarchy-ISO und -Paket ist signiert, sodass du prüfen kannst, dass das, was du heruntergeladen hast, das ist, was Omarchy veröffentlicht hat. Der öffentliche Schlüssel für alle ISO-Signaturen und Pakete des Omarchy-Repos ist `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([bei openpgp.org verifizieren](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Das Paket `omarchy/omarchy-keyring` enthält ihn ebenfalls und ist der Weg, wie jede zukünftige Schlüsseländerung deinen Rechner erreicht.

Du findest die Signatur für jede ISO-Version, indem du `.sig` zu ihrer URL hinzufügst, wie `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` oder `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Die ISOs der China-Edition beginnen stattdessen mit `omarchy-cn`, wie `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot lässt deinen Computer prüfen, dass der Bootloader (das kleine Programm, das Omarchy startet) und der Kernel signiert sind, bevor er sie startet, sodass nichts Manipuliertes beim Booten laden kann. Du brauchst es nicht für den Alltagsgebrauch, aber manche Spiele tun es, wie [Fortnite](23-gaming.md#fortnite).

Es funktioniert auf den meisten Intel- und AMD-PCs und auf UEFI-ARM64-Rechnern mit TPM 2.0, ARM SMMU und dem signierten ARM64-Kernel (`linux-omarchy-efi-signed`, wie unterstützten Snapdragon-Laptops). Es ist nicht verfügbar auf Macs, dem Raspberry Pi, dem Steam Deck, dem HP ZBook Ultra G3a 16 oder ARM-Rechnern ohne TPM 2.0 oder UEFI-Secure-Boot-Schlüsselverwaltung. Das ZBook braucht einen Sleep-Workaround, der mit Secure Boot kollidiert.

Der einfachste Weg, es einzurichten, ist _Setup > Security > Secure Boot_ im Omarchy-Menü (`Super + Space`), das dich durch die Einrichtung führt und sich nach jedem Neustart wieder öffnet. Wenn dieser Menüpunkt nicht da ist, ist Secure Boot auf dieser Installation nicht verfügbar. Die folgenden Schritte sind dasselbe von Hand gemacht. Auf MSI-Boards prüfe auch das Firmware-Preset in Schritt 4 von [Secure Boot einschalten](#turn-on-secure-boot).

Mehrere Schritte passieren in deinen UEFI-Einstellungen, dem Firmware-Einrichtungsbildschirm, der früher BIOS genannt wurde. `systemctl reboot --firmware-setup` startet direkt dorthin neu.

### Bevor du beginnst

Wisse, was du aufgibst:

- Hibernation funktioniert nicht, solange Secure Boot eingeschaltet ist.
- Manche älteren Snapshots können nicht wiederhergestellt werden.

Dann prüfe jedes davon:

- **Windows mit BitLocker?** [Setze BitLocker aus](#windows-and-bitlocker), bevor du irgendetwas in deinen UEFI-Einstellungen änderst.
- **Auf dem neuesten Stand?** Führe `omarchy update` aus und starte neu, falls es dich dazu auffordert.
- **TPM 2.0 und IOMMU eingeschaltet?** Schalte in deinen UEFI-Einstellungen **TPM 2.0**, den Sicherheitschip in deinem Computer (oft Intel PTT oder AMD fTPM genannt), und **IOMMU** ein, was einzäunt, was Geräte im Speicher erreichen können (Intel VT-d oder AMD-Vi).
- **Kannst du die Secure-Boot-Schlüssel löschen?** Deine UEFI-Einstellungen müssen dich lassen. Manche Laptops, wie viele Razer Blades, tun es nicht und können Secure Boot noch nicht verwenden.
- **Noch auf Limine mit einer MBR-Festplatte?** Bevor Omarchy für Secure Boot zu systemd-boot wechseln kann, muss die Festplatte, die deine EFI-Systempartition enthält, GPT verwenden. Der Wechsel stoppt, bevor er Änderungen macht, wenn er MBR (`dos`) findet.
- **Welcher Bootloader?** Führe `omarchy boot backend` aus. Wenn es `limine` sagt, musst du das Menü statt der folgenden Schritte verwenden, weil es deinen Computer zuerst zu systemd-boot bewegt, dem Bootloader, den Secure Boot braucht. Das braucht zwei Neustarts und kann nicht rückgängig gemacht werden. Der Wechsel löscht deine älteren Snapshots, und Windows kann vom Boot-Menü fallen, also stelle sicher, dass das eigene Boot-Menü deines Computers Windows starten kann, bevor du beginnst.

### Secure Boot einschalten

1. Prüfe, ob dein Computer bereit ist.

   ```bash
   sudo omarchy boot secure --check
   ```

   Wenn es nichts ausgibt, bist du bereit. Wenn es ein Problem meldet, behebe es (siehe [Fehlerbehebung](#troubleshooting)) und führe die Prüfung erneut aus.

2. Wenn du Omarchy Secure Boot bereits eingerichtet und seine Schlüssel behalten hast oder deine Schlüssel mit `sbctl` verwaltest, springe zu Schritt 3. Wenn du auf andere benutzerdefinierte Secure-Boot-Schlüssel angewiesen bist, halte hier an und sprich mit demjenigen, der diese Schlüssel verwaltet. Sie zu löschen kann ein anderes Betriebssystem am Booten hindern. Starte andernfalls mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu, lösche alle Secure-Boot-Schlüssel wie in der Tabelle unten gezeigt, speichere dann und verlasse.

3. Zurück in Omarchy, trage die Secure-Boot-Schlüssel ein:

   ```bash
   sudo omarchy boot secure enable
   ```

   Auf dem Snapdragon X2 HP OmniBook Ultra 14 starte mit `systemctl reboot --firmware-setup` direkt in die UEFI-Einstellungen neu und setze **Secure Boot** auf **Enabled**, bevor du Omarchy bootest. Beim ersten Boot unmittelbar nach **Clear All Secure Boot Keys** kann HP-Firmware neu eingetragene Schlüssel einmal löschen (selbst bei direktem Betreten des UEFI); wenn das UEFI immer noch **Platform Key: Not Enrolled** zeigt, verlasse ohne zu speichern, trage noch einmal ein und aktiviere dann **Secure Boot** im UEFI. Auf anderen Modellen starte normal neu.

4. Die meisten Computer schalten Secure Boot nach diesem Schritt von selbst ein. Wenn deiner es nicht tut, schalte es in deinen UEFI-Einstellungen ein. Setze auf ASUS-Boards auch **OS Type** auf **Windows UEFI Mode**.

   Auf MSI-Boards stelle sicher, falls deine UEFI-Einstellungen eine Option **Secure Boot Preset** haben, dass sie auf **Maximum Security** gesetzt ist, selbst wenn Secure Boot automatisch eingeschaltet wurde. Tu dies, bevor du BitLocker wieder aufnimmst, falls du es ausgesetzt hast. Das Preset **Hardware/OS Compatibility** kann Boot-Komponenten erlauben, die Signaturprüfungen nicht bestehen.

5. Prüfe, dass es funktioniert. Jede Zeile sollte `PASS` sagen:

   ```bash
   sudo omarchy boot secure status
   ```

6. Wenn du BitLocker ausgesetzt hast, boote in Windows und [schalte es wieder ein](#windows-and-bitlocker).

### Secure-Boot-Schlüssel löschen

Wähle die Option, die **alle** Schlüssel löscht. Wähle nicht **Restore Factory Keys**, **Reset All Keys** oder **Reset BIOS Defaults**. Menünamen variieren zwischen Modellen, also sieh im Handbuch deines Computers nach, falls du es nicht finden kannst.

| Marke | Wo du es findest |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: Aktiviere **Custom Mode**, dann **Delete All Keys**. Lasse Custom Mode eingeschaltet. Auf Modellen mit einem InsydeH2O-_Security_-Menü (wie dem XPS 13 DX13260) setze **Secure Boot** auf **Enabled**, **Select Secure Mode** auf **Audit Mode**, dann aktiviere unter _Expert Key Management_ **Custom Mode** und setze **Delete all Keys** auf **YES**; akzeptiere jeden Bestätigungscode, der beim Neustart gezeigt wird. Siehe [Fehlerbehebung](#troubleshooting). Wenn der Bildschirm danach beim Start auf einem Desktop mit Grafikkarte schwarz bleibt, stecke den Monitor stattdessen ans Motherboard. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Auf manchen Modellen löscht **Reset to Setup Mode** sie nicht alle. |
| **ASUS** | _Boot > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, schalte **Provision Factory Default Keys** aus, dann _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Reset to Setup Mode_. Antworte mit Nein, falls es anbietet, **Reset without saving** zu tun. |
| **ASRock** | _Security > Secure Boot_: Setze **Secure Boot Mode** auf **Custom**, dann _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (oder _Boot Options_ auf OmniBook): **Clear All Secure Boot Keys**, dann bestätige, wenn du neu startest. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lasse **Enforce Secure Boot** eingeschaltet. |

### Windows und BitLocker

BitLocker ist Windows' Festplattenverschlüsselung und kann seinen Wiederherstellungsschlüssel verlangen, wenn sich die Boot-Einrichtung ändert. Also wenn du auch Windows mit BitLocker verwendest, setze es aus, während du Secure Boot einrichtest. (Aussetzen reicht hier aus. Omarchy neben Windows zu installieren ist anders: Dafür muss BitLocker [vollständig ausgeschaltet werden](04-dual-boot-install.md#bitlocker).)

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
2. Starte mit `systemctl reboot --firmware-setup` in deine UEFI-Einstellungen neu und setze **Secure Boot** auf **Disabled**.
3. Zurück in Omarchy, führe aus:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Wenn du BitLocker ausgesetzt hast, boote in Windows und [schalte es wieder ein](#windows-and-bitlocker).

### Fehlerbehebung

| Problem | Lösung |
|---|---|
| Das Prüfen erwähnt DKMS-Module | DKMS-Module sind Treiber, die dein Computer selbst gebaut hat, und Secure Boot kann diese nicht laden. Entferne das `-dkms`-Paket, das es nennt, und seinen übrig gebliebenen Ordner in `/var/lib/dkms`, oder ersetze es durch Omarchys signierte Version, wie `linux-omarchy-nvidia-open` für `nvidia-open-dkms`. Für Xbox-Controller führe `omarchy install gaming xbox-controllers` aus. Signierte Treiber brauchen `linux-omarchy` als deinen einzigen Kernel und dass er nicht von Updates zurückgehalten wird. |
| TPM 2.0 fehlt | Schalte **TPM 2.0** (Intel PTT oder AMD fTPM) in deinen UEFI-Einstellungen ein. Wenn es eine PCR-Bank-Einstellung gibt, wähle **SHA-256**. |
| IOMMU ist nicht verfügbar | Schalte **Intel VT-d** oder **AMD-Vi** in deinen UEFI-Einstellungen ein. |
| `iommu.passthrough=0 missing or overridden` | Führe `sudo omarchy boot rebuild` aus und starte neu. |
| Ein `immutable`-Schlüsselfehler während der Eintragung | Deine Firmware hat möglicherweise nur einen Schlüssel gelöscht. Wenn du mit neuen Schlüsseln einrichtest, verwende die Option, die **alle** Secure-Boot-Schlüssel löscht. |
| Die Einrichtung bittet dich immer wieder, die Schlüssel zu löschen, oder das UEFI bietet nur **Audit Mode** an | Lösche auf betroffener Dell-Firmware alle Secure-Boot-Schlüssel und wähle **Audit Mode** im UEFI. Setze auf XPS 13 DX13260 InsydeH2O-Firmware (Registerkarte _Security_) **Secure Boot** auf **Enabled**, **Select Secure Mode** auf **Audit Mode**, dann unter _Expert Key Management_ **Custom Mode** auf **Enabled** und **Delete all Keys** auf **YES**, und akzeptiere den Bestätigungscode, der beim Neustart gezeigt wird. Die Durchsetzung von Secure Boot bleibt aus, solange die Firmware im Audit Mode ist. Boote Omarchy und öffne _Setup > Security > Secure Boot_. Wähle **Re-enroll Secure Boot keys**, falls angeboten, bestätige dann **Enable Secure Boot now?** und folge den Neustart-Anweisungen des Assistenten. |
| `SecureBoot=0` nach dem Neustart | Schalte **Secure Boot** in deinen UEFI-Einstellungen ein. Setze auf ASUS-Boards auch **OS Type** auf **Windows UEFI Mode**. |
| Ein `extra signature`-Fehler | Ein anderes Werkzeug, wie `sbctl sign`, hat Omarchys Boot-Dateien erneut signiert. Führe `sudo omarchy boot secure status` aus und verwende `sudo sbctl remove-file <path>` für jeden Pfad, der auf der `sbctl tracking`-Zeile aufgeführt ist. Wenn der Fehler den Kernel nennt, installiere ihn mit `sudo pacman -S linux-omarchy` neu. Wenn er den Loader nennt, führe `sudo pacman -S systemd-boot-omarchy-signed` aus. Führe dann `sudo omarchy boot rebuild` aus. Verwende `sbctl sign` nicht auf Omarchys Dateien. |
| Factory Reset oder Snapshot-Wiederherstellung weigert sich zu laufen | [Schalte Secure Boot zuerst aus](#turn-off-secure-boot). |
