# Ігри

Omarchy потрібен не лише для _пРоДуКтИвНоСтІ_, а й для розваг, а що може бути веселішим за ігри? Omarchy постачається з цілим набором ігрових можливостей — Steam і RetroArch для нативних і ретро-ігор, Epic Games Launcher, Battle.net, Lutris і Heroic для магазинів поза Steam, Moonlight для стрімінгу з ПК, Xbox Cloud Gaming + NVIDIA GeForce NOW для хмарних ігор, а також вічний Minecraft.

Завдяки неймовірній роботі Valve над [шаром сумісності Proton](https://en.wikipedia.org/wiki/Proton_(software)) тепер на Linux доступні десятки тисяч сучасних ігор, у які можна грати. О, а чи знали ви, що [Steam Deck](https://store.steampowered.com/steamdeck/) насправді працює на Arch!

Усі інсталятори ігор розташовані в розділі _Install > Gaming_ меню Omarchy (`Super + Space`). Якщо колись захочете скасувати одне з встановлень, скористайтеся _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris і Heroic пропонуються лише на машинах x86.

Поки гра у фокусі, курсор миші не заважає: він ховається за кілька секунд бездіяльності й повертається, коли ви рухаєте мишею. Зручно, коли граєте з контролером.

## Steam

Встановіть [Steam](https://store.steampowered.com/), вибравши _Install > Gaming > Steam_ у меню Omarchy (`Super + Space`).

Після встановлення ви зможете запускати Steam за допомогою `Super + Space`.

Зверніть увагу, що Steam може запускатися 10-20 секунд і не подаватиме жодних візуальних ознак того, що він завантажується.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Встановіть [Epic Games Launcher](https://launcher.epicgames.com/), вибравши _Install > Gaming > Epic Games_ у меню Omarchy (`Super + Space`).

### Fortnite

Fortnite працює на Omarchy у бета-версії Epic для Linux на ПК з Intel та AMD із налаштованим Secure Boot:

1. Налаштуйте [Secure Boot](48-security.md#secure-boot).
2. Встановіть Epic Games Launcher, увійдіть і встановіть Fortnite.
3. Запустіть Fortnite і виконайте всі підказки Easy Anti-Cheat.

Турніри в бета-версії для Linux поки недоступні. Див. [FAQ Epic про бета-версію для Linux](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Встановіть [RetroArch](https://www.retroarch.com/), вибравши _Install > Gaming > RetroArch_ у меню Omarchy (`Super + Space`). Він постачається з повним набором ядер libretro, тож усі класичні системи охоплено.

RetroArch повністю попередньо налаштовано з прекрасним шейдером CRT Royale для ідеального ретро-вигляду. Його меню — це піксель-арт захід сонця над неоновою сіткою, намальований у кольорах вашої поточної теми, з обкладинками поруч із кожною грою після того, як ви проскануєте свої ROM. Перемкніть тему — і меню підлаштується під час наступного запуску RetroArch.

Щоб почати:

1. Помістіть файли BIOS у `~/Games/bios`, а ROM — у `~/Games/roms`.
2. Запустіть RetroArch за допомогою `Super + Space` і введіть `retro`.
3. Проскануйте каталог `~/Games/roms` — і ви готові грати.

Ви також можете додати улюбленій грі окремий запис у панелі запуску застосунків за допомогою _Install > Gaming > RetroArch Game Launcher_, що дає змогу вибрати ядро й ROM і одразу перейти до гри з `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Встановіть вебзастосунок Xbox Cloud Gaming, вибравши _Install > Gaming > Xbox Cloud Gaming_ у меню Omarchy (`Super + Space`). Це «просто» вебзастосунок для сервісу, але він швидко запускається й чудово працює у 1080p.

Там, де сервіс доступний, Fortnite транслюється безкоштовно з обліковим записом Microsoft, а плани Game Pass із хмарною грою відкривають решту каталогу.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Встановіть хмарний ігровий сервіс [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), вибравши _Install > Gaming > NVIDIA GeForce NOW_ у меню Omarchy (`Super + Space`). Ще один чудовий спосіб грати в ігри, недоступні нативно на Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Встановіть Minecraft, вибравши _Install > Gaming > Minecraft_ у меню Omarchy (`Super + Space`).

Як і Steam, зверніть увагу, що після входу або запуску може знадобитися певний час, перш ніж з’явиться наступний екран, і під час очікування ви не отримуватимете жодного зворотного зв’язку.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Контролери Xbox

Контролери Xbox просто працюють. Підключіть один за допомогою USB-кабелю або з’єднайте його через Bluetooth (`Super + Ctrl + B`).

Якщо бездротовий контролер продовжує блимати після з’єднання, запустіть _Install > Gaming > Xbox Controllers_ у меню Omarchy (`Super + Space`), якщо він там є, потім забудьте контролер і з’єднайте його знову. Інші пристрої Bluetooth також може знадобитися з’єднати повторно.

Якщо ви встановили інше ядро або утримували ядро Omarchy від оновлень, _Install > Gaming > Xbox Controllers_ додає підтримку Bluetooth для використання з вимкненим Secure Boot. Щоб перейти на підписаний драйвер, поверніться лише до ядра Omarchy, дайте йому оновитися, а потім виконайте `omarchy install gaming xbox-controllers`.

## Moonlight (стрімінг ігор з ПК)

Встановіть [клієнт Moonlight](https://github.com/moonlight-stream/moonlight-qt), вибравши _Install > Gaming > Moonlight_ у меню Omarchy (`Super + Space`), і ви зможете транслювати ігри з ПК на Windows, де запущено [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Якщо обидві машини підключені дротом, стрім відчувається як локальна гра. Встановіть нативну роздільну здатність, 120Hz і максимальний бітрейт — і ви зможете грати в ігри лише для Windows, як-от Valorant або Call of Duty, зі свого робочого столу Omarchy.

Ви також можете перетворити машину з Omarchy на хост, виконавши `omarchy install service sunshine`, що встановлює Sunshine і відкриває порти стрімінгу Moonlight для вашої LAN і Tailscale.

## Battle.net

Встановіть [Battle.net](https://eu.shop.battle.net/en-us), вибравши _Install > Gaming > Battle.net_ у меню Omarchy (`Super + Space`). Це дає вам такі ігри, як Diablo, Starcraft і World of Warcraft, як окреме встановлення під GE-Proton — без потреби в Steam, Lutris або Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (ігри для Windows)

Встановіть [Lutris](https://lutris.net/), вибравши _Install > Gaming > Lutris_ у меню Omarchy (`Super + Space`). Lutris — це спосіб грати в ігри для Windows із магазинів на кшталт EA та Ubisoft Connect, які не мають власного інсталятора вище.

Встановлення трохи кострубате й часом виглядає так, ніби нічого не відбувається — просто наберіться терпіння, усе працює у фоновому режимі.

## Heroic Launcher

Встановіть [Heroic Launcher](https://heroicgameslauncher.com/), вибравши _Install > Gaming > Heroic Launcher_ у меню Omarchy (`Super + Space`). Heroic — це відкритий лаунчер для ігор із GOG і Amazon Prime Gaming, і він також може запускати вашу бібліотеку Epic Games.

Як і Lutris, він може здаватися повільним і кострубатим під час встановлення ігор. Дайте йому час.
