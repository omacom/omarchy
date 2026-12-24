# Игры

Omarchy нужен не только для _пРоДуКтИвНоСтИ_, он ещё и для удовольствия, а что может быть веселее игр? Благодаря невероятной работе Valve над [слоем совместимости Proton](https://en.wikipedia.org/wiki/Proton_(software)), который позволяет запускать игры для Windows на Linux, здесь теперь доступны десятки тысяч современных игр, в которые можно играть. Ах да, а вы знали, что [Steam Deck](https://store.steampowered.com/steamdeck/) на самом деле работает на Arch!

Каждый установщик игр находится в разделе _Install > Gaming_ в меню Omarchy (`Super + Space`), а _Remove > Gaming_ отменяет любой из них. После установки вы запускаете каждый из них, вводя его название там же, как и любое другое приложение.

| Установщик | Для чего он нужен | Машины |
| --- | --- | --- |
| [Steam](#steam) | Ваша библиотека Steam, с играми для Windows, запускаемыми через Proton | Все |
| [Epic Games](#epic-games) | Epic Games Launcher, включая Fortnite | Только x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Только x86 |
| [Lutris](#lutris-windows-games) | Игры для Windows из магазинов, таких как EA и Ubisoft Connect | Только x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming и ваша библиотека Epic | Только x86 |
| [RetroArch](#retroarch) | Эмуляция классических систем | Все |
| [Minecraft](#minecraft) | Minecraft | Только x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Облачный стриминг от Microsoft | Все |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Облачный стриминг от NVIDIA | Только x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Стриминг с вашего собственного игрового ПК | Все |
| [Xbox Controllers](#xbox-controllers) | Исправление для беспроводных контроллеров, которые не хотят сопрягаться | Все |

Пока игра в фокусе, курсор мыши не мешает: он скрывается после пары секунд неподвижности и возвращается, когда вы двигаете мышь. Удобно, когда вы играете с контроллером.

## Steam

Установите [Steam](https://store.steampowered.com/) через _Install > Gaming > Steam_.

Учтите, что Steam может запускаться 10-20 секунд, и никаких визуальных признаков того, что он загружается, не будет.

![Магазин Steam, работающий на Omarchy](images/gaming-steam.webp)

## Epic Games

Установите [Epic Games Launcher](https://launcher.epicgames.com/) через _Install > Gaming > Epic Games_.

### Fortnite

Fortnite работает на Omarchy в бета-версии Epic для Linux на ПК с Intel и AMD с настроенной Secure Boot:

1. Настройте [Secure Boot](49-security.md#secure-boot).
2. Установите Epic Games Launcher, войдите и установите Fortnite.
3. Запустите Fortnite и следуйте любым подсказкам Easy Anti-Cheat.

Турниры в бета-версии для Linux пока недоступны. См. [FAQ Epic о бета-версии для Linux](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Установите [Battle.net](https://eu.shop.battle.net/en-us) через _Install > Gaming > Battle.net_. Это даст вам такие игры, как Diablo, Starcraft и World of Warcraft, в виде отдельной установки, работающей под управлением GE-Proton (сборки Proton от сообщества), так что Steam, Lutris или Heroic не нужны.

![StarCraft, работающий через Battle.net](images/gaming-starcraft.webp)

## Lutris (игры для Windows)

Установите [Lutris](https://lutris.net/) через _Install > Gaming > Lutris_. Lutris — это способ играть в игры для Windows из магазинов, таких как EA и Ubisoft Connect, у которых здесь нет собственного установщика.

Установка немного корявая, и временами кажется, что ничего не происходит. Просто наберитесь терпения — всё работает в фоновом режиме.

## Heroic Launcher

Установите [Heroic Launcher](https://heroicgameslauncher.com/) через _Install > Gaming > Heroic Launcher_. Heroic — это лаунчер с открытым исходным кодом для игр из GOG и Amazon Prime Gaming, и он также может запускать вашу библиотеку Epic Games.

Как и Lutris, он может казаться медленным и корявым при установке игр. Дайте ему время.

## RetroArch

Установите [RetroArch](https://www.retroarch.com/) через _Install > Gaming > RetroArch_. Он поставляется с полным набором ядер libretro (самими эмуляторами), так что все классические системы охвачены.

RetroArch полностью предварительно настроен с красивым шейдером CRT Royale для того самого идеального ретро-вида. Его меню — закат в стиле пиксель-арт над неоновой сеткой, нарисованный в цветах вашей текущей темы, с обложками рядом с каждой игрой после того, как вы отсканируете ваши ROMs. Смените тему, и при следующем запуске RetroArch меню последует за ней.

Чтобы начать:

1. Поместите ваши файлы BIOS в `~/Games/bios`, а ваши ROMs в `~/Games/roms`.
2. Запустите RetroArch, нажав `Super + Space` и введя `retro`.
3. Отсканируйте каталог `~/Games/roms`, и вы готовы играть.

Вы также можете дать любимой игре отдельную запись в меню Omarchy с помощью _Install > Gaming > RetroArch Game Launcher_, что позволяет выбрать ядро и ROM и сразу прыгнуть в игру из `Super + Space`.

![Аркадная игра, работающая в RetroArch с CRT-фильтром](images/gaming-retroarch.webp)

## Minecraft

Установите Minecraft через _Install > Gaming > Minecraft_.

Как и Steam, после входа или запуска может пройти некоторое время, прежде чем появится следующий экран, и никакой обратной связи во время ожидания вы не получите.

![Лаунчер Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Установите веб-приложение Xbox Cloud Gaming через _Install > Gaming > Xbox Cloud Gaming_. Это «всего лишь» веб-приложение для сервиса, но оно быстро запускается и отлично работает в разрешении 1080p.

Там, где сервис доступен, Fortnite транслируется бесплатно с учётной записью Microsoft, а планы Game Pass с облачной игрой открывают остальную часть каталога.

![Библиотека Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Установите облачный игровой сервис [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) через _Install > Gaming > NVIDIA GeForce NOW_. Ещё один отличный способ поиграть в игры, которые недоступны на Linux нативно.

![Библиотека игр NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (стриминг игр с ПК)

Установите [клиент Moonlight](https://github.com/moonlight-stream/moonlight-qt) через _Install > Gaming > Moonlight_, и вы сможете транслировать игры с ПК на Windows, где работает [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Если обе машины подключены по проводу, стриминг ощущается как локальный. Установите нативное разрешение, 120Hz и максимальный битрейт, и вы сможете играть в игры только для Windows, такие как Valorant или Call of Duty, прямо с вашего рабочего стола Omarchy.

Вы также можете превратить машину с Omarchy в хост, выполнив `omarchy install service sunshine`, что устанавливает Sunshine и открывает порты стриминга Moonlight для вашей LAN и Tailscale.

## Ноутбуки с двумя GPU

Некоторые игровые ноутбуки, такие как ASUS ROG Zephyrus G14, имеют и экономичный интегрированный GPU, и выделенный GPU для игр. На таких машинах в меню Omarchy есть переключатель в разделе _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ использует только интегрированный GPU и держит выделенный выключенным. Это вариант для времени работы от батареи.
- _Switch to dGPU_ возвращает гибридный режим, в котором выделенный GPU доступен для игр.

Показывается только тот вариант, в котором вы сейчас не находитесь. Его выбор попросит вас подтвердить действие, а затем перезагрузится, поскольку изменение вступает в силу только при свежем запуске. В первый раз это также устанавливает инструмент `supergfxctl`, который и выполняет переключение.

Из терминала `omarchy device gpu hybrid` делает то же самое. На машине с одним GPU этой записи в меню вообще нет.

## Контроллеры Xbox

Контроллеры Xbox просто работают. Подключите один кабелем USB или выполните сопряжение по Bluetooth (`Super + Ctrl + B`).

Если беспроводной контроллер после сопряжения продолжает мигать, запустите _Install > Gaming > Xbox Controllers_, если такой пункт там есть, затем забудьте контроллер и выполните сопряжение снова. Другие устройства Bluetooth, возможно, тоже придётся сопрягать заново.

Если вы установили другое ядро или удерживали ядро Omarchy от обновлений, _Install > Gaming > Xbox Controllers_ добавляет поддержку Bluetooth, которая работает только при отключённой [Secure Boot](49-security.md#secure-boot). Чтобы переключиться на подписанный драйвер, вернитесь только на ядро Omarchy, дайте ему обновиться, а затем выполните `omarchy install gaming xbox-controllers`.
