# Підтримуване обладнання та віртуальні машини

На ПК із процесором Intel або AMD ви встановлюєте Omarchy з x86 ISO, як описано в [Встановлення Omarchy](02-getting-started.md). Цей розділ охоплює все інше: машини ARM і Mac, які підтримує Omarchy, як спробувати її у віртуальній машині та проєкти спільноти, які розвивають її далі.

## Підтримувані машини

| Машина | Як встановити | Примітки |
| --- | --- | --- |
| Mac із Apple Silicon (M1, M2, M3 та MacBook Neo) | З macOS, поряд із macOS | Див. [Omarchy для Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac із Intel | x86 ISO | Замінює macOS. Див. [Mac із Intel](05-mac-support.md#intel-macs) |
| Ноутбуки NVIDIA RTX Spark | ARM ISO | Див. [нижче](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Див. [нижче](#nvidia-dgx-spark) |
| Ноутбуки Snapdragon | Snapdragon ISO | Див. [нижче](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth і дисплеї до 1440p |

### Ноутбуки NVIDIA RTX Spark

ASUS ProArt P14 і Dell XPS 16 Creator Edition повністю підтримуються. Встановлюйте з ARM ISO, як описано в [Встановлення Omarchy](02-getting-started.md).

Спочатку оновіть прошивку ноутбука: на передрелізній прошивці GPU NVIDIA не може запуститися, і робочий стіл малюється процесором замість нього.

### NVIDIA DGX Spark

DGX Spark запускає повноцінний робочий стіл Omarchy, тож він може бути вашим повсякденним комп’ютером, а також машиною для [локальних моделей](32-ai.md#local-models). Встановлюйте з ARM ISO. Призупинення та гібернацію на цій машині вимкнено, див. [живлення, сон і гібернація](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Ноутбуки Snapdragon

Встановлюйте зі Snapdragon ISO. Omarchy встановлює прошивку звуку, акумулятора та графіки для вашої моделі, тож вона працює навіть на машині, на якій ніколи не стояла Windows.

Флагманський вибір — **ASUS Zenbook A14** і **Zenbook A16**, а просто за ними — **Lenovo Yoga Slim 7x**. Усі перевірені моделі:

| Покоління | Моделі |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) і Zenbook A16; HP OmniBook Ultra 14 і OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 і Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" і 15") і Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 і S 16, і ProArt PZ13; Dell XPS 13 9345 (включно з Googlebook) і Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 і OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x і IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" і 15"), Surface Pro 11 і Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" і 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Більше див. на [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B запускає Omarchy з ARM ISO, з Bluetooth і дисплеями до 1440p.

## Віртуальні машини

Віртуальна машина (VM) дає змогу спробувати Omarchy всередині операційної системи, якою ви вже користуєтеся, без встановлення чогось на ваш диск.

| Де | Як |
| --- | --- |
| Mac із Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) запускає Omarchy у віртуальній машині на будь-якому Mac із Apple Silicon з macOS 15 чи новішою, без потреби розбивати диск на розділи чи щось встановлювати поряд із macOS |
| VirtualBox | [Omarchy можна запустити й усередині неї](https://github.com/omacom/omarchy/discussions/176), але продуктивність, ймовірно, буде не дуже |
| VMware Workstation на Windows 11 | [Omarchy налаштовували й усередині неї також](https://github.com/omacom/omarchy/discussions/572) |

Ви також можете спробувати Omarchy на справжньому ПК без встановлення: натисніть `Space` на вітальному екрані інсталятора, як описано в [Встановлення Omarchy](02-getting-started.md).

## Проєкти спільноти

Це зроблено членами спільноти, а не самим Omarchy.

### Steam Deck

Steam Deck працює на Arch, а це означає, що ви можете запустити Omarchy на своєму Steam Deck. Altynbek Orumbayev має [повний скрипт налаштування та пояснення, як це зробити](https://github.com/aorumbayev/deckarchy). Ну хіба не круто!

### NixOS

Omarchy — це насправді Arch + Hyprland, але Henry Sipp [переніс суть цього налаштування на NixOS](https://github.com/henrysipp/omarchy-nix). Тож якщо ви вже nix-pilled, ось добра відправна точка. Вона може залишатися актуальною до останніх змін Omarchy, а може й ні, але вона все одно доволі крута!

## Щось інше!

Якщо ви намагаєтеся запустити Omarchy на конфігурації, якої тут не охоплено, долучайтеся до каналу #omarchy-on-other у [Discord спільноти](https://discord.gg/tXFUdasqhY).
