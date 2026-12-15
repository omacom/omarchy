# Unbeaufsichtigte Installationen

Dieses Kapitel ist für Leute, die Omarchy auf vielen Maschinen oder virtuellen Maschinen (VMs) installieren und nicht jedes Mal die Fragen des Installers beantworten wollen. Wenn du deinen eigenen Computer installierst, kannst du es überspringen.

Die Omarchy-ISO kann sich selbst installieren, ohne dass jemand an der Tastatur sitzt. Du gibst ihr ihre Antworten als ein paar Dateien auf einem kleinen zweiten Laufwerk. Wenn der Installer ein zweites Laufwerk mit der Bezeichnung `cidata` findet, das diese Dateien enthält, kopiert er sie herunter, überspringt den Einrichtungsassistenten vollständig und startet von selbst neu in das fertige System. Es gibt keinen speziellen ISO-Build und keinen zusätzlichen Eintrag im Bootmenü: Ist kein solches Laufwerk angeschlossen, ändert sich nichts und du bekommst den normalen Assistenten.

Damit eignet sich Omarchy hervorragend als Basis-Image für wegwerfbare Entwicklungsumgebungen: Erstelle eine VM in Proxmox oder mit Packer, starte sie, tippe nach dem Neustart einmal das Festplattenpasswort ein, logge dich per SSH ein. Die Bezeichnung `cidata` ist keine Erfindung von Omarchy. Es ist die, die cloud-init, das Standardwerkzeug zur Konfiguration von Cloud-Maschinen, für seine `NoCloud`-Laufwerke verwendet, sodass alle gängigen Virtualisierungswerkzeuge bereits wissen, wie sie ein solches Laufwerk anschließen.

## Die Konfigurationsdateien

Die Dateien sind genau das, was der eigene Assistent des Installers schreibt, sodass der einfachste Weg zu einem Ausgangssatz darin besteht, eine interaktive Installation durchzuführen (etwa in einer VM) und zu kopieren, was sie nach `/root` geschrieben hat:

| Datei | Erforderlich | Zweck |
|------|----------|---------|
| `user_configuration.json` | Ja | Festplatte, Hostname, Zeitzone, Tastatur |
| `user_credentials.json` | Ja | Benutzername und Passwort-Hash sowie das Passwort für die Festplattenverschlüsselung |
| `authorized_keys` | Nein | Öffentliche SSH-Schlüssel, einer pro Zeile |
| `tailscale_authkey` | Nein | Tailscale-Authentifizierungsschlüssel, um beim ersten Start deinem Tailnet (deinem privaten Tailscale-Netzwerk) beizutreten |

Ein paar Details zum Ausfüllen:

- Erzeuge den Passwort-Hash für `user_credentials.json` mit `openssl passwd -6 "yourpassword"`.
- Das Passwort für die Festplattenverschlüsselung steht auf der obersten Ebene von `user_credentials.json` als `encryption_password`. Dort liest der Installer es aus, nicht aus dem Block `disk_encryption` in `user_configuration.json`. Ohne es stoppt die Installation, sofern die Bereitstellung nicht zurückgestellt wird, bevor sie eine Festplatte anrührt.
- Der Name und die E-Mail-Adresse für Git-Commits sind nicht Teil der Installation. Lege sie fest, sobald die Maschine läuft, zum Beispiel über SSH, mit `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Weil es das Festplattenpasswort enthält, behandle das cidata-Laufwerk wie das Geheimnis, das es ist.

### Installation noch ohne Besitzer

Du kannst anstelle von `user_credentials.json` auch eine leere Datei namens `defer-provisioning` hineinlegen. Das führt dieselbe [Installation zur Vorbereitung für einen anderen Besitzer](02-getting-started.md) aus, die du auch interaktiv auslösen kannst: Die Maschine wird ohne persönliche Angaben installiert, und wer sie zuerst startet, wählt seine Tastatur und erstellt seinen Benutzer. Das ist der Modus für Imaging-Rigs, bei denen das Laufwerk überhaupt keine Zugangsdaten von irgendjemandem enthalten sollte.

## SSH-Zugriff

Wenn `authorized_keys` vorhanden ist, richtet die Installation die Schlüssel als `~/.ssh/authorized_keys` des Benutzers ein, aktiviert `sshd` (den Dienst, der SSH-Anmeldungen annimmt) und öffnet dafür die Firewall. Eine standardmäßige Omarchy-Installation wird mit deaktiviertem Dienst und geschlossenem Port ausgeliefert, sodass eine unbeaufsichtigte Maschine sonst unerreichbar wäre. Die Installation fügt nur deine Schlüssel hinzu. Sie lockert keine der anderen Authentifizierungseinstellungen des SSH-Daemons.

Wenn stattdessen `tailscale_authkey` vorhanden ist, tritt die Maschine beim ersten Start deinem Tailnet bei: Tailscale wird aus den mitgelieferten Paketen der ISO installiert, die Firewall lässt die Tailnet-Schnittstelle zu, und ein Hintergrundjob führt den Beitritt aus, sobald die Maschine tatsächlich Netzwerk hat, und wiederholt ihn, bis er gelingt. Verwende einen wiederverwendbaren, vorab autorisierten Schlüssel, damit ein einziges Laufwerks-Image viele Maschinen bedienen kann.

## Das cidata-Laufwerk erstellen

Jedes Dateisystem mit der richtigen Bezeichnung funktioniert. Eine winzige ISO ist der einfache Weg:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Schließe sie dann neben der Omarchy-ISO an die VM an. Hier ist ein vollständiges Proxmox-Beispiel:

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

Die Bootreihenfolge führt die Festplatte absichtlich zuerst auf: Die leere Festplatte fällt beim ersten Start auf die ISO durch, und das installierte System startet danach für immer von der Festplatte.

## Das Festplattenpasswort beim Booten

Jede Installation ist verschlüsselt, sodass unbeaufsichtigte Installationen nicht vollständig unbeaufsichtigt sind: Jemand muss bei jedem Start immer noch das Festplattenpasswort eintippen.

- Eine Maschine, die ohne Anwesenheit von irgendjemandem starten muss, kann nach ihrem ersten Start die [Anmeldung ohne Passwort](49-security.md#passwordless-login) einschalten.
- Mit `defer-provisioning` entsperrt sich der erste Start selbst für die Einrichtung, und das dort gewählte Passwort entsperrt das Laufwerk von da an.
