# Поддерживаемое оборудование и виртуальные машины

На ПК с процессором Intel или AMD вы устанавливаете Omarchy с помощью x86 ISO, как описано в разделе [Установка Omarchy](02-getting-started.md). В этой главе рассказано обо всём остальном: о машинах на ARM и Mac, которые поддерживает Omarchy, о том, как попробовать её в виртуальной машине, и о проектах сообщества, которые идут ещё дальше.

## Поддерживаемые машины

| Машина | Как установить | Примечания |
| --- | --- | --- |
| Компьютеры Mac на Apple Silicon (M1, M2, M3 и MacBook Neo) | Из macOS, рядом с macOS | См. [Omarchy для Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Компьютеры Mac на Intel | x86 ISO | Заменяет macOS. См. [Компьютеры Mac на Intel](05-mac-support.md#intel-macs) |
| Ноутбуки NVIDIA RTX Spark | ARM ISO | См. [ниже](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | См. [ниже](#nvidia-dgx-spark) |
| Ноутбуки на Snapdragon | Snapdragon ISO | См. [ниже](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth и дисплеи с разрешением до 1440p |

### Ноутбуки NVIDIA RTX Spark

ASUS ProArt P14 и Dell XPS 16 Creator Edition поддерживаются полностью. Устанавливайте с помощью ARM ISO, как в разделе [Установка Omarchy](02-getting-started.md).

Сначала обновите прошивку ноутбука: на предрелизной прошивке NVIDIA GPU не может запуститься, и рабочий стол отрисовывает процессор.

### NVIDIA DGX Spark

На DGX Spark работает полноценный рабочий стол Omarchy, так что он может быть вашим повседневным компьютером, а также машиной для [локальных моделей](32-ai.md#local-models). Устанавливайте с помощью ARM ISO. Режим ожидания и гибернация на этой машине отключены, см. [питание, сон и гибернация](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Ноутбуки на Snapdragon

Устанавливайте с помощью Snapdragon ISO. Omarchy устанавливает прошивку звука, батареи и графики для вашей модели, так что всё работает даже на машине, на которой никогда не было Windows.

Флагманский выбор — **ASUS Zenbook A14** и **Zenbook A16**, а сразу за ними — **Lenovo Yoga Slim 7x**. Все проверенные модели:

| Поколение | Модели |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) и Zenbook A16; HP OmniBook Ultra 14 и OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) и IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" и 15") и Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 и S 16, а также ProArt PZ13; Dell XPS 13 9345 (включая Googlebook) и Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 и OmniBook 3 (14-hz0 и 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x и IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" и 15"), Surface Pro 11 и Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" и 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Подробнее см. [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

На Raspberry Pi 4 Model B Omarchy запускается с ARM ISO, с Bluetooth и дисплеями с разрешением до 1440p.

## Виртуальные машины

Виртуальная машина (VM) позволяет попробовать Omarchy внутри операционной системы, которой вы уже пользуетесь, и ничего не устанавливать на диск.

| Где | Как |
| --- | --- |
| Mac на Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) запускает Omarchy в виртуальной машине на любом Mac на Apple Silicon с macOS 15 или новее, и ничего не нужно разбивать на разделы или устанавливать рядом с macOS |
| VirtualBox | [Omarchy можно запустить и внутри него](https://github.com/omacom/omarchy/discussions/176), но производительность, вероятно, будет не очень |
| VMware Workstation на Windows 11 | [Omarchy настраивали и внутри него](https://github.com/omacom/omarchy/discussions/572) |

Вы также можете попробовать Omarchy на настоящем ПК без установки: нажмите `Space` на экране приветствия установщика, как описано в разделе [Установка Omarchy](02-getting-started.md).

## Проекты сообщества

Их сделали участники сообщества, а не сама Omarchy.

### Steam Deck

Steam Deck работает на Arch, а значит, вы можете запустить Omarchy на своём Steam Deck. У Altynbek Orumbayev есть [полный скрипт установки и объяснение, как это сделать](https://github.com/aorumbayev/deckarchy). Ну разве не круто!

### NixOS

Omarchy — это, по сути, Arch + Hyprland, но Henry Sipp [перенёс суть этой конфигурации на NixOS](https://github.com/henrysipp/omarchy-nix). Так что, если вы подсели на nix, вот хорошая отправная точка. Она может как поспевать за последними изменениями Omarchy, так и не поспевать, но всё равно это довольно круто!

## Что-то ещё!

Если вы пытаетесь запустить Omarchy на конфигурации, которая здесь не описана, присоединяйтесь к каналу #omarchy-on-other на [Discord сообщества](https://discord.gg/tXFUdasqhY).
