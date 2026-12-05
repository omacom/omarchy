# Ігри

Omarchy не лише для _pRoDUcTiVItY_, а й для розваг, а що може бути веселішим за ігри? Omarchy постачається з цілим набором ігрових можливостей — Steam і RetroArch для нативної та ретро-гри, Epic Games Launcher, Battle.net, Lutris і Heroic для магазинів поза Steam, Moonlight для трансляції з ПК, Xbox Cloud Gaming + NVIDIA GeForce NOW для хмари, а також вічний Minecraft.

Завдяки неймовірній роботі Valve над [шаром сумісності Proton](https://en.wikipedia.org/wiki/Proton_(software)) тепер на Linux можна грати в десятки тисяч сучасних ігор. О, а чи знали ви, що [Steam Deck](https://store.steampowered.com/steamdeck/) насправді працює на Arch!

Усі встановлювачі ігор розташовані в розділі _Встановити > Ігри_ у меню Omarchy (`Super + Space`). Якщо коли-небудь захочете скасувати одне з них, скористайтеся _Видалити > Ігри_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris і Heroic пропонуються лише на машинах x86.

Поки гра перебуває у фокусі, курсор миші не заважає: він ховається після кількох секунд без руху та повертається, коли ви рухаєте мишею. Зручно, коли ви граєте з контролером.

## Steam

Встановіть [Steam](https://store.steampowered.com/), вибравши _Встановити > Ігри > Steam_ у меню Omarchy (`Super + Space`).

Після встановлення ви зможете запускати Steam за допомогою `Super + Space`.

Зауважте, що Steam може запускатися 10-20 секунд і не надаватиме жодного візуального зворотного зв'язку про те, що він завантажується.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Встановіть [Epic Games Launcher](https://launcher.epicgames.com/), вибравши _Встановити > Ігри > Epic Games_ у меню Omarchy (`Super + Space`).

### Fortnite

Fortnite працює на Omarchy у бета-версії Epic для Linux на ПК з Intel та AMD з налаштованим Secure Boot:

1. Налаштуйте [Secure Boot](48-security.md#secure-boot).
2. Встановіть Epic Games Launcher, увійдіть і встановіть Fortnite.
3. Запустіть Fortnite і виконайте всі підказки Easy Anti-Cheat.

Турніри ще недоступні в бета-версії для Linux. Див. [FAQ щодо бета-версії Epic для Linux](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Встановіть [RetroArch](https://www.retroarch.com/), вибравши _Встановити > Ігри > RetroArch_ у меню Omarchy (`Super + Space`). Він постачається з повним набором ядер libretro, тож усі класичні системи охоплено.

RetroArch повністю попередньо налаштовано з прекрасним шейдером CRT Royale для ідеального ретро-вигляду. Його меню — це піксель-арт заходу сонця над неоновою сіткою, намальований у кольорах вашої поточної теми, з обкладинками поруч із кожною грою, щойно ви проскануєте свої ROM. Змініть тему — і меню підлаштується під час наступного запуску RetroArch.

Щоб почати:

1. Покладіть файли BIOS у `~/Games/bios`, а ROM — у `~/Games/roms`.
2. Запустіть RetroArch за допомогою `Super + Space` і введіть `retro`.
3. Проскануйте каталог `~/Games/roms` — і можна грати.

Ви також можете надати улюбленій грі власний запис у засобі запуску застосунків за допомогою _Встановити > Ігри > RetroArch Game Launcher_, який дає змогу вибрати ядро та ROM і перейти просто до гри з `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Встановіть вебзастосунок Xbox Cloud Gaming, вибравши _Встановити > Ігри > Xbox Cloud Gaming_ у меню Omarchy (`Super + Space`). Це «просто» вебзастосунок для сервісу, але він швидко запускається та чудово працює у 1080p.

Там, де сервіс доступний, Fortnite транслюється безкоштовно з обліковим записом Microsoft, а плани Game Pass із хмарною грою відкривають решту каталогу.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Встановіть хмарний ігровий сервіс [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), вибравши _Встановити > Ігри > NVIDIA GeForce NOW_ у меню Omarchy (`Super + Space`). Ще один чудовий спосіб грати в ігри, недоступні нативно на Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Встановіть Minecraft, вибравши _Встановити > Ігри > Minecraft_ у меню Omarchy (`Super + Space`).

Як і у випадку зі Steam, зауважте, що після входу або запуску може минути деякий час, перш ніж з’явиться наступний екран, і під час очікування ви не отримаєте жодного зворотного зв’язку.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Контролери Xbox

Контролери Xbox просто працюють. Підключіть один за допомогою кабелю USB або з’єднайте його через Bluetooth (`Super + Ctrl + B`).

Якщо бездротовий контролер продовжує блимати після з’єднання, запустіть _Встановити > Ігри > Контролери Xbox_ у меню Omarchy (`Super + Space`), якщо воно там є, потім забудьте контролер і з’єднайте його знову. Інші пристрої Bluetooth також може знадобитися з’єднати повторно.

Якщо ви встановили інше ядро або утримували ядро Omarchy від оновлень, _Встановити > Ігри > Контролери Xbox_ додає підтримку Bluetooth для використання з вимкненим Secure Boot. Щоб перейти на підписаний драйвер, поверніться лише до ядра Omarchy, дайте йому оновитися, а потім виконайте `omarchy install gaming xbox-controllers`.

## Ігрові інструменти

Встановіть MangoHud, Gamescope і GameMode одним махом, вибравши _Встановити > Ігри > Ігрові інструменти_ у меню Omarchy (`Super + Space`). Використовуйте їх із параметрів запуску гри у Steam чи іншому лаунчері: `MANGOHUD=1 %command%` показує оверлей з FPS і часом кадрів, `gamemoderun %command%` надає грі пріоритет CPU, а `gamescope -f -- %command%` запускає її у власному мікрокомпозиторі. Вийдіть і увійдіть знову після встановлення, щоб GameMode міг застосувати свої підвищення пріоритету.

## Moonlight (трансляція ігор з ПК)

Встановіть [клієнт Moonlight](https://github.com/moonlight-stream/moonlight-qt), вибравши _Встановити > Ігри > Moonlight_ у меню Omarchy (`Super + Space`), і ви зможете транслювати ігри з ПК з Windows, на якому працює [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Якщо обидві машини підключені дротом, трансляція відчувається як локальна. Встановіть нативну роздільну здатність, 120Hz і максимальний бітрейт, і ви зможете грати в ігри лише для Windows, як-от Valorant або Call of Duty, зі свого робочого столу Omarchy.

Ви також можете перетворити машину з Omarchy на хост, виконавши `omarchy install service sunshine`, що встановлює Sunshine і відкриває порти трансляції Moonlight для вашої LAN і Tailscale.

## Battle.net

Встановіть [Battle.net](https://eu.shop.battle.net/en-us), вибравши _Встановити > Ігри > Battle.net_ у меню Omarchy (`Super + Space`). Це дає вам такі ігри, як Diablo, Starcraft і World of Warcraft, як окреме встановлення, що працює під GE-Proton — не потрібні Steam, Lutris чи Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (ігри для Windows)

Встановіть [Lutris](https://lutris.net/), вибравши _Встановити > Ігри > Lutris_ у меню Omarchy (`Super + Space`). Lutris — це спосіб грати в ігри для Windows із магазинів, як-от EA та Ubisoft Connect, які не мають власного встановлювача вище.

Встановлення трохи кострубате й часом виглядає так, ніби нічого не відбувається — просто майте терпіння, воно працює у фоновому режимі.

## Heroic Launcher

Встановіть [Heroic Launcher](https://heroicgameslauncher.com/), вибравши _Встановити > Ігри > Heroic Launcher_ у меню Omarchy (`Super + Space`). Heroic — це лаунчер з відкритим кодом для ігор із GOG та Amazon Prime Gaming, і він також може запускати вашу бібліотеку Epic Games.

Як і Lutris, він може здаватися повільним і кострубатим під час встановлення ігор. Дайте йому час.
