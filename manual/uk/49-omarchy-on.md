# Omarchy на...

### Маки на Apple Silicon

Omarchy для Apple Silicon працює на маках M1, M2 та M3 і MacBook Neo та встановлюється поряд із macOS. Див. [Omarchy для Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) у розділі про підтримку Mac.

### Спробуйте Omarchy на Mac

[Спробуйте Omarchy](https://github.com/omacom/try-omarchy) запускає Omarchy у віртуальній машині на будь-якому Mac на Apple Silicon з macOS 15 або новішою, без потреби щось розбивати на розділи чи встановлювати поряд із macOS.

### Ноутбуки NVIDIA RTX Spark

ASUS ProArt P14 та Dell XPS 16 Creator Edition повністю підтримуються. Встановлюйте за допомогою ARM ISO, як у [Початок роботи](02-getting-started.md). Спочатку оновіть прошивку ноутбука: на передрелізній прошивці NVIDIA GPU не може запуститися, і стільницю замість нього малює процесор.

### NVIDIA DGX Spark

На DGX Spark працює повна стільниця Omarchy, тож він може бути вашим повсякденним комп’ютером, а також машиною для [локальних моделей](17-ai.md#local-models). Встановлюйте за допомогою ARM ISO.

### Ноутбуки Snapdragon

Встановлюйте за допомогою Snapdragon ISO. Найкраще підтримуються ASUS Zenbook A14 та Zenbook A16, а Lenovo Yoga Slim 7x — одразу за ними. Ці теж працюють: ASUS Zenbook 14, Vivobook S 15 та S 16, а також ProArt PZ13; Lenovo IdeaPad Slim 5x та IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 та Surface Pro 11; HP OmniBook X 14 та OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; і Anduril BlueChip. Детальніше див. [Are We ARM Yet?](https://arewearmyet.com/).

Omarchy встановлює прошивку звуку, акумулятора та графіки для вашої моделі, тож усе працює навіть на машині, на якій ніколи не було Windows.

### Raspberry Pi 4

Raspberry Pi 4 Model B запускає Omarchy з ARM ISO, з Bluetooth та дисплеями до 1440p.

### VirtualBox

VirtualBox — популярний засіб запуску VM. [Ви можете запустити Omarchy і в ньому](https://github.com/omacom/omarchy/discussions/176). Але продуктивність, імовірно, буде не дуже.

### VMware Workstation на Windows 11

Ще один популярний засіб запуску VM для Windows. [Omarchy налаштовували і в ньому](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck працює на Arch, а отже, ви можете запустити Omarchy на своєму Steam Deck. В Altynbek Orumbayev є [повний скрипт налаштування та пояснення, як це зробити](https://github.com/aorumbayev/deckarchy). Ну хіба не круто!

### NixOS

Omarchy — це насправді Arch + Hyprland, але Henry Sipp [портував суть цього налаштування на NixOS](https://github.com/henrysipp/omarchy-nix). Тож якщо ви вже підсіли на nix, це гарна відправна точка. Він може оновлюватися слідом за останніми змінами Omarchy, а може й ні, але все одно це досить круто!

### Щось інше!

Якщо ви намагаєтеся запустити Omarchy на конфігурації, відмінній від типової, вам варто приєднатися до каналу #omarchy-on-other у [Discord нашої спільноти](https://discord.gg/tXFUdasqhY).
