# Erste Schritte

Omarchy wird mithilfe einer ISO installiert. Du kannst zwischen einer Installation auf der gesamten Festplatte, die das komplette Laufwerk übernimmt, und einer Installation im freien Speicherplatz wählen, die Omarchy in den nicht zugewiesenen Speicherplatz auf einem Laufwerk legt — so richtest du ein Dual-Boot-System neben Windows oder einem anderen OS ein (siehe [Dual-Boot-Installation](50-dual-boot-install.md) — beachte, dass du dafür zuerst BitLocker in Windows deaktivieren musst). In beiden Fällen ist die Installation standardmäßig vollständig verschlüsselt, und die Option für die gesamte Festplatte löscht das ausgewählte Laufwerk, also erstelle unbedingt ein Backup, bevor du ein bereits genutztes Laufwerk verwendest!

Auf einem Apple Silicon Mac installierst du stattdessen aus macOS heraus, ganz ohne ISO oder USB-Stick. Siehe [Omarchy für Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Lade zuerst die Omarchy ISO herunter](https://omarchy.org/), bringe sie auf einen USB-Stick (verwende [Rufus](https://rufus.ie/) unter Windows, [balenaEtcher](https://etcher.balena.io/) auf dem Mac oder [caligula](https://github.com/ifd3f/caligula) unter Linux), und boote vom Stick.

Deaktiviere **Secure Boot** in deinen UEFI-Einstellungen, bevor du vom USB-Stick bootest, lasse **TPM 2.0** aber aktiviert. Du kannst [Secure Boot einrichten](48-security.md#secure-boot), sobald Omarchy installiert ist.

Beantworte dann die Fragen zur Konfiguration und bestätige sie so:

 ![install-config](images/install-config.webp)

Wähle dann ein Laufwerk für deine Installation aus, lehne dich zurück und sieh dir die Installationsshow an. Auf den schnellsten modernen Rechnern ist das in unter einer Minute erledigt, aber selbst auf einem älteren Computer sollte es nicht mehr als 5 Minuten dauern.

 ![install-done](images/install-done.webp)

Jetzt bist du bereit für Omarchy!

### Verwende eine Tastatur mit Kabel oder 2.4ghz!

Die vollständige Festplattenverschlüsselung erlaubt es dir beim Start nicht, das Passwort über eine Bluetooth-Tastatur einzugeben. Genauso wenig, wie du mit einer Bluetooth-Tastatur auf einem PC ins BIOS gelangen kannst. Du brauchst eine Tastatur, die entweder einen 2.4ghz-Dongle oder ein Kabel verwendet (was ohnehin viel besser für die Latenz ist!). Ich persönlich liebe die [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Für einen anderen Besitzer installieren

Wenn du einen Rechner für jemand anderen einrichtest — ein Familienmitglied, einen neuen Mitarbeiter, einen Käufer — solltest du die persönlichen Fragen nicht in seinem Namen beantworten. Drücke auf dem allerersten Bildschirm des Installers (der Tastaturauswahl) `Ctrl + C`, und Omarchy wird stattdessen anbieten, den Rechner für einen anderen Besitzer vorzubereiten. Das System wird sofort installiert, aber die gesamte persönliche Einrichtung — Tastaturlayout, Benutzername, Passwort — wird aufgeschoben, bis der Rechner zum ersten Mal bootet. Das Laufwerk ist weiterhin verschlüsselt, und das Passwort, das der neue Besitzer bei diesem ersten Boot auswählt, wird auch zum Verschlüsselungspasswort. (Ein Rechner, den du bereits benutzt hast, kann auch ohne Neuinstallation übergeben werden — siehe [Computer zurücksetzen](48-security.md).)

### Unbeaufsichtigte Installationen

Die ISO kann sich auch komplett allein installieren — keine Tastatur, kein Assistent — wenn ihre Konfiguration auf einem zweiten Laufwerk übergeben wird. So behandelst du Omarchy als Basis-Image für VMs und Rechnerflotten. Siehe [unbeaufsichtigte Installationen](51-unattended-installs.md).

### Verschlüsselung

Omarchy wird immer mit Verschlüsselung installiert. Das ist die sichere, verantwortungsvolle Entscheidung für jeden Computer, der möglicherweise verloren gehen oder gestohlen werden kann. Du willst nicht, dass jemand mit Zugang zu deiner Hardware an deine Daten gelangen kann!

Für einen Rechner, der booten muss, ohne dass jemand da ist, um das Festplattenpasswort einzutippen, wie ein entfernter Rechner oder einer, den du einem Agenten übergeben hast, aktiviere stattdessen [Passwortlose Anmeldung](48-security.md#passwordless-login).

### Sprache

Omarchy spricht 50 Sprachen — dieselbe Auswahl wie omarchy.org — und Englisch ist die Standardeinstellung. Zum Wechseln öffne das Omarchy-Menü und gehe zu _Setup > Region > Sprache_, oder führe `omarchy language <code>` in einem Terminal aus (`omarchy language list` zeigt die Codes an). Menü, Desktop und Omarchys eigene Benachrichtigungen wechseln sofort die Sprache, und jede Anwendung, die du danach öffnest, zieht mit. Apps, die bereits geöffnet waren, wechseln, sobald du sie neu startest.

Um die Sprache beizubehalten, aber Datumsangaben, Uhrzeiten, Zahlen, Geld, Einheiten und Papierformate so zu schreiben wie eine andere Region (also zum Beispiel Englisch mit europäischen Datumsformaten und einer 24-Stunden-Uhr), wähle eine Region unter _Setup > Region > Formate_, wo jede Auswahl ein Beispiel zeigt, oder führe `omarchy region formats <code>` aus (`omarchy region formats list` zeigt die Codes an). _Wie die Sprache_ kehrt zu den eigenen Formaten der Sprache zurück. Wie ein Sprachwechsel erreicht das die Apps, die du danach öffnest.

Omarchy gibt es in zwei Editionen. Die China-Edition enthält Omarchys China-Mirrors und Apps, die auf dem chinesischen Festland funktionieren, anstelle der blockierten Apps, samt ihren Tastenkürzeln; die globale Edition ist alles andere. Der Installer wählt die China-Edition anhand einer Zeitzone auf dem chinesischen Festland aus. Zum Wechseln wähle _China_ oder _Global_ unter _Setup > Region > Edition_, oder führe `omarchy region set cn` oder `omarchy region set global` aus. Das fügt sofort die Apps und Tastenkürzel der Edition hinzu und aktualisiert das System direkt aus ihren Mirrors; Entwicklertools wie npm, pip und Go folgen nach deinem nächsten Neustart.

### Hilfe, wenn du nicht weiterkommst

Wenn du nicht weiterkommst, findest du im Kanal _#omarchy-help_ auf [dem Community-Discord](https://omarchy.org/discord) normalerweise jemanden, der bereit ist zu helfen.
