# Unterstützte Hardware & virtuelle Maschinen

Auf einem PC mit einem Intel- oder AMD-Prozessor installierst du Omarchy mit der x86 ISO, wie in [Omarchy installieren](02-getting-started.md) beschrieben. Dieses Kapitel behandelt alles andere: die ARM-Maschinen und Macs, die Omarchy unterstützt, und wie du es in einer virtuellen Maschine ausprobieren kannst.

## Unterstützte Maschinen

| Maschine | Installation | Hinweise |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3 und der MacBook Neo) | Von macOS aus, neben macOS | Siehe [Omarchy für Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | x86 ISO | Ersetzt macOS. Siehe [Intel Macs](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark-Laptops | ARM ISO | Siehe [unten](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Siehe [unten](#nvidia-dgx-spark) |
| Snapdragon-Laptops | Snapdragon ISO | Siehe [unten](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth und Displays bis zu 1440p |

### NVIDIA RTX Spark-Laptops

Der ASUS ProArt P14 und die Dell XPS 16 Creator Edition werden vollständig unterstützt. Installiere mit der ARM ISO, wie in [Omarchy installieren](02-getting-started.md). Wir arbeiten daran, auch die RTX Spark-Maschinen von MSI, Lenovo und HP bald zu zertifizieren.

Aktualisiere zuerst die Firmware des Laptops: Mit Vorab-Firmware kann die NVIDIA GPU nicht starten, und der Desktop wird stattdessen vom Prozessor gezeichnet.

### NVIDIA DGX Spark

Auf dem DGX Spark läuft der vollständige Omarchy-Desktop, sodass er dein Alltagscomputer und gleichzeitig eine Box für [lokale Modelle](32-ai.md#local-models) sein kann. Installiere mit der ARM ISO. Standby und Ruhezustand sind auf dieser Maschine deaktiviert, siehe [Energie, Schlaf und Ruhezustand](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon-Laptops

Installiere mit der Snapdragon ISO. Omarchy installiert die Sound-, Akku- und Grafik-Firmware für dein Modell, sodass es selbst auf einer Maschine funktioniert, auf der noch nie Windows war.

Die Spitzengeräte sind das **ASUS Zenbook A14** und das **Zenbook A16** sowie das **Lenovo Yoga Slim 7x**. Alle verifizierten Modelle:

| Generation | Modelle |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) und Zenbook A16; HP OmniBook Ultra 14 und OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) und IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" und 15") und Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 und S 16 sowie ProArt PZ13; Dell XPS 13 9345 (einschließlich Googlebook) und Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 und OmniBook 3 (14-hz0 und 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x und IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" und 15"), Surface Pro 11 und Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" und 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Mehr dazu findest du unter [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Auf dem Raspberry Pi 4 Model B läuft Omarchy von der ARM ISO, mit Bluetooth und Displays bis zu 1440p.

## Virtuelle Maschinen

Mit einer virtuellen Maschine (VM) kannst du Omarchy innerhalb des Betriebssystems ausprobieren, das du bereits verwendest, ohne etwas auf deiner Festplatte zu installieren.

| Wo | Wie |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) führt Omarchy in einer virtuellen Maschine auf jedem Apple Silicon Mac mit macOS 15 oder neuer aus, ohne dass du etwas partitionieren oder neben macOS installieren musst |
| VirtualBox | [Du kannst Omarchy auch darin ausführen](https://github.com/omacom/omarchy/discussions/176), aber die Leistung wird wahrscheinlich nicht großartig sein |
| VMware Workstation on Windows 11 | [Omarchy wurde auch darin schon eingerichtet](https://github.com/omacom/omarchy/discussions/572) |

Du nutzt Omarchy bereits? Omamox führt weitere Omarchy-Maschinen darin aus, was praktisch ist, um etwas auszuprobieren oder einem Agenten einen eigenen Computer zu geben. Installiere es mit `omarchy pkg add omamox` und führe dann `omarchy vm open` aus.

Du kannst Omarchy auch auf einem echten PC ausprobieren, ohne es zu installieren: Drücke auf dem Willkommensbildschirm des Installers `Space`, wie in [Omarchy installieren](02-getting-started.md) beschrieben.

## Etwas anderes!

Wenn du versuchst, Omarchy auf einer Konfiguration zum Laufen zu bringen, die hier nicht abgedeckt ist, komm in den Kanal #omarchy-on-other auf [dem Community-Discord](https://discord.gg/tXFUdasqhY).
