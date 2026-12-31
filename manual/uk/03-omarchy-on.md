# Підтримуване обладнання та віртуальні машини

На ПК з процесором Intel або AMD ви встановлюєте Omarchy за допомогою x86 ISO, як описано у [Встановлення Omarchy](02-getting-started.md). У цьому розділі розглянуто все інше: машини на ARM і комп’ютери Mac, які підтримує Omarchy, способи спробувати її у віртуальній машині та проєкти спільноти, які розвивають її далі.

## Підтримувані машини

| Машина | Як встановити | Примітки |
| --- | --- | --- |
| Комп’ютери Mac з Apple Silicon (M1, M2, M3 і MacBook Neo) | З macOS, поруч із macOS | Див. [Omarchy для Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Комп’ютери Mac з Intel | x86 ISO | Замінює macOS. Див. [Mac з Intel](05-mac-support.md#intel-macs) |
| Ноутбуки NVIDIA RTX Spark | ARM ISO | Див. [нижче](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Див. [нижче](#nvidia-dgx-spark) |
| Ноутбуки Snapdragon | Snapdragon ISO | Див. [нижче](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth і дисплеї до 1440p |

### Ноутбуки NVIDIA RTX Spark

ASUS ProArt P14 і Dell XPS 16 Creator Edition повністю підтримуються. Встановлюйте за допомогою ARM ISO, як описано у [Встановлення Omarchy](02-getting-started.md).

Спочатку оновіть прошивку ноутбука: на передрелізній прошивці NVIDIA GPU не може запуститися, і робочий стіл натомість малює процесор.

### NVIDIA DGX Spark

На DGX Spark працює повноцінний робочий стіл Omarchy, тож він може бути вашим повсякденним комп’ютером, а також машиною для [локальних моделей](32-ai.md#local-models). Встановлюйте за допомогою ARM ISO. На цій машині вимкнено призупинення та глибокий сон, див. [живлення, сон і глибокий сон](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Ноутбуки Snapdragon

Встановлюйте за допомогою Snapdragon ISO. Omarchy встановлює прошивки звуку, акумулятора та графіки для вашої моделі, тож усе працює навіть на машині, на якій ніколи не було Windows.

Флагманський вибір — **ASUS Zenbook A14** і **Zenbook A16**, а одразу за ними йде **Lenovo Yoga Slim 7x**. Усі перевірені моделі:

| Покоління | Моделі |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) і Zenbook A16; HP OmniBook Ultra 14 і OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) і IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8\" і 15\") і Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 і S 16 і ProArt PZ13; Dell XPS 13 9345 (зокрема Googlebook) і Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 і OmniBook 3 (14-hz0 і 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x і IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8\" і 15\"), Surface Pro 11 і Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14\" і 16\" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Більше див. на [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B запускає Omarchy з ARM ISO, з Bluetooth і дисплеями до 1440p.

## Віртуальні машини

Віртуальна машина (VM) дає змогу спробувати Omarchy всередині операційної системи, яку ви вже використовуєте, без встановлення будь-чого на диск.

| Де | Як |
| --- | --- |
| Mac з Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) запускає Omarchy у віртуальній машині на будь-якому комп’ютері Mac з Apple Silicon і macOS 15 або новішою версією, і нічого не треба розбивати на розділи чи встановлювати поруч із macOS |
| VirtualBox | [Omarchy можна запустити і всередині нього](https://github.com/omacom/omarchy/discussions/176), але продуктивність, імовірно, буде не дуже |
| VMware Workstation на Windows 11 | [Omarchy також налаштовували всередині нього](https://github.com/omacom/omarchy/discussions/572) |

Ви також можете спробувати Omarchy на справжньому ПК без встановлення: натисніть `Space` на екрані привітання інсталятора, як описано у [Встановлення Omarchy](02-getting-started.md).

## Проєкти спільноти

Їх створюють учасники спільноти, а не сама Omarchy.

### Steam Deck

Steam Deck працює на Arch, а це означає, що ви можете запустити Omarchy на своєму Steam Deck. Altynbek Orumbayev має [повний скрипт налаштування та пояснення, як це зробити](https://github.com/aorumbayev/deckarchy). Ну хіба це не круто!

### NixOS

Omarchy — це насправді Arch + Hyprland, але Henry Sipp [переніс суть цього налаштування на NixOS](https://github.com/henrysipp/omarchy-nix). Тож якщо ви вже підсіли на Nix, ось гарна відправна точка. Він може лишатися актуальним щодо останніх змін Omarchy, а може й ні, але все одно це доволі круто!

## Щось інше!

Якщо ви намагаєтеся запустити Omarchy на конфігурації, якої тут не описано, приєднуйтеся до каналу #omarchy-on-other у [Discord спільноти](https://discord.gg/tXFUdasqhY).
