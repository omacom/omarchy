# Erste Schritte

Omarchy wird mit einer ISO installiert. Du kannst zwischen einer Installation auf dem gesamten Laufwerk, die das komplette Laufwerk übernimmt, und einer Installation im freien Speicherplatz wählen, die Omarchy in den nicht zugewiesenen Speicherplatz auf einem Laufwerk legt — so richtest du ein Dual-Boot neben Windows oder einem anderen OS ein (siehe [Dual-Boot-Installation](50-dual-boot-install.md) — beachte, dass du zuerst BitLocker in Windows deaktivieren musst). In beiden Fällen ist standardmäßig die vollständige Verschlüsselung vorgesehen, und die Option für das gesamte Laufwerk löscht das ausgewählte Laufwerk, also erstelle unbedingt ein Backup, bevor du ein vorhandenes verwendest!

Auf einem Apple Silicon Mac installierst du stattdessen von macOS aus, ohne ISO oder USB-Stick. Siehe [Omarchy für Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Lade zuerst die Omarchy-ISO herunter](https://omarchy.org/), lege sie auf einen USB-Stick (nutze [Rufus](https://rufus.ie/) unter Windows, [balenaEtcher](https://etcher.balena.io/) auf dem Mac oder [caligula](https://github.com/ifd3f/caligula) unter Linux) und boote von dem Stick.

_Du musst Secure Boot und/oder TPM im BIOS deaktivieren. Du musst diese deaktivieren, um Omarchy installieren zu können. Das sind Microsoft-Sicherheitssysteme, die für Windows und mit Microsoft verbundene Linux-Distributionen gedacht sind._

Beantworte dann die Konfigurationsfragen und bestätige sie so:

 ![install-config](images/install-config.webp)

Wähle dann ein Laufwerk für deine Installation aus, lehne dich zurück und sieh dir die Installationsshow an. Auf den schnellsten modernen Rechnern kann das in unter einer Minute erledigt sein, aber selbst auf einem älteren Computer sollte es nicht mehr als 5 Minuten dauern.

 ![install-done](images/install-done.webp)

Jetzt bist du bereit für Omarchy!

### Nutze eine kabelgebundene oder 2,4-GHz-Tastatur!

Die vollständige Laufwerksverschlüsselung erlaubt es dir nicht, das Passwort beim Start über eine Bluetooth-Tastatur einzugeben. Genau wie du keine Bluetooth-Tastatur nutzen kannst, um auf einem PC ins BIOS zu gelangen. Du brauchst eine Tastatur, die entweder einen 2,4-GHz-Dongle oder ein Kabel nutzt (was für die Latenz sowieso viel schöner ist!). Ich persönlich liebe das [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installation für einen anderen Besitzer

Wenn du einen Rechner für jemand anderen einrichtest — ein Familienmitglied, einen neuen Mitarbeiter, einen Käufer — solltest du die persönlichen Fragen nicht für diese Person beantworten. Drücke `Ctrl + C` auf dem allerersten Bildschirm des Installers (der Tastaturauswahl), und Omarchy wird anbieten, den Rechner stattdessen für einen anderen Besitzer vorzubereiten. Das System wird sofort installiert, aber die gesamte persönliche Einrichtung — Tastaturlayout, Benutzername, Passwort — wird aufgeschoben, bis der Rechner zum ersten Mal bootet. Das Laufwerk ist standardmäßig weiterhin verschlüsselt, und das Passwort, das der neue Besitzer bei diesem ersten Boot wählt, wird auch zum Verschlüsselungspasswort. (Ein Rechner, den du bereits benutzt hast, kann auch ohne Neuinstallation übergeben werden — siehe [Rechner zurücksetzen](48-security.md).)

### Unbeaufsichtigte Installationen

Die ISO kann auch völlig von allein installieren — keine Tastatur, kein Assistent — wenn ihr die Konfiguration auf einem zweiten Laufwerk übergeben wird. So behandelst du Omarchy als Basis-Image für VMs und Maschinenflotten. Siehe [unbeaufsichtigte Installationen](51-unattended-installs.md).

### Verschlüsselung

Omarchy wird immer mit Verschlüsselung installiert. Das ist die sichere, verantwortungsvolle Wahl für jeden Computer, der möglicherweise verloren gehen oder gestohlen werden kann. Du willst nicht, dass irgendjemand mit Zugriff auf deine Hardware an deine Daten kommen kann!

Für einen Rechner, der booten muss, ohne dass jemand da ist, um das Laufwerkspasswort einzutippen, etwa ein entfernter Rechner oder einer, den du einem Agenten übergeben hast, aktiviere stattdessen [Passwortloses Anmelden](48-security.md#passwordless-login).

### Sprache

Omarchy spricht 50 Sprachen — dieselbe Auswahl wie omarchy.org — und Englisch ist der Standard. Um zu wechseln, öffne das Omarchy-Menü und gehe zu _Setup > Region > Sprache_, oder führe `omarchy language <code>` in einem Terminal aus (`omarchy language list` zeigt die Codes). Das Menü, der Desktop und Omarchys eigene Benachrichtigungen wechseln sofort die Sprache, und jede Anwendung, die du danach öffnest, zieht ebenfalls nach. Apps, die bereits geöffnet waren, wechseln, sobald du sie neu startest.

Um die Sprache zu behalten, aber Datumsangaben, Uhrzeiten, Zahlen, Geldbeträge, Einheiten und Papierformate so zu schreiben, wie es eine andere Region tut (zum Beispiel Englisch mit europäischen Datumsangaben und einer 24-Stunden-Uhr), wähle eine Region unter _Setup > Region > Formate_, wo jede Auswahl ein Beispiel zeigt, oder führe `omarchy region formats <code>` aus (`omarchy region formats list` zeigt die Codes). _Gleich wie Sprache_ kehrt zu den eigenen Formaten der Sprache zurück. Wie ein Sprachwechsel erreicht es die Apps, die du danach öffnest.

Omarchy gibt es in zwei Editionen. Die China-Edition hat Omarchys China-Mirrors und Apps, die in Festlandchina anstelle der blockierten funktionieren, mit ihren Hotkeys; die globale Edition ist alles andere. Der Installer wählt die China-Edition anhand einer Zeitzone in Festlandchina aus. Um zu wechseln, wähle _China_ oder _Global_ unter _Setup > Region > Edition_, oder führe `omarchy region set cn` oder `omarchy region set global` aus. Es fügt die Apps und Hotkeys der Edition hinzu und aktualisiert das System sofort von ihren Mirrors; Entwicklertools wie npm, pip und Go folgen nach deinem nächsten Neustart. Auf Apple Silicon kommen die Asahi-Pakete immer noch von GitHub, also muss GitHub dort für eine Aktualisierung erreichbar sein.

### Hilfe, wenn du nicht weiterkommst

Wenn du nicht weiterkommst, findest du normalerweise jemanden, der bereit ist zu helfen, im Kanal _#omarchy-help_ auf [dem Community-Discord](https://omarchy.org/discord).
