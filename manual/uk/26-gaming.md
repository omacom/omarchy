# Ігри

Omarchy — не лише для _пРоДуКтИвНоСтІ_, а й для розваг, а що може бути веселіше за ігри? Omarchy постачається з цілим набором ігрових можливостей — Steam і RetroArch для нативних і ретроігор, Epic Games Launcher, Battle.net, Lutris і Heroic для магазинів поза Steam, Moonlight для стрімінгу з ПК, Xbox Cloud Gaming + NVIDIA GeForce NOW для хмарних ігор, а також вічнозелений Minecraft.

Завдяки неймовірній роботі Valve над [шаром сумісності Proton](https://en.wikipedia.org/wiki/Proton_(software)) тепер на Linux доступні десятки тисяч сучасних ігор. О, а ви знали, що [Steam Deck](https://store.steampowered.com/steamdeck/) насправді працює на Arch!

Усі інсталятори ігор розташовані в розділі _Встановлення > Ігри_ меню Omarchy (`Super + Space`). Якщо колись захочете скасувати одне з встановлень, скористайтеся розділом _Видалення > Ігри_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris і Heroic пропонуються лише на машинах x86.

Поки гра перебуває у фокусі, курсор миші забирається з дороги: він ховається після кількох секунд нерухомості й повертається, коли ви рухаєте мишею. Зручно, коли граєте з контролером.

## Steam

Встановіть [Steam](https://store.steampowered.com/), вибравши _Встановлення > Ігри > Steam_ у меню Omarchy (`Super + Space`).

Після встановлення ви зможете запускати Steam за допомогою `Super + Space`.

Майте на увазі, що Steam може запускатися 10–20 секунд і не надаватиме жодних візуальних ознак того, що він завантажується.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Встановіть [Epic Games Launcher](https://launcher.epicgames.com/), вибравши _Встановлення > Ігри > Epic Games_ у меню Omarchy (`Super + Space`). Це власний нативний лаунчер Epic для Linux, який все ще перебуває в попередній версії та самостійно налаштовує Proton, коли це вперше потрібно грі для Windows. Ігри, які покладаються на античит, як-от Fortnite, на Linux поки що не працюють.

## RetroArch

Встановіть [RetroArch](https://www.retroarch.com/), вибравши _Встановлення > Ігри > RetroArch_ у меню Omarchy (`Super + Space`). Він постачається з повним набором ядер libretro, тож усі класичні системи підтримуються.

RetroArch повністю попередньо налаштований із красивим шейдером CRT Royale для ідеального ретровізуального стилю.

Щоб почати:

1. Покладіть файли BIOS у `~/Games/bios`, а ROM — у `~/Games/roms`.
2. Запустіть RetroArch за допомогою `Super + Space` і введіть `retro`.
3. Проскануйте каталог `~/Games/roms` — і ви готові грати.

Ви також можете надати улюбленій грі окремий запис у лаунчері застосунків за допомогою _Встановлення > Ігри > RetroArch Game Launcher_, який дає змогу вибрати ядро й ROM і одразу перейти до гри через `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Встановіть вебзастосунок Xbox Cloud Gaming, вибравши _Встановлення > Ігри > Xbox Cloud Gaming_ у меню Omarchy (`Super + Space`). Це «лише» вебзастосунок для сервісу, але він швидко запускається та чудово працює у 1080p.

Якщо у вас уже є Xbox Game Pass, це надійний спосіб грати у Fortnite та інші ігри, які не можна запустити нативно на Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Встановіть сервіс хмарних ігор [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), вибравши _Встановлення > Ігри > NVIDIA GeForce NOW_ у меню Omarchy (`Super + Space`). Ще один чудовий спосіб грати в ігри, недоступні нативно на Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Встановіть Minecraft, вибравши _Встановлення > Ігри > Minecraft_ у меню Omarchy (`Super + Space`).

Як і у випадку зі Steam, майте на увазі, що після входу або запуску може знадобитися певний час, перш ніж з’явиться наступний екран, і під час очікування ви не отримуватимете жодного зворотного зв’язку.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Контролери Xbox

Встановіть підтримку Bluetooth-контролерів Xbox, вибравши _Встановлення > Ігри > Xbox Controllers_ у меню Omarchy (`Super + Space`). Сполучіть контролери через Bluetooth (`Super + Ctrl + B`), і вони працюватимуть у всіх ваших іграх. Це не потрібно, якщо ви просто підключаєте контролер кабелем USB-C.

## Moonlight (Стрімінг ігор із ПК)

Встановіть [клієнт Moonlight](https://github.com/moonlight-stream/moonlight-qt), вибравши _Встановлення > Ігри > Moonlight_ у меню Omarchy (`Super + Space`), і ви зможете транслювати ігри з ПК на Windows, де працює [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Якщо і ваша машина з Omarchy, і віддалений ігровий ПК підключені дротовим з’єднанням, враження будуть невідрізненні від локальної гри. Підніміть роздільну здатність до нативної, встановіть частоту оновлення 120Hz і максимальний бітрейт — це найкращий спосіб грати в змагальні шутери, як-от Fortnite, на Linux.

Ви також можете перетворити машину з Omarchy на хост, виконавши `omarchy install service sunshine`, що встановить Sunshine і відкриє порти стрімінгу Moonlight для вашої LAN і Tailscale.

## Battle.net

Встановіть [Battle.net](https://eu.shop.battle.net/en-us), вибравши _Встановлення > Ігри > Battle.net_ у меню Omarchy (`Super + Space`). Це надасть вам такі ігри, як Diablo, Starcraft і World of Warcraft, як окреме встановлення, що працює під GE-Proton — без потреби у Steam, Lutris чи Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Ігри для Windows)

Встановіть [Lutris](https://lutris.net/), вибравши _Встановлення > Ігри > Lutris_ у меню Omarchy (`Super + Space`). Lutris — це спосіб грати в ігри для Windows із магазинів, як-от EA та Ubisoft Connect, які не мають власного інсталятора вище.

Встановлення трохи кострубате й часом виглядає так, ніби нічого не відбувається — просто майте терпіння, воно працює у фоновому режимі.

## Heroic Launcher

Встановіть [Heroic Launcher](https://heroicgameslauncher.com/), вибравши _Встановлення > Ігри > Heroic Launcher_ у меню Omarchy (`Super + Space`). Heroic — це лаунчер із відкритим кодом для ігор із GOG та Amazon Prime Gaming, а також він може запускати вашу бібліотеку Epic Games.

Як і Lutris, він може здаватися повільним і кострубатим під час встановлення ігор. Дайте йому час.
