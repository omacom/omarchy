# Ігри

Omarchy — це не лише про _пРоДуКтИвНіСтЬ_, це ще й про розваги, а що може бути веселішим за ігри? Omarchy постачається з цілим набором ігрових можливостей — Steam і RetroArch для нативних та ретроігор, Epic Games Launcher, Battle.net, Lutris і Heroic для магазинів поза Steam, Moonlight для стрімінгу з ПК, Xbox Cloud Gaming + NVIDIA GeForce NOW для хмарних ігор, а також вічнозелений Minecraft.

Завдяки неймовірній роботі Valve над [шаром сумісності Proton](https://en.wikipedia.org/wiki/Proton_(software)) тепер на Linux доступні десятки тисяч сучасних ігор, у які можна грати. О, а ви знали, що [Steam Deck](https://store.steampowered.com/steamdeck/) насправді працює на Arch!

Усі інсталятори ігор розташовані в розділі _Install > Gaming_ меню Omarchy (`Super + Space`). Якщо коли-небудь захочете скасувати встановлення, скористайтеся _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris і Heroic пропонуються лише на машинах x86.

## Steam

Встановіть [Steam](https://store.steampowered.com/), вибравши _Install > Gaming > Steam_ у меню Omarchy (`Super + Space`).

Після встановлення ви зможете запускати Steam за допомогою `Super + Space`.

Зауважте, що Steam може запускатися 10-20 секунд і не надаватиме жодних візуальних підказок про те, що він завантажується.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Встановіть [Epic Games Launcher](https://launcher.epicgames.com/), вибравши _Install > Gaming > Epic Games_ у меню Omarchy (`Super + Space`). Це власний нативний лаунчер Epic для Linux, який усе ще перебуває в попередній версії, і він самостійно налаштовує Proton, коли Windows-грі це вперше знадобиться. Ігри, які покладаються на античит, як-от Fortnite, на Linux поки що не працюють.

## RetroArch

Встановіть [RetroArch](https://www.retroarch.com/), вибравши _Install > Gaming > RetroArch_ у меню Omarchy (`Super + Space`). Він постачається з повним набором ядер libretro, тож усі класичні системи підтримуються.

RetroArch повністю попередньо налаштований із прекрасним шейдером CRT Royale для ідеального ретровізуального стилю.

Щоб почати:

1. Помістіть файли BIOS у `~/Games/bios`, а ROM — у `~/Games/roms`.
2. Запустіть RetroArch за допомогою `Super + Space` і введіть `retro`.
3. Проскануйте каталог `~/Games/roms` — і ви готові грати.

Ви також можете створити для улюбленої гри окремий запис у лаунчері програм за допомогою _Install > Gaming > RetroArch Game Launcher_, який дозволяє вибрати ядро та ROM і одразу перейти до гри з `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Встановіть вебзастосунок Xbox Cloud Gaming, вибравши _Install > Gaming > Xbox Cloud Gaming_ у меню Omarchy (`Super + Space`). Це «лише» вебзастосунок для сервісу, але він швидко запускається і чудово працює у 1080p.

Якщо у вас уже є Xbox Game Pass, це надійний спосіб грати у Fortnite та інші ігри, які не можна запустити нативно на Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Встановіть хмарний ігровий сервіс [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), вибравши _Install > Gaming > NVIDIA GeForce NOW_ у меню Omarchy (`Super + Space`). Ще один чудовий спосіб грати в ігри, недоступні нативно на Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Встановіть Minecraft, вибравши _Install > Gaming > Minecraft_ у меню Omarchy (`Super + Space`).

Як і у випадку зі Steam, зауважте, що після входу або запуску може минути деякий час, перш ніж з'явиться наступний екран, і під час очікування ви не отримуватимете жодного зворотного зв'язку.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Контролери Xbox

Встановіть підтримку Bluetooth-контролерів Xbox, вибравши _Install > Gaming > Xbox Controllers_ у меню Omarchy (`Super + Space`). Сполучіть контролери через Bluetooth (`Super + Ctrl + B`), і вони працюватимуть у всіх ваших іграх. Це не потрібно, якщо ви просто підключаєте контролер дротом за допомогою кабелю USB-C.

## Moonlight (стрімінг ігор із ПК)

Встановіть [клієнт Moonlight](https://github.com/moonlight-stream/moonlight-qt), вибравши _Install > Gaming > Moonlight_ у меню Omarchy (`Super + Space`), і ви зможете транслювати ігри з ПК на Windows, на якому працює [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Якщо і ваша машина з Omarchy, і віддалений ігровий ПК підключені дротом, враження будуть невідрізненні від локальної гри. Підніміть роздільну здатність до нативної, встановіть частоту оновлення 120Hz і максимальний бітрейт — це найкращий спосіб грати в змагальні шутери, як-от Fortnite, на Linux.

Ви також можете перетворити машину з Omarchy на хост, виконавши `omarchy install service sunshine`, що встановить Sunshine і відкриє порти стрімінгу Moonlight для вашої LAN і Tailscale.

## Battle.net

Встановіть [Battle.net](https://eu.shop.battle.net/en-us), вибравши _Install > Gaming > Battle.net_ у меню Omarchy (`Super + Space`). Це дасть вам такі ігри, як Diablo, Starcraft і World of Warcraft, як окреме встановлення, що працює під GE-Proton — без потреби в Steam, Lutris чи Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (ігри для Windows)

Встановіть [Lutris](https://lutris.net/), вибравши _Install > Gaming > Lutris_ у меню Omarchy (`Super + Space`). Lutris — це спосіб грати у Windows-ігри з магазинів на кшталт EA та Ubisoft Connect, які не мають власного інсталятора вище.

Встановлення трохи кострубате, і часом здається, ніби нічого не відбувається — просто запасіться терпінням, усе працює у фоновому режимі.

## Heroic Launcher

Встановіть [Heroic Launcher](https://heroicgameslauncher.com/), вибравши _Install > Gaming > Heroic Launcher_ у меню Omarchy (`Super + Space`). Heroic — це лаунчер із відкритим кодом для ігор із GOG та Amazon Prime Gaming, і він також може запускати вашу бібліотеку Epic Games.

Як і Lutris, під час встановлення ігор він може здаватися повільним і кострубатим. Дайте йому час.
