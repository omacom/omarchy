# Игры

Omarchy создан не только для _пРоДуКтИвНоСтИ_ — он ещё и для развлечений, а что может быть веселее игр? Благодаря потрясающей работе Valve над [слоем совместимости Proton](https://en.wikipedia.org/wiki/Proton_(software)), который позволяет Windows-играм работать на Linux, теперь здесь можно играть в десятки тысяч современных игр. Ах да, а вы знали, что [Steam Deck](https://store.steampowered.com/steamdeck/) на самом деле работает на Arch!

Все установщики игр находятся в меню Omarchy (`Super + Space`) в разделе _Install > Gaming_, а раздел _Remove > Gaming_ удаляет любой из них. После установки вы запускаете каждый из них, просто введя его название там же, как и любое другое приложение.

| Установщик | Для чего нужен | Компьютеры |
| --- | --- | --- |
| [Steam](#steam) | Ваша библиотека Steam, в которой Windows-игры работают через Proton | Все |
| [Epic Games](#epic-games) | Epic Games Launcher, включая Fortnite | Только x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Только x86 |
| [Lutris](#lutris-windows-games) | Windows-игры из магазинов вроде EA и Ubisoft Connect | Только x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming и ваша библиотека Epic | Только x86 |
| [RetroArch](#retroarch) | Эмуляция классических систем | Все |
| [Minecraft](#minecraft) | Minecraft | Только x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Облачный стриминг от Microsoft | Все |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Облачный стриминг от NVIDIA | Только x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Стриминг с вашего собственного игрового ПК | Все |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope и GameMode | Все |
| [Xbox Controllers](#xbox-controllers) | Исправление для беспроводных контроллеров, которые не хотят подключаться | Все |

Пока игра в фокусе, курсор мыши не мешает: он скрывается после пары секунд без движения и возвращается, когда вы двигаете мышью. Удобно, когда играете с контроллером.

## Steam

Установите [Steam](https://store.steampowered.com/) через _Install > Gaming > Steam_.

Учтите, что Steam может запускаться 10-20 секунд и при этом никак не показывать, что он загружается.

![Магазин Steam, работающий на Omarchy](images/gaming-steam.webp)

## Epic Games

Установите [Epic Games Launcher](https://launcher.epicgames.com/) через _Install > Gaming > Epic Games_.

### Fortnite

Fortnite работает на Omarchy в Linux-бете Epic на ПК с Intel и AMD, где настроен Secure Boot:

1. Настройте [Secure Boot](49-security.md#secure-boot).
2. Установите Epic Games Launcher, войдите в аккаунт и установите Fortnite.
3. Запустите Fortnite и следуйте всем подсказкам Easy Anti-Cheat.

Турниры в Linux-бете пока недоступны. См. [часто задаваемые вопросы о Linux-бете Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Установите [Battle.net](https://eu.shop.battle.net/en-us) через _Install > Gaming > Battle.net_. Это даст вам такие игры, как Diablo, Starcraft и World of Warcraft, в виде отдельной установки, работающей под GE-Proton (созданная сообществом сборка Proton), так что Steam, Lutris или Heroic не нужны.

![StarCraft, работающий через Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows-игры)

Установите [Lutris](https://lutris.net/) через _Install > Gaming > Lutris_. Lutris — это способ играть в Windows-игры из магазинов вроде EA и Ubisoft Connect, для которых здесь нет собственного установщика.

Установка проходит немного коряво, и временами кажется, что ничего не происходит. Просто запаситесь терпением: всё работает в фоновом режиме.

## Heroic Launcher

Установите [Heroic Launcher](https://heroicgameslauncher.com/) через _Install > Gaming > Heroic Launcher_. Heroic — это лаунчер с открытым исходным кодом для игр из GOG и Amazon Prime Gaming, и он также может запускать вашу библиотеку Epic Games.

Как и Lutris, при установке игр он может казаться медленным и корявым. Дайте ему время.

## RetroArch

Установите [RetroArch](https://www.retroarch.com/) через _Install > Gaming > RetroArch_. Он поставляется с полным набором ядер libretro (самих эмуляторов), так что поддерживаются все классические системы.

RetroArch полностью предустановлен с красивым шейдером CRT Royale для идеального ретро-вида. Его меню — закат в пиксельной графике над неоновой сеткой, нарисованный в цветах вашей текущей темы, с обложкой рядом с каждой игрой, как только вы просканируете свои ROMs. Смените тему — и меню подхватит её при следующем запуске RetroArch.

Как начать:

1. Поместите файлы BIOS в `~/Games/bios`, а ROMs — в `~/Games/roms`.
2. Запустите RetroArch, нажав `Super + Space` и введя `retro`.
3. Просканируйте каталог `~/Games/roms` — и можно играть.

Вы также можете добавить любимую игру отдельным пунктом в меню Omarchy через _Install > Gaming > RetroArch Game Launcher_: там можно выбрать ядро и ROM и запускать игру напрямую из `Super + Space`.

![Аркадная игра, работающая в RetroArch с CRT-фильтром](images/gaming-retroarch.webp)

## Minecraft

Установите Minecraft через _Install > Gaming > Minecraft_.

Как и в случае со Steam, после входа или запуска может пройти некоторое время, прежде чем появится следующий экран, и пока вы ждёте, никакой обратной связи не будет.

![Лаунчер Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Установите веб-приложение Xbox Cloud Gaming через _Install > Gaming > Xbox Cloud Gaming_. Это «всего лишь» веб-приложение для сервиса, но оно быстро запускается и отлично работает в 1080p.

Там, где сервис доступен, Fortnite стримится бесплатно с аккаунтом Microsoft, а планы Game Pass с облачной игрой открывают остальной каталог.

![Библиотека Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Установите облачный игровой сервис [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) через _Install > Gaming > NVIDIA GeForce NOW_. Ещё один отличный способ играть в игры, недоступные нативно на Linux.

![Библиотека игр NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Стриминг игр с ПК)

Установите [клиент Moonlight](https://github.com/moonlight-stream/moonlight-qt) через _Install > Gaming > Moonlight_, и вы сможете стримить игры с ПК на Windows, на котором работает [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Если обе машины подключены по проводу, стрим ощущается как локальный. Установите нативное разрешение, 120Hz и максимальный битрейт — и сможете играть с рабочего стола Omarchy в игры только для Windows, такие как Valorant или Call of Duty.

Вы также можете превратить машину с Omarchy в хост, выполнив `omarchy install service sunshine`: эта команда установит Sunshine и откроет порты стриминга Moonlight для вашей LAN и Tailscale.

## Gaming Tools

Установите MangoHud, Gamescope и GameMode одним разом через _Install > Gaming > Gaming Tools_. Вы используете их из параметров запуска игры в Steam или другом лаунчере:

| Параметр запуска | Что он делает |
| --- | --- |
| `MANGOHUD=1 %command%` | Показывает оверлей с FPS и временем кадра |
| `gamemoderun %command%` | Даёт игре приоритет CPU |
| `gamescope -f -- %command%` | Запускает игру на полный экран в собственном маленьком композиторе, изолированно от рабочего стола |

После установки выйдите и войдите снова, чтобы GameMode мог применить свои повышения приоритета.

## Ноутбуки с двумя GPU

Некоторые игровые ноутбуки, такие как ASUS ROG Zephyrus G14, имеют и энергоэффективный интегрированный GPU, и выделенный GPU для игр. На таких машинах в меню Omarchy есть переключатель в разделе _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ использует только интегрированный GPU и держит выделенный выключенным. Это вариант для экономии заряда батареи.
- _Switch to dGPU_ возвращает гибридный режим, в котором выделенный GPU доступен для игр.

Показывается только тот вариант, в котором вы сейчас не находитесь. При выборе он попросит подтверждение, а затем перезагрузится, поскольку изменение вступает в силу только при свежем запуске. В первый раз он также установит инструмент `supergfxctl`, который выполняет переключение.

Из терминала то же самое делает `omarchy device gpu hybrid`. На машине с одним GPU этого пункта в меню вообще нет.

## Xbox Controllers

Контроллеры Xbox просто работают. Подключите один по USB-кабелю или сопрягите его по Bluetooth (`Super + Ctrl + B`).

Если беспроводной контроллер продолжает мигать после сопряжения, запустите _Install > Gaming > Xbox Controllers_, если он там есть, затем забудьте контроллер и сопрягите его снова. Другие Bluetooth-устройства, возможно, тоже придётся сопрягать заново.

Если вы установили другое ядро или удерживали ядро Omarchy от обновлений, _Install > Gaming > Xbox Controllers_ добавляет поддержку Bluetooth, которая работает только при выключенном [Secure Boot](49-security.md#secure-boot). Чтобы перейти на подписанный драйвер, вернитесь только к ядру Omarchy, дайте ему обновиться, а затем выполните `omarchy install gaming xbox-controllers`.
