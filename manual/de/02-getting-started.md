# Erste Schritte

Omarchy wird mithilfe einer ISO installiert. Du kannst zwischen einer Installation auf dem gesamten Laufwerk, die das komplette Laufwerk übernimmt, und einer Installation im freien Speicherplatz wählen, die Omarchy im nicht zugewiesenen Speicherplatz auf einem Laufwerk unterbringt — so richtest du ein Dual-Boot-System neben Windows oder einem anderen OS ein (siehe [Dual-Boot-Installation](50-dual-boot-install.md) — beachte, dass du zuerst BitLocker in Windows deaktivieren musst). In beiden Fällen ist die Installation immer vollständig verschlüsselt, und die Option für das gesamte Laufwerk löscht das ausgewählte Laufwerk, also erstelle unbedingt ein Backup, bevor du ein bereits verwendetes Laufwerk nutzt!

Auf einem Apple Silicon Mac installierst du stattdessen von macOS aus, ohne ISO oder USB-Stick. Siehe [Omarchy für Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Lade zuerst die Omarchy ISO herunter](https://omarchy.org/), kopiere sie auf einen USB-Stick (verwende dazu [Rufus](https://rufus.ie/) unter Windows, [balenaEtcher](https://etcher.balena.io/) auf dem Mac oder [caligula](https://github.com/ifd3f/caligula) unter Linux) und boote vom Stick.

Es gibt drei ISOs, also wähle die für deinen Rechner passende aus:

- **x86** für PCs mit einem Intel- oder AMD-Prozessor.
- **ARM** für den NVIDIA DGX Spark, RTX Spark Laptops von ASUS und Dell und den Raspberry Pi 4.
- **Snapdragon** für Laptops mit einem Qualcomm Snapdragon Prozessor.

Lade in Festlandchina stattdessen die ISOs der China-Edition von [omarchy.cn](https://omarchy.cn/) herunter.

Omarchy unterstützt Secure Boot, und du [richtest es ein](48-security.md#secure-boot), sobald Omarchy installiert ist. Der USB-Stick selbst kann damit noch nicht starten, also deaktiviere **Secure Boot** in deinen UEFI-Einstellungen, bevor du vom Stick bootest, lasse **TPM 2.0** aber aktiviert.

Noch nicht bereit zur Installation? Drücke auf dem Willkommensbildschirm des Installers `Space`, um den vollständigen Omarchy Desktop auszuprobieren, ohne deine Laufwerke anzutasten. Die Hardware und Treiber deines Rechners werden für die Sitzung eingerichtet, sodass du Wi-Fi, Sound, Themes und Apps in echt testen kannst.

Beantworte dann die Konfigurationsfragen und bestätige sie so:

 ![install-config](images/install-config.webp)

Wähle dann ein Laufwerk für deine Installation aus, lehn dich zurück und sieh dir die Installationsshow an. Auf den schnellsten modernen Rechnern kann sie in unter einer Minute erledigt sein, aber selbst auf einem älteren Computer sollte sie nicht mehr als 5 Minuten dauern.

 ![install-done](images/install-done.webp)

Jetzt bist du bereit für Omarchy!

### Verwende eine kabelgebundene oder 2.4ghz-Tastatur!

Die Verschlüsselung des gesamten Laufwerks erlaubt es dir nicht, das Passwort beim Start über eine Bluetooth-Tastatur einzugeben. Genauso wenig, wie du eine Bluetooth-Tastatur verwenden kannst, um auf einem PC das BIOS aufzurufen. Du brauchst eine Tastatur, die entweder einen 2.4ghz-Dongle oder ein Kabel verwendet (was für die Latenz ohnehin viel angenehmer ist!). Ich persönlich liebe die [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Für einen anderen Besitzer installieren

Wenn du einen Rechner für jemand anderen einrichtest — ein Familienmitglied, einen neuen Mitarbeiter, einen Käufer — solltest du die persönlichen Fragen nicht in seinem Namen beantworten. Drücke auf dem allerersten Bildschirm des Installers (der Tastaturauswahl) `Ctrl + C`, und Omarchy wird stattdessen anbieten, den Rechner für einen anderen Besitzer vorzubereiten. Das System wird sofort installiert, aber die gesamte persönliche Einrichtung — Tastaturlayout, Benutzername, Passwort — wird aufgeschoben, bis der Rechner zum ersten Mal bootet. Das Laufwerk ist weiterhin verschlüsselt, und das Passwort, das der neue Besitzer bei diesem ersten Boot wählt, wird auch zum Verschlüsselungspasswort. (Einen Rechner, den du bereits verwendet hast, kannst du auch ohne Neuinstallation übergeben — siehe [Computer zurücksetzen](48-security.md).)

### Unbeaufsichtigte Installationen

Die ISO kann auch völlig eigenständig installieren — ohne Tastatur, ohne Assistent — wenn sie ihre Konfiguration auf einem zweiten Laufwerk übergeben bekommt. So behandelst du Omarchy als Basis-Image für VMs und Flottenrechner. Siehe [unbeaufsichtigte Installationen](51-unattended-installs.md).

### Verschlüsselung

Omarchy wird immer mit Verschlüsselung installiert. Das ist die sichere, verantwortungsvolle Wahl für jeden Computer, der möglicherweise verloren gehen oder gestohlen werden kann. Du willst nicht, dass jemand mit Zugang zu deiner Hardware an deine Daten gelangen kann!

Für einen Rechner, der booten muss, ohne dass jemand da ist, der das Festplattenpasswort eingibt, etwa einen Remote-Rechner oder einen, den du einem Agenten übergeben hast, aktiviere stattdessen die [passwortlose Anmeldung](48-security.md#passwordless-login).

### Sprache

Omarchy spricht 50 Sprachen — dieselbe Auswahl wie omarchy.org — und Englisch ist der Standard. Um zu wechseln, öffne das Omarchy-Menü und gehe zu _Setup > Region > Language_, oder führe `omarchy language <code>` in einem Terminal aus (`omarchy language list` zeigt die Codes an). Das Menü, der Desktop und Omarchys eigene Benachrichtigungen wechseln die Sprache sofort, und jede Anwendung, die du danach öffnest, zieht ebenfalls nach. Apps, die bereits geöffnet waren, wechseln, sobald du sie neu startest.

Um die Sprache beizubehalten, aber Daten, Zeiten, Zahlen, Geld, Einheiten und Papierformate so zu schreiben, wie es eine andere Region tut (etwa Englisch mit europäischen Daten und einer 24-Stunden-Uhr), wähle eine Region unter _Setup > Region > Formats_ aus, wo jede Auswahl ein Beispiel zeigt, oder führe `omarchy region formats <code>` aus (`omarchy region formats list` zeigt die Codes an). _Same as language_ kehrt zu den eigenen Formaten der Sprache zurück. Wie ein Sprachwechsel erreicht es die Apps, die du danach öffnest.

Omarchy gibt es in zwei Editionen. Die China-Edition hat Omarchys China-Mirrors und Apps, die in Festlandchina anstelle der blockierten funktionieren, mit ihren Hotkeys; die globale Edition ist alles andere. Der Installer wählt die China-Edition anhand einer Zeitzone in Festlandchina aus. Um zu wechseln, wähle _China_ oder _Global_ unter _Setup > Region > Edition_ aus, oder führe `omarchy region set cn` oder `omarchy region set global` aus. Dadurch werden die Apps und Hotkeys der Edition hinzugefügt und das System wird sofort von ihren Mirrors aktualisiert; Entwicklertools wie npm, pip und Go ziehen nach deinem nächsten Neustart nach.

### Hilfe, wenn du nicht weiterkommst

Wenn du nicht weiterkommst, findest du im Kanal _#omarchy-help_ auf [dem Community-Discord](https://omarchy.org/discord) in der Regel jemanden, der bereit ist zu helfen.
