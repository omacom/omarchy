# Поддерживаемое оборудование и виртуальные машины

На ПК с процессором Intel или AMD вы устанавливаете Omarchy с помощью x86 ISO, как описано в [Установка Omarchy](02-getting-started.md). В этой главе рассматривается всё остальное: поддерживаемые Omarchy машины на ARM и Mac, как попробовать её в виртуальной машине, а также проекты сообщества, которые развивают её дальше.

## Поддерживаемые машины

| Машина | Как установить | Примечания |
| --- | --- | --- |
| Mac с Apple Silicon (M1, M2, M3 и MacBook Neo) | Из macOS, рядом с macOS | См. [Omarchy для Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac с Intel | x86 ISO | Заменяет macOS. См. [Mac с Intel](05-mac-support.md#intel-macs) |
| Ноутбуки NVIDIA RTX Spark | ARM ISO | См. [ниже](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | См. [ниже](#nvidia-dgx-spark) |
| Ноутбуки Snapdragon | Snapdragon ISO | См. [ниже](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth и дисплеи с разрешением до 1440p |

### Ноутбуки NVIDIA RTX Spark

ASUS ProArt P14 и Dell XPS 16 Creator Edition полностью поддерживаются. Устанавливайте с помощью ARM ISO, как описано в [Установка Omarchy](02-getting-started.md).

Сначала обновите прошивку ноутбука: на предрелизной прошивке NVIDIA GPU не может запуститься, и рабочий стол вместо него отрисовывает процессор.

### NVIDIA DGX Spark

На DGX Spark работает полный рабочий стол Omarchy, поэтому он может быть вашим повседневным компьютером, а также машиной для [локальных моделей](32-ai.md#local-models). Устанавливайте с помощью ARM ISO. На этой машине отключены приостановка и гибернация, см. [питание, сон и гибернация](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Ноутбуки Snapdragon

Устанавливайте с помощью Snapdragon ISO. Omarchy устанавливает для вашей модели прошивку для звука, батареи и графики, поэтому всё работает даже на машине, на которой никогда не было Windows.

| Насколько хорошо | Модели |
| --- | --- |
| Лучше всего поддерживаются | ASUS Zenbook A14 и Zenbook A16 |
| Сразу следом | Lenovo Yoga Slim 7x |
| Также работают | ASUS Zenbook 14, Vivobook S 15 и S 16, а также ProArt PZ13; Lenovo IdeaPad Slim 5x и IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 и Surface Pro 11; HP OmniBook X 14 и OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Подробнее см. [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B работает с Omarchy из ARM ISO, с Bluetooth и дисплеями с разрешением до 1440p.

## Виртуальные машины

Виртуальная машина (VM) позволяет попробовать Omarchy внутри операционной системы, которой вы уже пользуетесь, без установки чего-либо на ваш диск.

| Где | Как |
| --- | --- |
| Mac с Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) запускает Omarchy в виртуальной машине на любом Mac с Apple Silicon под управлением macOS 15 или новее, без необходимости делить диск на разделы или устанавливать что-либо рядом с macOS |
| VirtualBox | [Omarchy можно запустить и внутри него](https://github.com/omacom/omarchy/discussions/176), но производительность, вероятно, будет неважной |
| VMware Workstation на Windows 11 | [Omarchy также настраивали внутри него](https://github.com/omacom/omarchy/discussions/572) |

Вы также можете попробовать Omarchy на реальном ПК без установки: нажмите `Space` на экране приветствия установщика, как описано в [Установка Omarchy](02-getting-started.md).

## Проекты сообщества

Их создают члены сообщества, а не сама Omarchy.

### Steam Deck

Steam Deck работает на Arch, а значит, вы можете запустить Omarchy на своём Steam Deck. У Altynbek Orumbayev есть [полный скрипт настройки и объяснение, как это сделать](https://github.com/aorumbayev/deckarchy). Ну разве не круто!

### NixOS

Omarchy — это по сути Arch + Hyprland, но Henry Sipp [перенёс суть этой конфигурации на NixOS](https://github.com/henrysipp/omarchy-nix). Так что если вы nix-pilled, вот хорошая отправная точка. Возможно, она будет успевать за последними изменениями Omarchy, а возможно, и нет, но всё равно это довольно круто!

## Что-то ещё!

Если вы пытаетесь запустить Omarchy в конфигурации, которая здесь не описана, присоединяйтесь к каналу #omarchy-on-other на [Discord сообщества](https://discord.gg/tXFUdasqhY).
