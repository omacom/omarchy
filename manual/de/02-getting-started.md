# Erste Schritte

Omarchy wird mit einer ISO installiert. Du kannst zwischen einer Installation auf dem gesamten Laufwerk, die das komplette Laufwerk übernimmt, und einer Installation im freien Speicherplatz wählen, die Omarchy in den nicht zugewiesenen Speicherplatz auf einem Laufwerk legt — so bootest du per Dual Boot neben Windows oder einem anderen OS (siehe [Dual-Boot-Installation](50-dual-boot-install.md) — beachte, dass du zuerst BitLocker in Windows deaktivieren musst). In beiden Fällen verwendet die Installation standardmäßig eine vollständige Verschlüsselung, und die Option für das gesamte Laufwerk wird das ausgewählte Laufwerk löschen, also erstelle unbedingt ein Backup, bevor du ein vorhandenes verwendest!

Auf einem Apple Silicon Mac installierst du stattdessen von macOS aus, ohne ISO oder USB-Stick. Siehe [Omarchy für Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Lade zuerst die Omarchy ISO herunter](https://omarchy.org/), kopiere sie auf einen USB-Stick (verwende [Rufus](https://rufus.ie/) unter Windows, [balenaEtcher](https://etcher.balena.io/) auf dem Mac oder [caligula](https://github.com/ifd3f/caligula) unter Linux) und boote von dem Stick.

_Du musst Secure Boot und/oder TPM im BIOS deaktivieren. Du musst diese deaktivieren, um Omarchy installieren zu können. Das sind Microsoft-Sicherheitssysteme, die für Windows und mit Microsoft verbundene Linux-Distributionen gedacht sind._

Beantworte dann die Konfigurationsfragen und bestätige sie so:

 ![install-config](images/install-config.webp)

Wähle dann ein Laufwerk für deine Installation aus, lehn dich zurück und sieh dir die Installationsshow an. Auf den schnellsten modernen Rechnern kann sie in unter einer Minute fertig sein, aber selbst auf einem älteren Computer sollte sie nicht mehr als 5 Minuten dauern.

 ![install-done](images/install-done.webp)

Jetzt bist du bereit für Omarchy!

### Verwende eine kabelgebundene oder 2.4ghz-Tastatur!

Die Festplattenverschlüsselung erlaubt es dir nicht, das Passwort beim Start über eine Bluetooth-Tastatur einzugeben. Genau wie du keine Bluetooth-Tastatur verwenden kannst, um das BIOS auf einem PC aufzurufen. Du brauchst eine Tastatur, die entweder einen 2.4ghz-Dongle oder ein Kabel verwendet (was für die Latenz sowieso viel besser ist!). Ich persönlich liebe die [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installation für einen anderen Besitzer

Wenn du einen Rechner für jemand anderen einrichtest — ein Familienmitglied, einen neuen Mitarbeiter, einen Käufer — solltest du die persönlichen Fragen nicht in seinem Namen beantworten. Drücke `Ctrl + C` auf dem allerersten Bildschirm des Installers (der Tastaturauswahl), und Omarchy wird stattdessen anbieten, den Rechner für einen anderen Besitzer vorzubereiten. Das System wird sofort installiert, aber die gesamte persönliche Einrichtung — Tastaturlayout, Benutzername, Passwort — wird verschoben, bis der Rechner zum ersten Mal bootet. Das Laufwerk ist weiterhin verschlüsselt, und das Passwort, das der neue Besitzer bei diesem ersten Boot wählt, wird auch zum Verschlüsselungspasswort. (Ein Rechner, den du bereits benutzt hast, kann auch ohne Neuinstallation übergeben werden — siehe [Computer zurücksetzen](48-security.md).)

### Unbeaufsichtigte Installationen

Die ISO kann sich auch komplett von selbst installieren — keine Tastatur, kein Assistent — wenn ihr die Konfiguration auf einem zweiten Laufwerk übergeben wird. So behandelst du Omarchy als Basis-Image für VMs und Flottenrechner. Siehe [unbeaufsichtigte Installationen](51-unattended-installs.md).

### Verschlüsselung

Omarchy wird immer mit Verschlüsselung installiert. Das ist die sichere, verantwortungsvolle Wahl für jeden Computer, der möglicherweise verloren gehen oder gestohlen werden kann. Du willst nicht, dass jemand mit Zugriff auf deine Hardware an deine Daten kommen kann!

Für einen Rechner, der booten muss, ohne dass jemand da ist, um das Festplattenpasswort einzugeben, wie ein Remote-Rechner oder einer, den du einem Agent übergeben hast, aktiviere stattdessen die [Anmeldung ohne Passwort](48-security.md#passwordless-login).

### Sprache

Omarchy spricht 50 Sprachen — dieselbe Auswahl wie omarchy.org — und Englisch ist der Standard. Um zu wechseln, öffne das Omarchy-Menü und gehe zu _Einrichtung > Region > Sprache_, oder führe `omarchy language <code>` in einem Terminal aus (`omarchy language list` zeigt die Codes). Das Menü, der Desktop und Omarchys eigene Benachrichtigungen wechseln sofort die Sprache, und jede Anwendung, die du danach öffnest, folgt ebenfalls. Apps, die bereits geöffnet waren, wechseln, sobald du sie neu startest.

Um die Sprache beizubehalten, aber Datumsangaben, Uhrzeiten, Zahlen, Geld, Einheiten und Papiergrößen so zu schreiben, wie es in einer anderen Region üblich ist (zum Beispiel Englisch mit europäischen Datumsangaben und einer 24-Stunden-Uhr), wähle eine Region unter _Einrichtung > Region > Formate_, wo jede Auswahl ein Beispiel anzeigt, oder führe `omarchy region formats <code>` aus (`omarchy region formats list` zeigt die Codes). Mit _Wie die Sprache_ kehrst du zu den Formaten der Sprache selbst zurück. Wie bei einem Sprachwechsel wirkt es sich auf die Apps aus, die du danach öffnest.

Omarchy gibt es in zwei Editionen. Die China-Edition enthält Omarchys China-Mirrors sowie Apps, die in Festlandchina funktionieren, anstelle der blockierten Apps, inklusive ihrer Hotkeys; die globale Edition umfasst alles andere. Der Installer wählt die China-Edition anhand einer Zeitzone in Festlandchina. Um zu wechseln, wähle _China_ oder _Global_ unter _Einrichtung > Region > Edition_, oder führe `omarchy region set cn` oder `omarchy region set global` aus. Das fügt die Apps und Hotkeys der Edition hinzu und aktualisiert das System sofort von ihren Mirrors; Entwicklertools wie npm, pip und Go ziehen nach deinem nächsten Neustart nach.

### Hilfe, wenn du nicht weiterkommst

Wenn du nicht weiterkommst, findest du normalerweise jemanden, der bereit ist zu helfen, im Kanal _#omarchy-help_ auf [dem Community-Discord](https://omarchy.org/discord).
