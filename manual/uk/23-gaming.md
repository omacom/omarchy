# Ігри

Omarchy — не лише для _пРоДуКтИвНоСтІ_, а й для розваг, а що може бути веселішим за ігри? Завдяки неймовірній роботі Valve над [шаром сумісності Proton](https://en.wikipedia.org/wiki/Proton_(software)), який дозволяє запускати ігри для Windows на Linux, тепер тут доступні десятки тисяч сучасних ігор, у які можна грати. О, а ви знали, що [Steam Deck](https://store.steampowered.com/steamdeck/) насправді працює на Arch!

Кожен інсталятор ігор розташований у розділі _Install > Gaming_ у меню Omarchy (`Super + Space`), а _Remove > Gaming_ скасовує будь-який із них. Після встановлення ви запускаєте кожен із них, ввівши там його назву, як і будь-який інший застосунок.

| Інсталятор | Для чого він потрібен | Машини |
| --- | --- | --- |
| [Steam](#steam) | Ваша бібліотека Steam, з іграми для Windows, що запускаються через Proton | Усі |
| [Epic Games](#epic-games) | Epic Games Launcher, включно з Fortnite | Лише x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Лише x86 |
| [Lutris](#lutris-windows-games) | Ігри для Windows із магазинів на кшталт EA та Ubisoft Connect | Лише x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming і ваша бібліотека Epic | Лише x86 |
| [RetroArch](#retroarch) | Емуляція класичних систем | Усі |
| [Minecraft](#minecraft) | Minecraft | Лише x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Хмарний стримінг від Microsoft | Усі |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Хмарний стримінг від NVIDIA | Лише x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Стримінг із вашого власного ігрового ПК | Усі |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope і GameMode | Усі |
| [Xbox Controllers](#xbox-controllers) | Виправлення для бездротових контролерів, які не хочуть створювати пару | Усі |

Поки гра перебуває у фокусі, курсор миші не заважає: він ховається після кількох секунд без руху й повертається, коли ви рухаєте мишею. Зручно, коли ви граєте з контролером.

## Steam

Встановіть [Steam](https://store.steampowered.com/) через _Install > Gaming > Steam_.

Зауважте, що Steam може запускатися 10-20 секунд і не надаватиме жодних візуальних ознак того, що він завантажується.

![Магазин Steam, запущений на Omarchy](images/gaming-steam.webp)

## Epic Games

Встановіть [Epic Games Launcher](https://launcher.epicgames.com/) через _Install > Gaming > Epic Games_.

### Fortnite

Fortnite працює на Omarchy у бета-версії Epic для Linux на ПК з Intel та AMD із налаштованим Secure Boot:

1. Налаштуйте [Secure Boot](49-security.md#secure-boot).
2. Встановіть Epic Games Launcher, увійдіть і встановіть Fortnite.
3. Запустіть Fortnite і дотримуйтесь усіх підказок Easy Anti-Cheat.

Турніри в бета-версії для Linux поки недоступні. Див. [часті запитання про бета-версію Epic для Linux](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Встановіть [Battle.net](https://eu.shop.battle.net/en-us) через _Install > Gaming > Battle.net_. Це дає вам такі ігри, як Diablo, Starcraft і World of Warcraft, як окрему інсталяцію, що працює під керуванням GE-Proton (спільнотної збірки Proton), тож Steam, Lutris чи Heroic не потрібні.

![StarCraft, запущений через Battle.net](images/gaming-starcraft.webp)

## Lutris (ігри для Windows)

Встановіть [Lutris](https://lutris.net/) через _Install > Gaming > Lutris_. Lutris — це спосіб грати в ігри для Windows із магазинів на кшталт EA та Ubisoft Connect, які не мають тут власного інсталятора.

Встановлення трохи кострубате, і часом здається, ніби нічого не відбувається. Просто майте терпіння — він працює у фоновому режимі.

## Heroic Launcher

Встановіть [Heroic Launcher](https://heroicgameslauncher.com/) через _Install > Gaming > Heroic Launcher_. Heroic — це лаунчер з відкритим кодом для ігор із GOG та Amazon Prime Gaming, і він також може запускати вашу бібліотеку Epic Games.

Як і Lutris, він може здаватися повільним і кострубатим під час встановлення ігор. Дайте йому час.

## RetroArch

Встановіть [RetroArch](https://www.retroarch.com/) через _Install > Gaming > RetroArch_. Він постачається з повним набором ядер libretro (самих емуляторів), тож усі класичні системи покриті.

RetroArch повністю попередньо налаштований із прекрасним шейдером CRT Royale для ідеального ретро-вигляду. Його меню — це піксель-артний захід сонця над неоновою сіткою, виконаний у кольорах вашої поточної теми, з обкладинками поруч із кожною грою після того, як ви проскануєте свої ROM. Перемкніть тему — і меню підлаштується наступного разу, коли ви запустите RetroArch.

Щоб почати:

1. Покладіть свої файли BIOS у `~/Games/bios`, а ROM — у `~/Games/roms`.
2. Запустіть RetroArch, натиснувши `Super + Space` і ввівши `retro`.
3. Проскануйте каталог `~/Games/roms` — і ви готові грати.

Ви також можете додати улюблену гру як окремий пункт у меню Omarchy за допомогою _Install > Gaming > RetroArch Game Launcher_, який дозволяє вибрати ядро та ROM і одразу перейти до гри з `Super + Space`.

![Аркадна гра, запущена в RetroArch із CRT-фільтром](images/gaming-retroarch.webp)

## Minecraft

Встановіть Minecraft через _Install > Gaming > Minecraft_.

Як і Steam, він може потребувати деякого часу після входу чи запуску, перш ніж з’явиться наступний екран, і ви не отримаєте жодного зворотного зв’язку, поки чекаєте.

![Лаунчер Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Встановіть вебзастосунок Xbox Cloud Gaming через _Install > Gaming > Xbox Cloud Gaming_. Це «просто» вебзастосунок для сервісу, але він швидко запускається і чудово працює у 1080p.

Там, де сервіс доступний, Fortnite транслюється безкоштовно з обліковим записом Microsoft, а плани Game Pass із хмарною грою відкривають решту каталогу.

![Бібліотека Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Встановіть хмарний ігровий сервіс [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) через _Install > Gaming > NVIDIA GeForce NOW_. Ще один чудовий спосіб грати в ігри, недоступні нативно на Linux.

![Бібліотека ігор NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (стримінг ігор із ПК)

Встановіть [клієнт Moonlight](https://github.com/moonlight-stream/moonlight-qt) через _Install > Gaming > Moonlight_, і ви зможете транслювати ігри з ПК на Windows, де працює [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Якщо обидві машини підключені дротом, стрим відчувається як локальна гра. Встановіть нативну роздільну здатність, 120Hz і максимальний бітрейт — і ви зможете грати в ігри лише для Windows, як-от Valorant або Call of Duty, зі свого робочого столу Omarchy.

Ви також можете перетворити машину з Omarchy на хост, запустивши `omarchy install service sunshine`, що встановлює Sunshine і відкриває порти стримінгу Moonlight для вашої LAN і Tailscale.

## Gaming Tools

Встановіть MangoHud, Gamescope і GameMode одним махом через _Install > Gaming > Gaming Tools_. Ви використовуєте їх із параметрів запуску гри в Steam або іншому лаунчері:

| Параметр запуску | Що він робить |
| --- | --- |
| `MANGOHUD=1 %command%` | Показує оверлей із FPS і часом кадру |
| `gamemoderun %command%` | Надає грі пріоритет CPU |
| `gamescope -f -- %command%` | Запускає гру на весь екран у власному маленькому композиторі, ізольованому від робочого столу |

Вийдіть із системи та увійдіть знову після встановлення, щоб GameMode міг застосувати свої підвищення пріоритету.

## Ноутбуки з двома GPU

Деякі ігрові ноутбуки, як-от ASUS ROG Zephyrus G14, мають і енергоощадний інтегрований GPU, і виділений GPU для ігор. На таких ноутбуках у меню Omarchy є перемикач у розділі _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ використовує лише інтегрований GPU і тримає виділений вимкненим. Це варіант для тривалої роботи від батареї.
- _Switch to dGPU_ повертає до гібридного режиму, у якому виділений GPU доступний для ігор.

Показано лише той варіант, у якому ви наразі не перебуваєте. Коли ви його вибираєте, вас попросять підтвердити, а потім відбудеться перезавантаження, оскільки зміна набуває чинності лише за свіжого запуску. Під час першого перемикання також встановлюється інструмент `supergfxctl`, який виконує перемикання.

З термінала `omarchy device gpu hybrid` робить те саме. На машині з одним GPU цього пункту в меню взагалі немає.

## Контролери Xbox

Контролери Xbox просто працюють. Підключіть один за допомогою кабелю USB або створіть пару через Bluetooth (`Super + Ctrl + B`).

Якщо бездротовий контролер продовжує блимати після створення пари, запустіть _Install > Gaming > Xbox Controllers_, якщо він там є, потім забудьте контролер і створіть пару знову. Інші пристрої Bluetooth, можливо, також доведеться сполучати заново.

Якщо ви встановили інше ядро або утримували ядро Omarchy від оновлень, _Install > Gaming > Xbox Controllers_ додає підтримку Bluetooth, яка працює лише з вимкненим [Secure Boot](49-security.md#secure-boot). Щоб перейти на підписаний драйвер, поверніться лише до ядра Omarchy, дозвольте йому оновитися, а потім запустіть `omarchy install gaming xbox-controllers`.
