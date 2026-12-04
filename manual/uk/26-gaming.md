# Ігри

Omarchy — не лише для _пРоДуКтИвНоСтІ_, а й для розваг, а що може бути веселіше за ігри? Omarchy постачається з цілим набором ігрових можливостей — Steam і RetroArch для нативних та ретроігор, Epic Games Launcher, Battle.net, Lutris і Heroic для магазинів поза Steam, Moonlight для стрімінгу з ПК, Xbox Cloud Gaming + NVIDIA GeForce NOW для хмарного геймінгу, а також вічнозелений Minecraft.

Завдяки неймовірній роботі Valve над [шаром сумісності Proton](https://en.wikipedia.org/wiki/Proton_(software)) тепер на Linux можна грати в десятки тисяч сучасних ігор. О, а ви знали, що [Steam Deck](https://store.steampowered.com/steamdeck/) насправді працює на Arch!

Усі ігрові інсталятори розташовані в розділі _Install > Gaming_ у меню Omarchy (`Super + Space`). Якщо захочете скасувати котрийсь із них, скористайтеся _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris і Heroic пропонуються лише на машинах x86.

Поки гра у фокусі, курсор миші не заважає: він ховається після кількох секунд бездіяльності та повертається, коли ви рухаєте мишею. Зручно, коли граєте з контролером.

## Steam

Встановіть [Steam](https://store.steampowered.com/), вибравши _Install > Gaming > Steam_ у меню Omarchy (`Super + Space`).

Після встановлення ви зможете запускати Steam за допомогою `Super + Space`.

Зауважте, що Steam може запускатися 10-20 секунд і не подаватиме жодних візуальних ознак того, що він завантажується.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Встановіть [Epic Games Launcher](https://launcher.epicgames.com/), вибравши _Install > Gaming > Epic Games_ у меню Omarchy (`Super + Space`). Це власний нативний лаунчер Epic для Linux, поки що в попередній версії, і він самостійно налаштовує Proton, коли Windows-грі це вперше знадобиться. Ігри, що покладаються на античит, як-от Fortnite, на Linux поки не працюють.

## RetroArch

Встановіть [RetroArch](https://www.retroarch.com/), вибравши _Install > Gaming > RetroArch_ у меню Omarchy (`Super + Space`). Він постачається з повним набором ядер libretro, тож усі класичні системи охоплено.

RetroArch повністю попередньо налаштований із прекрасним шейдером CRT Royale для того самого ідеального ретровигляду. Його меню — це піксель-артовий захід сонця над неоновою сіткою, намальований у кольорах вашої поточної теми, з обкладинками поруч із кожною грою після того, як ви проскануєте свої ROMs. Змініть тему — і меню підлаштується під час наступного запуску RetroArch.

Щоб почати:

1. Закиньте файли BIOS у `~/Games/bios`, а ROMs — у `~/Games/roms`.
2. Запустіть RetroArch за допомогою `Super + Space` і введіть `retro`.
3. Проскануйте каталог `~/Games/roms` — і можна грати.

Ви також можете надати улюбленій грі окремий запис у лаунчері програм за допомогою _Install > Gaming > RetroArch Game Launcher_, який дає змогу вибрати ядро та ROM і одразу перейти до гри з `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Встановіть вебзастосунок Xbox Cloud Gaming, вибравши _Install > Gaming > Xbox Cloud Gaming_ у меню Omarchy (`Super + Space`). Це «просто» вебзастосунок для сервісу, але він швидко запускається і чудово працює у 1080p.

Якщо у вас уже є Xbox Game Pass, це надійний спосіб грати у Fortnite та інші ігри, які не можна запустити нативно на Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Встановіть хмарний ігровий сервіс [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), вибравши _Install > Gaming > NVIDIA GeForce NOW_ у меню Omarchy (`Super + Space`). Ще один чудовий спосіб грати в ігри, недоступні нативно на Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Встановіть Minecraft, вибравши _Install > Gaming > Minecraft_ у меню Omarchy (`Super + Space`).

Як і зі Steam, зауважте, що після входу або запуску може минути певний час, перш ніж з'явиться наступний екран, і під час очікування ви не отримаєте жодного зворотного зв'язку.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Контролери Xbox

Встановіть підтримку Bluetooth-контролерів Xbox, вибравши _Install > Gaming > Xbox Controllers_ у меню Omarchy (`Super + Space`). Спарте контролери через Bluetooth (`Super + Ctrl + B`), і вони працюватимуть у всіх ваших іграх. Це не потрібно, якщо ви просто підключаєте контролер дротом за допомогою кабелю USB-C.

## Moonlight (Стрімінг ігор з ПК)

Встановіть [клієнт Moonlight](https://github.com/moonlight-stream/moonlight-qt), вибравши _Install > Gaming > Moonlight_ у меню Omarchy (`Super + Space`), і ви зможете стрімити ігри з ПК на Windows, де запущено [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Якщо і ваша машина з Omarchy, і віддалений ігровий ПК підключені дротом, досвід не відрізнятиметься від локальної гри. Виставте роздільну здатність на нативну, частоту оновлення — на 120Hz, а бітрейт — на максимум: це найкращий спосіб грати в змагальні шутери, як-от Fortnite, на Linux.

Ви також можете перетворити машину з Omarchy на хост, виконавши `omarchy install service sunshine`, що встановить Sunshine і відкриє порти стрімінгу Moonlight для вашої LAN і Tailscale.

## Battle.net

Встановіть [Battle.net](https://eu.shop.battle.net/en-us), вибравши _Install > Gaming > Battle.net_ у меню Omarchy (`Super + Space`). Це дасть вам такі ігри, як Diablo, Starcraft і World of Warcraft, як окрему інсталяцію, що працює під GE-Proton — без потреби в Steam, Lutris чи Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Ігри для Windows)

Встановіть [Lutris](https://lutris.net/), вибравши _Install > Gaming > Lutris_ у меню Omarchy (`Super + Space`). Lutris — це спосіб грати у Windows-ігри з магазинів на кшталт EA та Ubisoft Connect, які не мають власного інсталятора вище.

Встановлення трохи кострубате, і часом здається, що нічого не відбувається — просто запасіться терпінням, усе працює у фоновому режимі.

## Heroic Launcher

Встановіть [Heroic Launcher](https://heroicgameslauncher.com/), вибравши _Install > Gaming > Heroic Launcher_ у меню Omarchy (`Super + Space`). Heroic — це лаунчер з відкритим кодом для ігор із GOG та Amazon Prime Gaming, і він також може запускати вашу бібліотеку Epic Games.

Як і Lutris, він може здаватися повільним і кострубатим під час встановлення ігор. Дайте йому час.
