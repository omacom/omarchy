# Ігри

Omarchy — не лише для _pRoDUcTiVItY_, а й для розваг, а що може бути веселішим за ігри? Завдяки неймовірній роботі Valve над [шаром сумісності Proton](https://en.wikipedia.org/wiki/Proton_(software)), який дозволяє запускати ігри для Windows на Linux, тепер тут доступні десятки тисяч сучасних ігор, у які можна грати. О, а ви знали, що [Steam Deck](https://store.steampowered.com/steamdeck/) насправді працює на Arch!

Кожен ігровий встановлювач живе в меню Omarchy у розділі _Встановлення > Ігри_ (`Super + Space`), а _Видалення > Ігри_ скасовує будь-який із них. Після встановлення ви запускаєте кожен із них, ввівши його назву там, як і будь-який інший застосунок.

| Встановлювач | Для чого це | Машини |
| --- | --- | --- |
| [Steam](#steam) | Ваша бібліотека Steam, з іграми для Windows, що працюють через Proton | Всі |
| [Epic Games](#epic-games) | Epic Games Launcher, включно з Fortnite | Лише x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Лише x86 |
| [Lutris](#lutris-windows-games) | Ігри для Windows з магазинів на кшталт EA та Ubisoft Connect | Лише x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming і ваша бібліотека Epic | Лише x86 |
| [RetroArch](#retroarch) | Емулювання класичних систем | Всі |
| [Minecraft](#minecraft) | Minecraft | Лише x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Хмарна трансляція від Microsoft | Всі |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Хмарна трансляція від NVIDIA | Лише x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Трансляція з вашого власного ігрового ПК | Всі |
| [Xbox Controllers](#xbox-controllers) | Виправлення для бездротових контролерів, які не хочуть з’єднуватися | Всі |

Поки гра у фокусі, курсор миші не заважає: він ховається після кількох секунд нерухомості й повертається, коли ви рухаєте мишею. Зручно, коли ви граєте з контролером.

## Steam

Встановіть [Steam](https://store.steampowered.com/) через _Встановлення > Ігри > Steam_.

Зверніть увагу, що Steam може запускатися 10-20 секунд, і він не надаватиме жодного візуального зворотного зв’язку про те, що завантажується.

![Магазин Steam, запущений на Omarchy](images/gaming-steam.webp)

## Epic Games

Встановіть [Epic Games Launcher](https://launcher.epicgames.com/) через _Встановлення > Ігри > Epic Games_.

### Fortnite

Fortnite працює на Omarchy в бета-версії Epic для Linux, на ПК з Intel та AMD із налаштованим Secure Boot:

1. Налаштуйте [Secure Boot](49-security.md#secure-boot).
2. Встановіть Epic Games Launcher, увійдіть і встановіть Fortnite.
3. Запустіть Fortnite і виконайте всі підказки Easy Anti-Cheat.

Турніри ще недоступні в бета-версії для Linux. Див. [FAQ бета-версії Epic для Linux](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Встановіть [Battle.net](https://eu.shop.battle.net/en-us) через _Встановлення > Ігри > Battle.net_. Це дасть вам ігри на кшталт Diablo, Starcraft і World of Warcraft як окреме встановлення, що працює під GE-Proton (спільнотна збірка Proton), тож Steam, Lutris чи Heroic не потрібні.

![StarCraft, запущений через Battle.net](images/gaming-starcraft.webp)

## Lutris (ігри для Windows)

Встановіть [Lutris](https://lutris.net/) через _Встановлення > Ігри > Lutris_. Lutris — це спосіб грати в ігри для Windows з магазинів на кшталт EA та Ubisoft Connect, які не мають тут власного встановлювача.

Встановлення трохи кострубате, і часом здається, що нічого не відбувається. Просто запасіться терпінням, воно працює у фоновому режимі.

## Heroic Launcher

Встановіть [Heroic Launcher](https://heroicgameslauncher.com/) через _Встановлення > Ігри > Heroic Launcher_. Heroic — це запускач з відкритим кодом для ігор з GOG та Amazon Prime Gaming, і він також може запускати вашу бібліотеку Epic Games.

Як і Lutris, під час встановлення ігор він може здаватися повільним і кострубатим. Дайте йому час.

## RetroArch

Встановіть [RetroArch](https://www.retroarch.com/) через _Встановлення > Ігри > RetroArch_. Він постачається з повним набором ядер libretro (самі емулятори), тож усі класичні системи покриті.

RetroArch повністю попередньо налаштований із красивим шейдером CRT Royale для того самого ідеального ретро-вигляду. Його меню — це захід сонця в стилі піксель-арту над неоновою сіткою, намальований у кольорах вашої поточної теми, з обкладинкою поруч із кожною грою, щойно ви проскануєте свої ROM. Змініть тему, і меню підхопить це під час наступного запуску RetroArch.

Щоб почати:

1. Закиньте файли BIOS у `~/Games/bios`, а ROM — у `~/Games/roms`.
2. Запустіть RetroArch, натиснувши `Super + Space` і ввівши `retro`.
3. Проскануйте каталог `~/Games/roms` — і ви готові грати.

Ви також можете дати улюбленій грі власний пункт у меню Omarchy через _Встановлення > Ігри > RetroArch Game Launcher_, що дозволяє вибрати ядро та ROM і стрибнути просто в гру з `Super + Space`.

![Аркадна гра, запущена в RetroArch із CRT-фільтром](images/gaming-retroarch.webp)

## Minecraft

Встановіть Minecraft через _Встановлення > Ігри > Minecraft_.

Як і зі Steam, після входу чи запуску може минути деякий час, перш ніж з’явиться наступний екран, і ви не отримаєте жодного зворотного зв’язку, поки чекаєте.

![Запускач Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Встановіть вебзастосунок Xbox Cloud Gaming через _Встановлення > Ігри > Xbox Cloud Gaming_. Це «лише» вебзастосунок для сервісу, але він швидко запускається і чудово працює у 1080p.

Там, де сервіс доступний, Fortnite транслюється безкоштовно з обліковим записом Microsoft, а плани Game Pass із хмарною грою відкривають решту каталогу.

![Бібліотека Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Встановіть хмарний ігровий сервіс [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) через _Встановлення > Ігри > NVIDIA GeForce NOW_. Ще один чудовий спосіб грати в ігри, недоступні нативно на Linux.

![Бібліотека ігор NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Трансляція ігор з ПК)

Встановіть [клієнт Moonlight](https://github.com/moonlight-stream/moonlight-qt) через _Встановлення > Ігри > Moonlight_, і ви зможете транслювати ігри з ПК на Windows, де працює [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Якщо обидві машини під’єднані дротом, трансляція відчувається як локальна. Встановіть нативну роздільну здатність, 120Hz і максимальний бітрейт, і ви зможете грати в ігри лише для Windows, як-от Valorant чи Call of Duty, зі свого робочого столу Omarchy.

Ви також можете перетворити машину з Omarchy на хост, запустивши `omarchy install service sunshine`, що встановить Sunshine і відкриє порти трансляції Moonlight для вашої LAN і Tailscale.

## Ноутбуки з двома GPU

Деякі ігрові ноутбуки, як-от ASUS ROG Zephyrus G14, мають і енергоощадний інтегрований GPU, і виділений для ігор. На таких машинах у меню Omarchy є перемикач у розділі _Тригер > Обладнання_ (`Super + Ctrl + H`):

- _Переключитися на iGPU_ використовує лише інтегрований GPU і тримає виділений вимкненим. Це варіант для тривалої роботи від батареї.
- _Переключитися на dGPU_ повертає до гібридного режиму, де виділений GPU доступний для ігор.

Показується лише той режим, у якому ви зараз не перебуваєте. Після вибору вас попросять підтвердити, а потім відбудеться перезавантаження, оскільки зміна набуває чинності лише після свіжого запуску. Під час першого перемикання також встановлюється інструмент `supergfxctl`, який виконує перемикання.

З термінала те саме робить `omarchy device gpu hybrid`. На машині з одним GPU цього пункту в меню взагалі немає.

## Xbox Controllers

Контролери Xbox просто працюють. Під’єднайте один за допомогою кабелю USB або з’єднайте його через Bluetooth (`Super + Ctrl + B`).

Якщо бездротовий контролер продовжує блимати після з’єднання, запустіть _Встановлення > Ігри > Xbox Controllers_, якщо він там є, потім забудьте контролер і з’єднайте його знову. Інші пристрої Bluetooth, можливо, теж доведеться з’єднувати знову.

Якщо ви встановили інше ядро або утримували ядро Omarchy від оновлень, _Встановлення > Ігри > Xbox Controllers_ додає підтримку Bluetooth, яка працює лише з вимкненим [Secure Boot](49-security.md#secure-boot). Щоб перейти на підписаний драйвер, поверніться лише до ядра Omarchy, дозвольте йому оновитися, а потім запустіть `omarchy install gaming xbox-controllers`.
