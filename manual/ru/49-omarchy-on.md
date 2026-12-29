# Omarchy на...

### Маки с Apple Silicon

Omarchy для Apple Silicon работает на маках с M1, M2 и M3, а также на MacBook Neo, и устанавливается рядом с macOS. См. [Omarchy для Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) в главе о поддержке Mac.

### Попробуйте Omarchy на Mac

[Try Omarchy](https://github.com/omacom/try-omarchy) запускает Omarchy в виртуальной машине на любом маке с Apple Silicon и macOS 15 или новее — ничего не нужно разбивать на разделы или устанавливать рядом с macOS.

### Ноутбуки с NVIDIA RTX Spark

ASUS ProArt P14 и Dell XPS 16 Creator Edition поддерживаются полностью. Устанавливайте с ARM ISO, как описано в [Начало работы](02-getting-started.md). Сначала обновите прошивку ноутбука: на предрелизной прошивке NVIDIA GPU не может запуститься, и рабочий стол вместо него рисует процессор.

### NVIDIA DGX Spark

На DGX Spark работает полный рабочий стол Omarchy, так что он может быть вашим повседневным компьютером, а также машиной для [локальных моделей](17-ai.md#local-models). Устанавливайте с ARM ISO.

### Ноутбуки на Snapdragon

Устанавливайте с Snapdragon ISO. Лучше всего поддерживаются ASUS Zenbook A14 и Zenbook A16, а сразу за ними — Lenovo Yoga Slim 7x. Работают и эти: ASUS Zenbook 14, Vivobook S 15 и S 16, а также ProArt PZ13; Lenovo IdeaPad Slim 5x и IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 и Surface Pro 11; HP OmniBook X 14 и OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; и Anduril BlueChip. Подробнее см. [Are We ARM Yet?](https://arewearmyet.com/).

Omarchy устанавливает прошивку звука, батареи и графики для вашей модели, так что всё работает даже на машине, на которой никогда не было Windows.

### Raspberry Pi 4

На Raspberry Pi 4 Model B Omarchy работает с ARM ISO, с Bluetooth и дисплеями до 1440p.

### VirtualBox

VirtualBox — популярная программа для запуска VM. [Omarchy можно запустить и внутри неё](https://github.com/omacom/omarchy/discussions/176). Но производительность, скорее всего, будет не очень.

### VMware Workstation на Windows 11

Ещё одна популярная программа для запуска VM под Windows. [Omarchy настраивали и внутри неё](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck работает на Arch, а значит, Omarchy можно запустить и на вашем Steam Deck. У Altynbek Orumbayev есть [полный скрипт установки и объяснение, как это сделать](https://github.com/aorumbayev/deckarchy). Ну разве не круто!

### NixOS

Omarchy — это, по сути, Arch + Hyprland, но Henry Sipp [перенёс суть этой конфигурации на NixOS](https://github.com/henrysipp/omarchy-nix). Так что если вы уже приняли nix-таблетку, вот хорошая отправная точка. Она может как успевать за последними изменениями Omarchy, так и не успевать, но всё равно это довольно круто!

### Что-то ещё!

Если вы пытаетесь запустить Omarchy на конфигурации, отличной от стандартной, заходите в канал #omarchy-on-other в [нашем Discord сообщества](https://discord.gg/tXFUdasqhY).
