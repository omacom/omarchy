# Ігри

Omarchy — це не лише для _pRoDUcTiVItY_, це ще й для розваг, а що може бути веселіше за ігри? Omarchy постачається з цілим набором ігрових можливостей — Steam і RetroArch для нативної та ретро-гри, Epic Games Launcher, Battle.net, Lutris і Heroic для магазинів поза Steam, Moonlight для стрімінгу з ПК, Xbox Cloud Gaming + NVIDIA GeForce NOW для хмарної гри, а також вічнозелений Minecraft.

Завдяки неймовірній роботі Valve над [шаром сумісності Proton](https://en.wikipedia.org/wiki/Proton_(software)) на Linux тепер можна грати в десятки тисяч сучасних ігор. О, а чи знали ви, що [Steam Deck](https://store.steampowered.com/steamdeck/) насправді працює на Arch!

Усі інсталятори ігор живуть у _Install > Gaming_ у меню Omarchy (`Super + Space`). Якщо колись захочете скасувати котрийсь із них, скористайтеся _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris і Heroic пропонуються лише на машинах x86.

## Steam

Встановіть [Steam](https://store.steampowered.com/), вибравши _Install > Gaming > Steam_ у меню Omarchy (`Super + Space`).

Після встановлення ви зможете запускати Steam за допомогою `Super + Space`.

Зверніть увагу, що Steam може запускатися 10-20 секунд і не даватиме жодного візуального зворотного зв'язку про те, що він завантажується.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Встановіть [Epic Games Launcher](https://launcher.epicgames.com/), вибравши _Install > Gaming > Epic Games_ у меню Omarchy (`Super + Space`). Це власний нативний лаунчер Epic для Linux, який все ще перебуває в попередньому перегляді, і він самостійно налаштовує Proton, коли це вперше знадобиться Windows-грі. Ігри, які покладаються на античит, як-от Fortnite, на Linux поки не працюють.

## RetroArch

Встановіть [RetroArch](https://www.retroarch.com/), вибравши _Install > Gaming > RetroArch_ у меню Omarchy (`Super + Space`). Він постачається з повним набором ядер libretro, тож усі класичні системи охоплено.

RetroArch повністю попередньо налаштовано з красивим шейдером CRT Royale для того самого ідеального ретро-вигляду.

Щоб почати:

1. Покладіть файли BIOS у `~/Games/bios`, а ROM — у `~/Games/roms`.
2. Запустіть RetroArch за допомогою `Super + Space` і введіть `retro`.
3. Проскануйте каталог `~/Games/roms` — і ви готові грати.

Ви також можете дати улюбленій грі окремий запис у лаунчері застосунків за допомогою _Install > Gaming > RetroArch Game Launcher_, який дозволяє вибрати ядро та ROM і одразу перейти до гри з `Super + Space`.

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

Як і зі Steam, зверніть увагу, що після входу або запуску може минути деякий час, перш ніж з'явиться наступний екран, і ви не отримаєте жодного зворотного зв'язку під час очікування.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Контролери Xbox

Встановіть підтримку Bluetooth-контролерів Xbox, вибравши _Install > Gaming > Xbox Controllers_ у меню Omarchy (`Super + Space`). З'єднайте контролери через Bluetooth (`Super + Ctrl + B`), і вони працюватимуть у всіх ваших іграх. Вам це не потрібно, якщо ви просто під'єднуєте контролер дротом за допомогою кабелю USB-C.

## Moonlight (Стрімінг ігор із ПК)

Встановіть [клієнт Moonlight](https://github.com/moonlight-stream/moonlight-qt), вибравши _Install > Gaming > Moonlight_ у меню Omarchy (`Super + Space`), і ви зможете стрімити ігри з ПК на Windows, на якому працює [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Якщо і ваша машина з Omarchy, і віддалений ігровий ПК під'єднані дротом, досвід не відрізнятиметься від локальної гри. Підніміть роздільну здатність до нативної, встановіть частоту оновлення 120Hz і максимальний бітрейт — це найкращий спосіб грати в змагальні шутери, як-от Fortnite, на Linux.

Ви також можете перетворити машину з Omarchy на хост, запустивши `omarchy install service sunshine`, що встановить Sunshine і відкриє порти стрімінгу Moonlight для вашої LAN і Tailscale.

## Battle.net

Встановіть [Battle.net](https://eu.shop.battle.net/en-us), вибравши _Install > Gaming > Battle.net_ у меню Omarchy (`Super + Space`). Це дасть вам такі ігри, як Diablo, Starcraft і World of Warcraft, як окрему інсталяцію, що працює під GE-Proton — без потреби в Steam, Lutris чи Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-ігри)

Встановіть [Lutris](https://lutris.net/), вибравши _Install > Gaming > Lutris_ у меню Omarchy (`Super + Space`). Lutris — це спосіб грати у Windows-ігри з магазинів, як-от EA та Ubisoft Connect, які не мають власного інсталятора вище.

Встановлення трохи кострубате, і часом виглядає так, ніби нічого не відбувається — просто майте терпіння, воно працює у фоновому режимі.

## Heroic Launcher

Встановіть [Heroic Launcher](https://heroicgameslauncher.com/), вибравши _Install > Gaming > Heroic Launcher_ у меню Omarchy (`Super + Space`). Heroic — це лаунчер із відкритим кодом для ігор із GOG та Amazon Prime Gaming, і він також може запускати вашу бібліотеку Epic Games.

Як і Lutris, він може здаватися повільним і кострубатим під час встановлення ігор. Дайте йому час.
