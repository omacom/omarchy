# Omarchy installieren

Auf einem Mac mit Apple Silicon installierst du stattdessen von macOS aus, ohne ISO oder USB-Stick. Siehe [Omarchy für Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Auf anderen unterstützten Maschinen installiert sich Omarchy von einem USB-Stick, in nur wenigen Sekunden auf den schnellsten modernen Maschinen und in nicht mehr als 30 Sekunden selbst auf einem älteren Computer. Die Installation ist immer vollständig verschlüsselt, und eine Installation auf der gesamten Festplatte löscht das ausgewählte Laufwerk, also erstelle unbedingt ein Backup, bevor du ein bestehendes verwendest!

1. [Lade die Omarchy ISO herunter](https://omarchy.org/) für deine Maschine (siehe [welche ISO](#which-iso) unten).
2. Übertrage sie auf einen USB-Stick. Verwende [Rufus](https://rufus.ie/) unter Windows, [balenaEtcher](https://etcher.balena.io/) auf dem Mac oder [caligula](https://github.com/ifd3f/caligula) unter Linux.
3. Schalte **Secure Boot** in deinen UEFI-Einstellungen aus (der Firmware-Bildschirm, den ältere PCs BIOS nennen), aber lasse **TPM 2.0** eingeschaltet. Omarchy unterstützt Secure Boot, aber der USB-Stick selbst kann damit noch nicht starten, also [richtest du es ein](49-security.md#secure-boot), sobald Omarchy installiert ist.
4. Starte vom Stick.
5. Beantworte die Konfigurationsfragen und bestätige sie wie folgt:

   ![Die Übersichtstabelle des Installers mit deinen Antworten, mit Ja und „Nein, ändern“ darunter](images/install-config.webp)

6. Wähle ein Laufwerk für deine Installation aus und lehne dich zurück und genieße die Installationsshow.

   ![Der Installer meldet, dass Omarchy in 2.51 Sekunden installiert wurde, mit einer Schaltfläche zum sofortigen Neustart](images/install-done.webp)

Jetzt bist du startklar für Omarchy!

Nicht bereit zu installieren? Drücke auf dem Willkommensbildschirm des Installers `Space`, um den vollständigen Omarchy-Desktop auszuprobieren, ohne deine Festplatten anzufassen. Die Hardware und Treiber deiner Maschine werden für die Sitzung eingerichtet, sodass du Wi-Fi, Sound, Themes und Apps wirklich testen kannst.

### Welche ISO

Es gibt drei ISOs, also wähle die für deine Maschine:

- **x86** für PCs mit einem Intel- oder AMD-Prozessor.
- **ARM** für den NVIDIA DGX Spark, RTX Spark Laptops von ASUS und Dell und den Raspberry Pi 4.
- **Snapdragon** für Laptops mit einem Qualcomm Snapdragon Prozessor.

In Festlandchina lade stattdessen die ISOs der China-Edition von [omarchy.cn](https://omarchy.cn/) herunter.

### Gesamte Festplatte oder Dual Boot

Der Installer bietet zwei Installationsarten:

- Eine **Installation auf der gesamten Festplatte** übernimmt das gesamte Laufwerk und löscht es.
- Eine **Installation im freien Speicherplatz** installiert Omarchy im nicht zugewiesenen Speicherplatz auf einem Laufwerk. So kannst du im Dual Boot neben Windows oder einem anderen OS starten. Du musst zuerst BitLocker in Windows ausschalten. Siehe [Dual-Boot-Installation](04-dual-boot-install.md).

### Verwende eine kabelgebundene oder 2.4ghz-Tastatur!

Die Verschlüsselung der gesamten Festplatte erlaubt es dir nicht, das Passwort beim Start über eine Bluetooth-Tastatur einzugeben, genauso wie du keine Bluetooth-Tastatur verwenden kannst, um das BIOS auf einem PC aufzurufen. Du brauchst eine Tastatur, die entweder einen 2.4ghz-Dongle oder ein Kabel verwendet (was für die Latenz ohnehin viel angenehmer ist!). Ich persönlich liebe die [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Für einen anderen Besitzer installieren

Wenn du eine Maschine für jemand anderen einrichtest (ein Familienmitglied, einen neuen Mitarbeiter, einen Käufer), solltest du die persönlichen Fragen nicht in ihrem Namen beantworten. Drücke auf dem allerersten Bildschirm des Installers (der Tastaturauswahl) `Ctrl + C`, und Omarchy wird stattdessen anbieten, die Maschine für einen anderen Besitzer vorzubereiten.

Das System wird sofort installiert, aber die gesamte persönliche Einrichtung (Tastaturlayout, Benutzername, Passwort) wird verschoben, bis die Maschine zum ersten Mal startet. Das Laufwerk ist weiterhin verschlüsselt, und das Passwort, das der neue Besitzer bei diesem ersten Start wählt, wird auch zum Verschlüsselungspasswort.

Eine Maschine, die du bereits verwendet hast, kann auch ohne Neuinstallation übergeben werden. Siehe [Computer zurücksetzen](49-security.md).

### Unbeaufsichtigte Installationen

Die ISO kann auch völlig eigenständig installieren, ohne Tastatur und ohne Assistenten, wenn ihr ihre Konfiguration auf einem zweiten Laufwerk übergeben wird. So behandelst du Omarchy als Basis-Image für VMs und eine ganze Maschinenflotte. Siehe [unbeaufsichtigte Installationen](06-unattended-installs.md).

### Verschlüsselung

Es gibt keine Option, ohne Verschlüsselung zu installieren. Das ist die sichere, verantwortungsvolle Wahl für jeden Computer, der möglicherweise verloren gehen oder gestohlen werden kann. Du willst nicht, dass jemand mit Zugriff auf deine Hardware an deine Daten kommen kann!

Für eine Maschine, die starten muss, ohne dass jemand da ist, um das Festplattenpasswort einzugeben, wie eine Remote-Maschine oder eine, die du einem Agenten übergeben hast, aktiviere stattdessen [Passwordless login](49-security.md#passwordless-login).

### Hilfe, wenn du nicht weiterkommst

Wenn du nicht weiterkommst, findest du im Kanal _#omarchy-help_ auf [dem Community-Discord](https://omarchy.org/discord) normalerweise jemanden, der bereit ist zu helfen.
