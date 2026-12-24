# Підтримуване обладнання та віртуальні машини

На ПК з процесором Intel або AMD ви встановлюєте Omarchy за допомогою x86 ISO, як описано в розділі [Встановлення Omarchy](02-getting-started.md). У цьому розділі йдеться про все інше: машини на ARM та Mac, які підтримує Omarchy, як спробувати її у віртуальній машині та проєкти спільноти, які йдуть далі.

## Підтримувані машини

| Машина | Як встановити | Примітки |
| --- | --- | --- |
| Mac на Apple Silicon (M1, M2, M3 та MacBook Neo) | З macOS, поряд із macOS | Див. [Omarchy для Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac на Intel | x86 ISO | Замінює macOS. Див. [Mac на Intel](05-mac-support.md#intel-macs) |
| Ноутбуки NVIDIA RTX Spark | ARM ISO | Див. [нижче](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Див. [нижче](#nvidia-dgx-spark) |
| Ноутбуки Snapdragon | Snapdragon ISO | Див. [нижче](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth і дисплеї до 1440p |

### Ноутбуки NVIDIA RTX Spark

ASUS ProArt P14 і Dell XPS 16 Creator Edition підтримуються повністю. Встановлюйте за допомогою ARM ISO, як у розділі [Встановлення Omarchy](02-getting-started.md).

Спочатку оновіть прошивку ноутбука: на передрелізній прошивці графічний процесор NVIDIA не може запуститися, і робочий стіл малює процесор.

### NVIDIA DGX Spark

DGX Spark запускає повноцінний робочий стіл Omarchy, тож він може бути вашим повсякденним комп'ютером, а також машиною для [локальних моделей](32-ai.md#local-models). Встановлюйте за допомогою ARM ISO. На цій машині вимкнено призупинення та гібернацію, див. [живлення, сон і гібернація](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Ноутбуки Snapdragon

Встановлюйте за допомогою Snapdragon ISO. Omarchy встановлює прошивки звуку, акумулятора та графіки для вашої моделі, тож усе працює навіть на машині, на якій ніколи не стояла Windows.

| Наскільки добре | Моделі |
| --- | --- |
| Найкраща підтримка | ASUS Zenbook A14 і Zenbook A16 |
| Одразу за ними | Lenovo Yoga Slim 7x |
| Також працюють | ASUS Zenbook 14, Vivobook S 15 і S 16 та ProArt PZ13; Lenovo IdeaPad Slim 5x і IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 і Surface Pro 11; HP OmniBook X 14 і OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Докладніше див. на [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B запускає Omarchy з ARM ISO, з Bluetooth і дисплеями до 1440p.

## Віртуальні машини

Віртуальна машина (VM) дає змогу спробувати Omarchy всередині операційної системи, якою ви вже користуєтеся, нічого не встановлюючи на диск.

| Де | Як |
| --- | --- |
| Mac на Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) запускає Omarchy у віртуальній машині на будь-якому Mac на Apple Silicon з macOS 15 або новішою, і нічого не треба розбивати на розділи чи встановлювати поряд із macOS |
| VirtualBox | [Omarchy можна запустити й усередині нього](https://github.com/omacom/omarchy/discussions/176), але продуктивність, імовірно, буде не дуже |
| VMware Workstation на Windows 11 | [Omarchy налаштовували й усередині нього](https://github.com/omacom/omarchy/discussions/572) |

Ви також можете спробувати Omarchy на справжньому ПК, не встановлюючи її: натисніть `Space` на екрані привітання інсталятора, як описано в розділі [Встановлення Omarchy](02-getting-started.md).

## Проєкти спільноти

Їх створюють члени спільноти, а не сама Omarchy.

### Steam Deck

Steam Deck працює на Arch, а це означає, що ви можете запустити Omarchy на своєму Steam Deck. Altynbek Orumbayev має [повний скрипт налаштування та пояснення, як це зробити](https://github.com/aorumbayev/deckarchy). Ну хіба не круто!

### NixOS

Omarchy — це насправді Arch + Hyprland, але Henry Sipp [переніс суть цього налаштування на NixOS](https://github.com/henrysipp/omarchy-nix). Тож якщо ви вже nix-підсаджені, ось вам добра відправна точка. Може, він і встигає за останніми змінами Omarchy, а може, й ні, але все одно це доволі круто!

## Щось інше!

Якщо ви намагаєтеся запустити Omarchy на конфігурації, не розглянутій тут, долучайтеся до каналу #omarchy-on-other у [Discord спільноти](https://discord.gg/tXFUdasqhY).
