# Erste Schritte

Omarchy wird mit einem ISO installiert. Du kannst zwischen einer Installation auf dem gesamten Laufwerk, die das komplette Laufwerk übernimmt, und einer Installation im freien Speicherplatz wählen, die Omarchy in den nicht zugeordneten Speicherplatz auf einem Laufwerk legt — so richtest du ein Dual-Boot-System neben Windows oder einem anderen OS ein (siehe [Dual-Boot-Installation](50-dual-boot-install.md) — beachte, dass du dafür zuerst BitLocker in Windows deaktivieren musst). In beiden Fällen sieht die Installation standardmäßig eine vollständige Verschlüsselung vor, und die Option für das gesamte Laufwerk löscht das ausgewählte Laufwerk, also erstelle unbedingt ein Backup, bevor du ein vorhandenes Laufwerk verwendest!

Auf einem Apple Silicon Mac installierst du stattdessen von macOS aus, ohne ISO oder USB-Stick. Siehe [Omarchy für Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Lade das Omarchy ISO herunter](https://omarchy.org/), bringe es auf einen USB-Stick (verwende [Rufus](https://rufus.ie/) unter Windows, [balenaEtcher](https://etcher.balena.io/) auf dem Mac oder [caligula](https://github.com/ifd3f/caligula) unter Linux) und boote vom Stick.

_Du musst Secure Boot und/oder TPM im BIOS deaktivieren. Du musst diese Dinge deaktivieren, um Omarchy installieren zu können. Das sind Microsoft-Sicherheitssysteme, die für Windows und Microsoft-nahe Linux-Distributionen gedacht sind._

Beantworte dann die Konfigurationsfragen und bestätige sie wie folgt:

 ![install-config](images/install-config.webp)

Wähle dann ein Laufwerk für deine Installation aus, lehne dich zurück und sieh dir die Installationsshow an. Auf den schnellsten modernen Rechnern kann das in unter einer Minute erledigt sein, aber selbst auf einem älteren Computer sollte es nicht mehr als 5 Minuten dauern.

 ![install-done](images/install-done.webp)

Jetzt bist du bereit für Omarchy!

### Verwende eine kabelgebundene oder 2.4ghz-Tastatur!

Die Verschlüsselung des gesamten Laufwerks wird es dir nicht erlauben, das Passwort beim Start über eine Bluetooth-Tastatur einzugeben. Genau wie du auf einem PC keine Bluetooth-Tastatur verwenden kannst, um ins BIOS zu gelangen. Du brauchst eine Tastatur, die entweder einen 2.4ghz-Dongle verwendet oder ein Kabel (was für die Latenz ohnehin viel angenehmer ist!). Ich persönlich liebe die [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installation für einen anderen Eigentümer

Wenn du einen Rechner für jemand anderen einrichtest — ein Familienmitglied, einen neuen Mitarbeiter, einen Käufer — solltest du die persönlichen Fragen nicht in deren Namen beantworten. Drücke auf dem allerersten Bildschirm des Installers (der Tastaturauswahl) `Ctrl + C`, und Omarchy wird stattdessen anbieten, den Rechner für einen anderen Eigentümer vorzubereiten. Das System wird sofort installiert, aber die gesamte persönliche Einrichtung — Tastaturlayout, Benutzername, Passwort — wird aufgeschoben, bis der Rechner zum ersten Mal bootet. Das Laufwerk ist weiterhin standardmäßig verschlüsselt, und das Passwort, das der neue Eigentümer bei diesem ersten Boot wählt, wird auch zum Verschlüsselungspasswort. (Ein Rechner, den du bereits benutzt hast, kann auch ohne Neuinstallation übergeben werden — siehe [den Rechner zurücksetzen](48-security.md).)

### Unbeaufsichtigte Installationen

Das ISO kann auch völlig eigenständig installieren — ohne Tastatur, ohne Assistenten — wenn ihm seine Konfiguration auf einem zweiten Laufwerk übergeben wird. So behandelst du Omarchy als Basis-Image für VMs und Rechnerflotten. Siehe [unbeaufsichtigte Installationen](51-unattended-installs.md).

### Verschlüsselung

Omarchy wird immer mit Verschlüsselung installiert. Das ist die sichere, verantwortungsvolle Entscheidung für jeden Computer, der möglicherweise verloren gehen oder gestohlen werden kann. Du willst nicht, dass jemand mit Zugriff auf deine Hardware an deine Daten gelangen kann!

Für einen Rechner, der booten muss, ohne dass jemand da ist, um das Festplattenpasswort einzugeben, wie ein entfernter Rechner oder einer, den du einem Agenten übergeben hast, aktiviere stattdessen die [Anmeldung ohne Passwort](48-security.md#passwordless-login).

### Sprache

Omarchy spricht 50 Sprachen — dieselbe Auswahl wie omarchy.org — und Englisch ist die Standardeinstellung. Um zu wechseln, öffne das Omarchy-Menü und gehe zu _Setup > Region > Language_, oder führe in einem Terminal `omarchy language <code>` aus (`omarchy language list` zeigt die Codes). Das Menü, der Desktop und Omarchys eigene Benachrichtigungen wechseln sofort die Sprache, und jede Anwendung, die du danach öffnest, zieht nach. Apps, die bereits geöffnet waren, wechseln, sobald du sie neu startest.

Um die Sprache zu behalten, aber Daten, Zeiten, Zahlen, Geld, Einheiten und Papierformate so zu schreiben, wie es eine andere Region tut (etwa Englisch mit europäischen Daten und einer 24-Stunden-Uhr), wähle eine Region unter _Setup > Region > Formats_, wo jede Auswahl ein Beispiel zeigt, oder führe `omarchy region formats <code>` aus (`omarchy region formats list` zeigt die Codes). _Same as language_ führt zurück zu den eigenen Formaten der Sprache. Wie ein Sprachwechsel erreicht dies die Apps, die du danach öffnest.

Omarchy gibt es in zwei Editionen. Die China-Edition hat Omarchys China-Mirrors und Apps, die in Festlandchina anstelle der blockierten Apps funktionieren, samt ihren Hotkeys; die globale Edition ist alles andere. Der Installer wählt die China-Edition anhand einer Zeitzone in Festlandchina. Um zu wechseln, wähle _China_ oder _Global_ unter _Setup > Region > Edition_ oder führe `omarchy region set cn` oder `omarchy region set global` aus. Damit werden sofort die Apps und Hotkeys der Edition hinzugefügt und das System von deren Mirrors aktualisiert; Entwicklertools wie npm, pip und Go folgen nach deinem nächsten Neustart. Auf ARM-Rechnern kommen die Systempakete weiterhin von den globalen Mirrors, da Chinas Mirrors bisher nur x86-Pakete führen.

### Hilfe, wenn du nicht weiterkommst

Wenn du nicht weiterkommst, findest du im Kanal _#omarchy-help_ auf [dem Community-Discord](https://omarchy.org/discord) normalerweise jemanden, der bereit ist zu helfen.
