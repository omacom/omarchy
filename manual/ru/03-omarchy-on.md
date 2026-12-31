# Поддерживаемое оборудование и виртуальные машины

На ПК с процессором Intel или AMD Omarchy устанавливают с помощью x86 ISO, как описано в [Установка Omarchy](02-getting-started.md). Эта глава охватывает всё остальное: машины на ARM и Mac, которые поддерживает Omarchy, как попробовать её в виртуальной машине и проекты сообщества, которые развивают её дальше.

## Поддерживаемые устройства

| Устройство | Как установить | Примечания |
| --- | --- | --- |
| Mac с Apple Silicon (M1, M2, M3 и MacBook Neo) | Из macOS, рядом с macOS | См. [Omarchy для Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac с Intel | x86 ISO | Заменяет macOS. См. [Mac с Intel](05-mac-support.md#intel-macs) |
| Ноутбуки NVIDIA RTX Spark | ARM ISO | См. [ниже](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | См. [ниже](#nvidia-dgx-spark) |
| Ноутбуки Snapdragon | Snapdragon ISO | См. [ниже](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth и дисплеи с разрешением до 1440p |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 и Dell XPS 16 Creator Edition поддерживаются полностью. Устанавливайте с помощью ARM ISO, как в [Установка Omarchy](02-getting-started.md).

Сначала обновите прошивку ноутбука: на предрелизной прошивке GPU NVIDIA не может запуститься, и рабочий стол вместо него рисует процессор.

### NVIDIA DGX Spark

На DGX Spark работает полный рабочий стол Omarchy, так что он может быть вашим повседневным компьютером, а также машиной для [локальных моделей](32-ai.md#local-models). Устанавливайте с помощью ARM ISO. На этом устройстве отключены режим ожидания и гибернация, см. [питание, сон и гибернация](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Устанавливайте с помощью Snapdragon ISO. Omarchy устанавливает прошивку звука, батареи и графики для вашей модели, так что всё работает даже на машине, на которой никогда не было Windows.

Флагманский выбор — **ASUS Zenbook A14** и **Zenbook A16**, а сразу за ними идёт **Lenovo Yoga Slim 7x**. Все проверенные модели:

| Поколение | Модели |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) и Zenbook A16; HP OmniBook Ultra 14 и OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 и Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" и 15") и Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 и S 16, и ProArt PZ13; Dell XPS 13 9345 (включая Googlebook) и Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 и OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x и IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" и 15"), Surface Pro 11 и Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" и 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Подробнее см. [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

На Raspberry Pi 4 Model B Omarchy запускается с ARM ISO, с Bluetooth и дисплеями с разрешением до 1440p.

## Виртуальные машины

Виртуальная машина (VM) позволяет попробовать Omarchy внутри операционной системы, которой вы уже пользуетесь, без установки чего-либо на диск.

| Где | Как |
| --- | --- |
| Mac с Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) запускает Omarchy в виртуальной машине на любом Mac с Apple Silicon и macOS 15 или новее, без необходимости что-либо разбивать на разделы или устанавливать рядом с macOS |
| VirtualBox | [Omarchy можно запустить и внутри неё](https://github.com/omacom/omarchy/discussions/176), но производительность, вероятно, будет не очень |
| VMware Workstation на Windows 11 | [Omarchy настраивали и внутри неё](https://github.com/omacom/omarchy/discussions/572) |

Вы также можете попробовать Omarchy на настоящем ПК без установки: нажмите `Space` на экране приветствия установщика, как описано в [Установка Omarchy](02-getting-started.md).

## Проекты сообщества

Их сделали участники сообщества, а не сама Omarchy.

### Steam Deck

Steam Deck работает на Arch, а значит, вы можете запустить Omarchy на своём Steam Deck. У Altynbek Orumbayev есть [полный скрипт установки и объяснение, как это сделать](https://github.com/aorumbayev/deckarchy). Ну разве не круто!

### NixOS

Omarchy — это, по сути, Arch + Hyprland, но Henry Sipp [перенёс суть этой настройки на NixOS](https://github.com/henrysipp/omarchy-nix). Так что если вы уже nix-pilled, вот хорошая отправная точка. Он может как поспевать за последними изменениями Omarchy, так и нет, но всё равно это довольно круто!

## Что-то ещё!

Если вы пытаетесь запустить Omarchy на конфигурации, которая здесь не описана, присоединяйтесь к каналу #omarchy-on-other на [Discord сообщества](https://discord.gg/tXFUdasqhY).
