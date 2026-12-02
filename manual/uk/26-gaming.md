# Ігри

Omarchy — не лише для _пРоДуКтИвНоСтІ_, він також для розваг, а що може бути веселішим за ігри? Omarchy постачається з цілим набором ігрових можливостей — Steam і RetroArch для нативних та ретроігор, Epic Games Launcher, Battle.net, Lutris і Heroic для магазинів поза Steam, Moonlight для стрімінгу з ПК, Xbox Cloud Gaming + NVIDIA GeForce NOW для хмарних ігор, а також вічнозелений Minecraft.

Завдяки неймовірній роботі Valve над [шаром сумісності Proton](https://en.wikipedia.org/wiki/Proton_(software)) тепер на Linux доступні десятки тисяч сучасних ігор, у які можна грати. О, а чи знали ви, що [Steam Deck](https://store.steampowered.com/steamdeck/) насправді працює на Arch!

Усі інсталятори ігор розташовані в розділі _Встановлення > Ігри_ меню Omarchy (`Super + Space`). Якщо колись захочете скасувати одне з встановлень, скористайтеся розділом _Видалення > Ігри_. Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris і Heroic пропонуються лише на машинах x86.

## Steam

Встановіть [Steam](https://store.steampowered.com/), вибравши _Встановлення > Ігри > Steam_ у меню Omarchy (`Super + Space`).

Після встановлення ви зможете запускати Steam за допомогою `Super + Space`.

Зауважте, що Steam може запускатися 10-20 секунд і не надаватиме жодних візуальних ознак того, що він завантажується.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Встановіть [Epic Games Launcher](https://launcher.epicgames.com/), вибравши _Встановлення > Ігри > Epic Games Launcher_ у меню Omarchy (`Super + Space`). Це власний нативний лаунчер Epic для Linux, який усе ще перебуває в попередній версії, і він самостійно налаштовує Proton, коли це вперше знадобиться грі для Windows. Ігри, що покладаються на античит, як-от Fortnite, на Linux ще не працюють.

## RetroArch

Встановіть [RetroArch](https://www.retroarch.com/), вибравши _Встановлення > Ігри > RetroArch_ у меню Omarchy (`Super + Space`). Він постачається з повним набором ядер libretro, тож усі класичні системи підтримуються.

RetroArch повністю попередньо налаштований із красивим шейдером CRT Royale для ідеального ретровізуального вигляду.

Щоб почати:

1. Помістіть свої файли BIOS у `~/Games/bios`, а ROM — у `~/Games/roms`.
2. Запустіть RetroArch за допомогою `Super + Space` і введення `retro`.
3. Проскануйте каталог `~/Games/roms` — і ви готові грати.

Ви також можете надати улюбленій грі окремий запис у лаунчері застосунків за допомогою _Встановлення > Ігри > RetroArch Game Launcher_, що дає змогу вибрати ядро та ROM і одразу перейти до гри з `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Встановіть вебзастосунок Xbox Cloud Gaming, вибравши _Встановлення > Ігри > Xbox Cloud Gaming_ у меню Omarchy (`Super + Space`). Це «просто» вебзастосунок для сервісу, але він швидко запускається і чудово працює у 1080p.

Якщо у вас уже є Xbox Game Pass, це надійний спосіб грати у Fortnite та інші ігри, які не можна запустити нативно на Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Встановіть хмарний ігровий сервіс [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), вибравши _Встановлення > Ігри > NVIDIA GeForce NOW_ у меню Omarchy (`Super + Space`). Ще один чудовий спосіб грати в ігри, недоступні нативно на Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Встановіть Minecraft, вибравши _Встановлення > Ігри > Minecraft_ у меню Omarchy (`Super + Space`).

Як і зі Steam, зауважте, що після входу або запуску може знадобитися певний час, перш ніж з’явиться наступний екран, і ви не отримуватимете жодних ознак, поки чекаєте.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Контролери Xbox

Встановіть підтримку Bluetooth-контролерів Xbox, вибравши _Встановлення > Ігри > Xbox Controllers_ у меню Omarchy (`Super + Space`). Підключіть контролери через Bluetooth (`Super + Ctrl + B`), і вони працюватимуть у всіх ваших іграх. Це не потрібно, якщо ви просто підключаєте контролер дротом за допомогою кабелю USB-C.

## Moonlight (стрімінг ігор з ПК)

Встановіть [клієнт Moonlight](https://github.com/moonlight-stream/moonlight-qt), вибравши _Встановлення > Ігри > Moonlight_ у меню Omarchy (`Super + Space`), і ви зможете транслювати ігри з ПК на Windows, на якому працює [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Якщо і ваша машина з Omarchy, і віддалений ігровий ПК підключені дротом, досвід буде неможливо відрізнити від локальної гри. Підніміть роздільну здатність до нативної, встановіть частоту оновлення 120Hz і максимальний бітрейт — це найкращий спосіб грати в змагальні шутери, як-от Fortnite, на Linux.

Ви також можете перетворити машину з Omarchy на хост, запустивши `omarchy install service sunshine`, що встановить Sunshine і відкриє порти стрімінгу Moonlight для вашої LAN і Tailscale.

## Battle.net

Встановіть [Battle.net](https://eu.shop.battle.net/en-us), вибравши _Встановлення > Ігри > Battle.net_ у меню Omarchy (`Super + Space`). Це дасть вам такі ігри, як Diablo, Starcraft і World of Warcraft, як окреме встановлення, що працює під GE-Proton — без потреби у Steam, Lutris чи Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (ігри для Windows)

Встановіть [Lutris](https://lutris.net/), вибравши _Встановлення > Ігри > Lutris_ у меню Omarchy (`Super + Space`). Lutris — це спосіб грати в ігри для Windows з магазинів, як-от EA і Ubisoft Connect, які не мають власного інсталятора вище.

Встановлення трохи незграбне, і часом здається, що нічого не відбувається — просто наберіться терпіння, воно працює у фоновому режимі.

## Heroic Launcher

Встановіть [Heroic Launcher](https://heroicgameslauncher.com/), вибравши _Встановлення > Ігри > Heroic Launcher_ у меню Omarchy (`Super + Space`). Heroic — це лаунчер з відкритим кодом для ігор з GOG і Amazon Prime Gaming, і він також може запускати вашу бібліотеку Epic Games.

Як і Lutris, він може здаватися повільним і незграбним під час встановлення ігор. Дайте йому час.
