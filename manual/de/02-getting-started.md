# Omarchy installieren

Auf einem Apple Silicon Mac installierst du stattdessen aus macOS heraus, ohne ISO oder USB-Stick. Siehe [Omarchy für Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Auf anderen unterstützten Rechnern wird Omarchy von einem USB-Stick installiert, auf den schnellsten modernen Rechnern in unter einer Minute und selbst auf einem älteren Computer in höchstens 5 Minuten. Die Installation ist immer vollständig verschlüsselt, und eine Installation auf der gesamten Festplatte löscht das ausgewählte Laufwerk, also mache unbedingt ein Backup, bevor du ein bestehendes Laufwerk verwendest!

1. [Lade die Omarchy ISO](https://omarchy.org/) für deinen Rechner herunter (siehe [welche ISO](#which-iso) unten).
2. Stecke sie auf einen USB-Stick. Verwende [Rufus](https://rufus.ie/) unter Windows, [balenaEtcher](https://etcher.balena.io/) auf dem Mac oder [caligula](https://github.com/ifd3f/caligula) unter Linux.
3. Schalte **Secure Boot** in deinen UEFI-Einstellungen aus (der Firmware-Bildschirm, den ältere PCs BIOS nennen), aber lasse **TPM 2.0** eingeschaltet. Omarchy unterstützt Secure Boot, aber der USB-Stick selbst kann damit noch nicht starten, also [richtest du es ein](49-security.md#secure-boot), sobald Omarchy installiert ist.
4. Starte vom Stick.
5. Beantworte die Konfigurationsfragen und bestätige sie so:

![Die Übersichtstabelle des Installers mit deinen Antworten, mit „Ja“ und „Nein, ändern“ darunter](images/install-config.webp)

6. Wähle ein Laufwerk für deine Installation aus, lehn dich zurück und sieh dir die Installationsshow an.

![Der Installer meldet, dass Omarchy in 2.51 Sekunden installiert wurde, mit einer Schaltfläche zum sofortigen Neustart](images/install-done.webp)

Jetzt bist du bereit für Omarchy!

Nicht bereit für die Installation? Drücke `Space` auf dem Willkommensbildschirm des Installers, um den vollständigen Omarchy-Desktop auszuprobieren, ohne deine Festplatten anzurühren. Die Hardware und Treiber deines Rechners werden für die Sitzung eingerichtet, sodass du Wi-Fi, Sound, Themes und Apps wirklich testen kannst.

### Welche ISO

Es gibt drei ISOs, also wähle die für deinen Rechner:

- **x86** für PCs mit einem Intel- oder AMD-Prozessor.
- **ARM** für den NVIDIA DGX Spark, RTX Spark-Laptops von ASUS und Dell und den Raspberry Pi 4.
- **Snapdragon** für Laptops mit einem Qualcomm Snapdragon-Prozessor.

Lade in Festlandchina stattdessen die ISOs der China-Edition von [omarchy.cn](https://omarchy.cn/) herunter.

### Gesamte Festplatte oder Dual Boot

Der Installer bietet zwei Arten der Installation an:

- Eine **Installation auf der gesamten Festplatte** übernimmt das gesamte Laufwerk und löscht es.
- Eine **Installation im freien Speicherplatz** installiert Omarchy im nicht zugewiesenen Speicherplatz auf einem Laufwerk. So richtest du Dual Boot neben Windows oder einem anderen OS ein. Du musst zuerst BitLocker in Windows deaktivieren. Siehe [Dual-Boot-Installation](04-dual-boot-install.md).

### Verwende eine kabelgebundene oder 2.4ghz-Tastatur!

Die Verschlüsselung der gesamten Festplatte erlaubt es dir nicht, das Passwort beim Start von einer Bluetooth-Tastatur einzugeben, genauso wie du keine Bluetooth-Tastatur verwenden kannst, um auf einem PC ins BIOS zu gelangen. Du brauchst eine Tastatur, die entweder einen 2.4ghz-Dongle verwendet oder ein Kabel (was für die Latenz sowieso viel angenehmer ist!). Ich persönlich liebe die [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Für jemand anderen installieren

Wenn du einen Rechner für jemand anderen einrichtest (ein Familienmitglied, einen neuen Mitarbeiter, einen Käufer), solltest du die persönlichen Fragen nicht in seinem Namen beantworten. Drücke `Ctrl + C` auf dem allerersten Bildschirm des Installers (der Tastaturauswahl), und Omarchy wird stattdessen anbieten, den Rechner für jemand anderen vorzubereiten.

Das System wird sofort installiert, aber die gesamte persönliche Einrichtung (Tastaturlayout, Benutzername, Passwort) wird aufgeschoben, bis der Rechner zum ersten Mal startet. Das Laufwerk ist weiterhin verschlüsselt, und das Passwort, das der neue Besitzer bei diesem ersten Start wählt, wird auch zum Verschlüsselungspasswort.

Ein Rechner, den du bereits verwendet hast, kann auch ohne Neuinstallation übergeben werden. Siehe [Computer zurücksetzen](49-security.md).

### Unbeaufsichtigte Installationen

Die ISO kann sich auch vollständig von selbst installieren, ohne Tastatur und ohne Assistenten, wenn ihr die Konfiguration auf einem zweiten Laufwerk übergeben wird. So behandelst du Omarchy als Basis-Image für VMs und Flottenrechner. Siehe [unbeaufsichtigte Installationen](06-unattended-installs.md).

### Verschlüsselung

Es gibt keine Option, ohne Verschlüsselung zu installieren. Es ist die sichere, verantwortungsvolle Wahl für jeden Computer, der möglicherweise verloren gehen oder gestohlen werden kann. Du willst nicht, dass jemand mit Zugang zu deiner Hardware an deine Daten kommen kann!

Für einen Rechner, der starten muss, ohne dass jemand da ist, um das Festplattenpasswort einzugeben, wie ein entfernter Rechner oder einer, den du einem Agenten übergeben hast, aktiviere stattdessen [Passwortlose Anmeldung](49-security.md#passwordless-login).

### Sprache

Omarchy spricht 50 Sprachen, dieselbe Auswahl wie omarchy.org, und Englisch ist die Standardeinstellung. Um zu wechseln, öffne das Omarchy-Menü und gehe zu _Setup > Region > Sprache_, oder führe `omarchy language <code>` in einem Terminal aus (`omarchy language list` zeigt die Codes). Das Menü, der Desktop und Omarchys eigene Benachrichtigungen wechseln sofort die Sprache, und jede App, die du danach öffnest, folgt ebenfalls. Apps, die bereits geöffnet waren, wechseln, sobald du sie neu startest.

![Das Omarchy-Menü wechselt zwischen Englisch, Katalanisch, Griechisch, Polnisch und Singhalesisch](images/language-menu.webp)

Um die Sprache beizubehalten, aber Daten, Zeiten, Zahlen, Geld, Einheiten und Papierformate so zu schreiben, wie es eine andere Region tut (etwa Englisch mit europäischen Datumsangaben und einer 24-Stunden-Uhr), wähle eine Region unter _Setup > Region > Formate_, wo jede Auswahl ein Beispiel zeigt, oder führe `omarchy region formats <code>` aus (`omarchy region formats list` zeigt die Codes). _Wie die Sprache_ kehrt zu den eigenen Formaten der Sprache zurück. Wie ein Sprachwechsel wirkt es sich auf die Apps aus, die du danach öffnest.

Omarchy gibt es in zwei Editionen. Die China-Edition hat Omarchys China-Mirrors (die Server, von denen Updates heruntergeladen werden) und Apps, die in Festlandchina funktionieren, anstelle der blockierten, mit ihren Tastenkürzeln. Die globale Edition ist alles andere. Der Installer wählt die China-Edition anhand einer Zeitzone in Festlandchina aus.

Um zu wechseln, wähle _China_ oder _Global_ unter _Setup > Region > Edition_, oder führe `omarchy region set cn` oder `omarchy region set global` aus. Es fügt sofort die Apps und Tastenkürzel der Edition hinzu und aktualisiert das System von ihren Mirrors; Entwicklertools wie npm, pip und Go folgen nach deinem nächsten Neustart.

### Hilfe, wenn du nicht weiterkommst

Wenn du nicht weiterkommst, findest du normalerweise jemanden, der bereit ist zu helfen, im Kanal _#omarchy-help_ auf [dem Community-Discord](https://omarchy.org/discord).
