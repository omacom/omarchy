# Erste Schritte

Omarchy wird mit einem ISO installiert. Du kannst zwischen einer Installation auf der gesamten Festplatte, die das komplette Laufwerk übernimmt, und einer Installation im freien Speicherplatz wählen, die Omarchy im nicht zugewiesenen Speicherplatz auf einem Laufwerk unterbringt — so richtest du ein Dual-Boot-System neben Windows oder einem anderen OS ein (siehe [Dual-Boot-Installation](50-dual-boot-install.md) — beachte, dass du dafür zuerst BitLocker in Windows deaktivieren musst). In beiden Fällen ist standardmäßig eine vollständige Verschlüsselung aktiviert, und die Option für das gesamte Laufwerk löscht das ausgewählte Laufwerk, also mache unbedingt ein Backup, bevor du ein vorhandenes Laufwerk verwendest!

Auf einem Apple Silicon Mac installierst du stattdessen von macOS aus, ohne ISO oder USB-Stick. Siehe [Omarchy für Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Lade zuerst das Omarchy ISO herunter](https://omarchy.org/), kopiere es auf einen USB-Stick (nutze dafür [Rufus](https://rufus.ie/) unter Windows, [balenaEtcher](https://etcher.balena.io/) auf dem Mac oder [caligula](https://github.com/ifd3f/caligula) unter Linux) und boote von dem Stick.

_Du musst Secure Boot und/oder TPM im BIOS deaktivieren. Du musst diese deaktivieren, um Omarchy installieren zu können. Das sind Microsoft-Sicherheitsschemata, die für Windows und Microsoft-nahe Linux-Distributionen gedacht sind._

Beantworte dann die Konfigurationsfragen und bestätige sie so:

 ![install-config](images/install-config.webp)

Wähle dann ein Laufwerk für deine Installation aus, lehn dich zurück und sieh dir die Installationsshow an. Auf den schnellsten modernen Rechnern kann das in unter einer Minute erledigt sein, aber selbst auf einem älteren Computer sollte es nicht länger als 5 Minuten dauern.

 ![install-done](images/install-done.webp)

Jetzt bist du bereit für Omarchy!

### Verwende eine kabelgebundene oder 2.4ghz-Tastatur!

Mit der vollständigen Festplattenverschlüsselung kannst du das Passwort beim Start nicht über eine Bluetooth-Tastatur eingeben. Genauso wenig, wie du eine Bluetooth-Tastatur verwenden kannst, um das BIOS auf einem PC aufzurufen. Du brauchst eine Tastatur, die entweder einen 2.4ghz-Dongle oder ein Kabel verwendet (was für die Latenz ohnehin viel besser ist!). Ich persönlich liebe das [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installation für einen anderen Besitzer

Wenn du einen Rechner für jemand anderen einrichtest — ein Familienmitglied, einen neuen Mitarbeiter, einen Käufer — solltest du die persönlichen Fragen nicht in deren Namen beantworten. Drücke auf dem allerersten Bildschirm des Installers (der Tastaturauswahl) `Ctrl + C`, und Omarchy bietet dir stattdessen an, den Rechner für einen anderen Besitzer vorzubereiten. Das System wird sofort installiert, aber die gesamte persönliche Einrichtung — Tastaturlayout, Benutzername, Passwort — wird verschoben, bis der Rechner zum ersten Mal startet. Das Laufwerk ist weiterhin standardmäßig verschlüsselt, und das Passwort, das der neue Besitzer bei diesem ersten Start auswählt, wird auch zum Verschlüsselungspasswort. (Ein Rechner, den du bereits verwendet hast, kann auch ohne Neuinstallation übergeben werden — siehe [Computer zurücksetzen](48-security.md).)

### Unbeaufsichtigte Installationen

Das ISO kann auch völlig eigenständig installieren — ohne Tastatur, ohne Assistent —, wenn ihm seine Konfiguration auf einem zweiten Laufwerk übergeben wird. So behandelst du Omarchy als Basis-Image für VMs und Flottenrechner. Siehe [unbeaufsichtigte Installationen](51-unattended-installs.md).

### Verschlüsselung

Omarchy wird immer mit Verschlüsselung installiert. Das ist die sichere, verantwortungsvolle Wahl für jeden Computer, der möglicherweise verloren gehen oder gestohlen werden kann. Du willst nicht, dass irgendjemand mit Zugang zu deiner Hardware an deine Daten kommen kann!

Für einen Rechner, der starten muss, ohne dass jemand da ist, um das Festplattenpasswort einzugeben, wie ein entfernter Rechner oder einer, den du einem Agenten übergeben hast, aktiviere stattdessen [Passwortlose Anmeldung](48-security.md#passwordless-login).

### Sprache

Omarchy spricht 50 Sprachen — dieselbe Auswahl wie omarchy.org — und Englisch ist die Standardeinstellung. Um zu wechseln, öffne das Omarchy-Menü und gehe zu _Setup > Region > Sprache_, oder führe `omarchy language <code>` in einem Terminal aus (`omarchy language list` zeigt die Codes an). Das Menü, der Desktop und Omarchys eigene Benachrichtigungen wechseln sofort die Sprache, und jede Anwendung, die du danach öffnest, zieht mit. Apps, die bereits geöffnet waren, wechseln, sobald du sie neu startest.

Um die Sprache beizubehalten, aber Daten, Zeiten, Zahlen, Geldbeträge, Einheiten und Papierformate so zu schreiben, wie es eine andere Region tut (z. B. Englisch mit europäischen Datumsangaben und einer 24-Stunden-Uhr), wähle eine Region unter _Setup > Region > Formate_, wo jede Auswahl ein Beispiel zeigt, oder führe `omarchy region formats <code>` aus (`omarchy region formats list` zeigt die Codes an). _Wie die Sprache_ kehrt zu den eigenen Formaten der Sprache zurück. Wie ein Sprachwechsel wirkt es sich auf die Apps aus, die du danach öffnest.

### Hilfe, wenn du nicht weiterkommst

Wenn du nicht weiterkommst, findest du im Kanal _#omarchy-help_ auf [dem Community-Discord](https://omarchy.org/discord) normalerweise jemanden, der bereit ist zu helfen.
