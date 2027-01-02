# Поддерживаемое оборудование и виртуальные машины

На ПК с процессором Intel или AMD Omarchy устанавливают с помощью x86 ISO, как описано в [Установка Omarchy](02-getting-started.md). В этой главе — всё остальное: машины на ARM и Mac, которые поддерживает Omarchy, и как попробовать её в виртуальной машине.

## Поддерживаемые машины

| Машина | Как установить | Примечания |
| --- | --- | --- |
| Mac с Apple Silicon (M1, M2, M3 и MacBook Neo) | Из macOS, рядом с macOS | См. [Omarchy для Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac с Intel | x86 ISO | Заменяет macOS. См. [Mac с Intel](05-mac-support.md#intel-macs) |
| Ноутбуки NVIDIA RTX Spark | ARM ISO | См. [ниже](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | См. [ниже](#nvidia-dgx-spark) |
| Ноутбуки Snapdragon | Snapdragon ISO | См. [ниже](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth и дисплеи с разрешением до 1440p |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 и Dell XPS 16 Creator Edition полностью поддерживаются. Устанавливайте с помощью ARM ISO, как в [Установка Omarchy](02-getting-started.md). Мы работаем над тем, чтобы скоро сертифицировать и машины RTX Spark от MSI, Lenovo и HP.

Сначала обновите прошивку ноутбука: на предрелизной прошивке GPU NVIDIA не сможет запуститься, и рабочий стол вместо него будет отрисовывать процессор.

### NVIDIA DGX Spark

DGX Spark запускает полный рабочий стол Omarchy, так что он может быть вашим повседневным компьютером, а также машиной для [локальных моделей](32-ai.md#local-models). Устанавливайте с помощью ARM ISO. Режим ожидания и гибернация на этой машине отключены, см. [питание, сон и гибернация](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Устанавливайте с помощью Snapdragon ISO. Omarchy устанавливает прошивку звука, батареи и графики для вашей модели, так что всё работает даже на машине, на которой никогда не было Windows.

Лучший выбор — **ASUS Zenbook A14** и **Zenbook A16**, а также **Lenovo Yoga Slim 7x**. Все проверенные модели:

| Поколение | Модели |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) и Zenbook A16; HP OmniBook Ultra 14 и OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) и IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" и 15") и Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 и S 16, и ProArt PZ13; Dell XPS 13 9345 (включая Googlebook) и Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 и OmniBook 3 (14-hz0 и 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x и IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" и 15"), Surface Pro 11 и Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" и 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Подробнее см. [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B запускает Omarchy с ARM ISO, с Bluetooth и дисплеями с разрешением до 1440p.

## Виртуальные машины

Виртуальная машина (VM) позволяет попробовать Omarchy внутри операционной системы, которой вы уже пользуетесь, без установки чего-либо на диск.

| Где | Как |
| --- | --- |
| Mac с Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) запускает Omarchy в виртуальной машине на любом Mac с Apple Silicon и macOS 15 или новее, и ничего не нужно разбивать на разделы или устанавливать рядом с macOS |
| VirtualBox | [Omarchy можно запустить и внутри неё](https://github.com/omacom/omarchy/discussions/176), но производительность, скорее всего, будет неважной |
| VMware Workstation на Windows 11 | [Omarchy устанавливали и внутри неё](https://github.com/omacom/omarchy/discussions/572) |

Уже на Omarchy? Omamox запускает внутри неё дополнительные машины Omarchy, что удобно, чтобы что-то попробовать или дать агенту собственный компьютер. Установите его командой `omarchy pkg add omamox`, затем запустите `omarchy vm open`.

Вы также можете попробовать Omarchy на реальном ПК без установки: нажмите `Space` на экране приветствия установщика, как описано в [Установка Omarchy](02-getting-started.md).

## Что-то ещё!

Если вы пытаетесь запустить Omarchy на конфигурации, которая здесь не описана, заходите в канал #omarchy-on-other на [Discord сообщества](https://discord.gg/tXFUdasqhY).
