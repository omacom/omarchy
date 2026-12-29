# Unbeaufsichtigte Installationen

Die Omarchy-ISO kann sich selbst installieren, ohne dass jemand an der Tastatur sitzt. Wenn das Installationsprogramm ein zweites Laufwerk mit der Bezeichnung `cidata` findet, das seine Konfigurationsdateien enthält, kopiert es sie herunter, überspringt den Einrichtungsassistenten komplett und startet von selbst neu in das fertige System. Kein spezielles ISO-Image, kein zusätzlicher Eintrag im Boot-Menü — ist kein solches Laufwerk angeschlossen, ändert sich nichts und du bekommst den normalen Assistenten.

Damit eignet sich Omarchy hervorragend als Basis-Image für Wegwerf-Entwicklungsumgebungen: Erstelle eine VM in Proxmox oder mit Packer, starte sie, tippe das Festplattenpasswort ein, sobald sie neu startet, und melde dich per SSH an. `cidata` ist die cloud-init-Bezeichnung `NoCloud`, also wissen alle gängigen Virtualisierungswerkzeuge bereits, wie sie ein solches Laufwerk anhängen.

## Die Konfigurationsdateien

Die Dateien sind genau das, was der eigene Assistent des Installationsprogramms schreibt, also ist der einfachste Weg zu einem Startsatz, eine interaktive Installation durchzuführen (zum Beispiel in einer VM) und zu kopieren, was sie nach `/root` geschrieben hat:

| File | Required | Purpose |
|------|----------|---------|
| `user_configuration.json` | Yes | Disk, hostname, timezone, keyboard |
| `user_credentials.json` | Yes | Username and password hash, and the LUKS passphrase |
| `authorized_keys` | No | SSH public keys, one per line |
| `tailscale_authkey` | No | Tailscale auth key for joining your tailnet on first boot |

Erzeuge den Passwort-Hash für `user_credentials.json` mit `openssl passwd -6 "yourpassword"`.

Name und E-Mail für Git-Commits sind nicht Teil der Installation. Lege sie fest, sobald die Maschine läuft, zum Beispiel per SSH, mit `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Du kannst auch eine leere Datei namens `defer-provisioning` anstelle von `user_credentials.json` ablegen. Das führt dieselbe [Installation zur Vorbereitung für einen anderen Besitzer](02-getting-started.md) aus, die du auch interaktiv auslösen kannst: Die Maschine wird ohne persönliche Daten installiert, und wer sie zuerst startet, wählt seine Tastatur und erstellt seinen Benutzer. Das ist der Modus für Imaging-Arbeitsplätze, bei denen das Laufwerk überhaupt keine Zugangsdaten von irgendwem enthalten sollte.

## SSH-Zugriff

Wenn `authorized_keys` vorhanden ist, richtet die Installation die Schlüssel als `~/.ssh/authorized_keys` des Benutzers ein, aktiviert `sshd` und öffnet die Firewall dafür. (Eine Standardinstallation von Omarchy liefert openssh mit deaktiviertem Dienst und geschlossenem Port, eine unbeaufsichtigte Maschine wäre sonst unerreichbar.) Die Installation fügt nur deine Schlüssel hinzu — sie lockert keine der anderen Authentifizierungseinstellungen des SSH-Daemons.

Wenn `tailscale_authkey` vorhanden ist, tritt die Maschine stattdessen beim ersten Start deinem Tailnet bei: Tailscale wird aus den mitgelieferten Paketen der ISO installiert, die Firewall erlaubt die Tailnet-Schnittstelle, und ein Hintergrundjob führt den Beitritt aus, sobald die Maschine tatsächlich Netzwerk hat, und wiederholt ihn, bis er erfolgreich ist. Verwende einen wiederverwendbaren, vorautorisierten Schlüssel, damit ein Laufwerks-Image für viele Maschinen dienen kann.

## Das cidata-Laufwerk erstellen

Jedes Dateisystem mit der richtigen Bezeichnung funktioniert. Eine winzige ISO ist der einfache Weg:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Hänge sie dann neben der Omarchy-ISO an die VM an. Hier ist ein vollständiges Proxmox-Beispiel:

```bash
qm create 101 --name my-omarchy \
  --bios ovmf --machine q35 --cpu host --cores 4 --memory 8192 \
  --ostype l26 --scsihw virtio-scsi-single \
  --efidisk0 local-lvm:0,efitype=4m,pre-enrolled-keys=0 \
  --scsi0 local-lvm:40,discard=on,iothread=1 \
  --net0 virtio,bridge=vmbr0 --vga virtio --serial0 socket \
  --ide2 local:iso/omarchy.iso,media=cdrom \
  --ide3 local:iso/cidata.iso,media=cdrom \
  --boot order='scsi0;ide2'

qm start 101
```

Die Boot-Reihenfolge listet die Festplatte absichtlich zuerst: Die leere Festplatte fällt beim ersten Start auf die ISO durch, und danach startet das installierte System immer von der Festplatte.

## Zwei Einschränkungen

Jede Installation ist verschlüsselt, also sind unbeaufsichtigte Installationen nicht völlig unbeaufsichtigt — jemand muss bei jedem Start trotzdem die LUKS-Passphrase eintippen. Eine Maschine, die ohne Anwesenheit von irgendwem starten muss, kann nach ihrem ersten Start [Passwortloses Anmelden](48-security.md#passwordless-login) einschalten. Mit `defer-provisioning` entsperrt sich der erste Start selbst für die Einrichtung, und das dort gewählte Passwort entsperrt das Laufwerk von da an.

Die Passphrase steht auf der obersten Ebene von `user_credentials.json` als `encryption_password` — archinstall liest sie dort, nicht aus dem Block `disk_encryption` in `user_configuration.json` — behandle das cidata-Laufwerk also wie das Geheimnis, das es ist. Ohne die Passphrase hält die Installation an, bevor sie eine Festplatte anrührt, es sei denn, die Bereitstellung ist aufgeschoben.
