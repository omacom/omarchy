# Игры

Omarchy — это не только про _пРоИЗвОдИтЕЛьНоСтЬ_, но и про развлечения, а что может быть веселее игр? Omarchy поставляется с целым набором игровых возможностей — Steam и RetroArch для нативных и ретро-игр, Epic Games Launcher, Battle.net, Lutris и Heroic для магазинов за пределами Steam, Moonlight для стриминга с PC, Xbox Cloud Gaming + NVIDIA GeForce NOW для облачного гейминга, а также нестареющий Minecraft.

Благодаря невероятной работе Valve над [слоем совместимости Proton](https://en.wikipedia.org/wiki/Proton_(software)), теперь на Linux доступны десятки тысяч современных игр, в которые можно играть. О, а вы знали, что [Steam Deck](https://store.steampowered.com/steamdeck/) на самом деле работает на Arch!

Все установщики игр находятся в разделе _Install > Gaming_ меню Omarchy (`Super + Space`). Если когда-нибудь захотите отменить установку, используйте _Remove > Gaming_. Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris и Heroic предлагаются только на машинах x86.

## Steam

Установите [Steam](https://store.steampowered.com/), выбрав _Install > Gaming > Steam_ в меню Omarchy (`Super + Space`).

После установки вы сможете запускать Steam с помощью `Super + Space`.

Учтите, что Steam может запускаться 10-20 секунд и никак не будет показывать, что он загружается.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Установите [Epic Games Launcher](https://launcher.epicgames.com/), выбрав _Install > Gaming > Epic Games Launcher_ в меню Omarchy (`Super + Space`). Это собственный нативный лаунчер Epic для Linux, пока ещё находящийся в предварительной версии, и он сам настраивает Proton при первом запуске игры для Windows, которой он нужен. Игры, зависящие от античита, такие как Fortnite, пока не работают на Linux.

## RetroArch

Установите [RetroArch](https://www.retroarch.com/), выбрав _Install > Gaming > RetroArch_ в меню Omarchy (`Super + Space`). Он поставляется с полным набором ядер libretro, так что все классические системы covered.

RetroArch полностью предварительно настроен с красивым шейдером CRT Royale для идеального ретро-вида.

Чтобы начать:

1. Поместите файлы BIOS в `~/Games/bios`, а ROM — в `~/Games/roms`.
2. Запустите RetroArch с помощью `Super + Space` и ввода `retro`.
3. Просканируйте каталог `~/Games/roms`, и вы готовы играть.

Вы также можете добавить любимую игру отдельной записью в средство запуска приложений с помощью _Install > Gaming > RetroArch Game Launcher_, которое позволяет выбрать ядро и ROM и сразу переходить в игру из `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Установите веб-приложение Xbox Cloud Gaming, выбрав _Install > Gaming > Xbox Cloud Gaming_ в меню Omarchy (`Super + Space`). Это «всего лишь» веб-приложение для этого сервиса, но оно быстро запускается и отлично работает в разрешении 1080p.

Если у вас уже есть Xbox Game Pass, это надёжный способ играть в Fortnite и другие игры, которые нельзя запустить нативно на Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Установите облачный игровой сервис [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), выбрав _Install > Gaming > NVIDIA GeForce NOW_ в меню Omarchy (`Super + Space`). Ещё один отличный способ играть в игры, недоступные нативно на Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Установите Minecraft, выбрав _Install > Gaming > Minecraft_ в меню Omarchy (`Super + Space`).

Как и в случае со Steam, учтите, что после входа в систему или запуска может пройти некоторое время, прежде чем появится следующий экран, и во время ожидания вы не получите никакой обратной связи.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Контроллеры Xbox

Установите поддержку контроллеров Xbox с Bluetooth, выбрав _Install > Gaming > Xbox Controllers_ в меню Omarchy (`Super + Space`). Подключите контроллеры через Bluetooth (`Super + Ctrl + B`), и они будут работать во всех ваших играх. Это не нужно, если вы просто подключаете контроллер кабелем USB-C.

## Moonlight (стриминг игр с PC)

Установите [клиент Moonlight](https://github.com/moonlight-stream/moonlight-qt), выбрав _Install > Gaming > Moonlight_ в меню Omarchy (`Super + Space`), и вы сможете транслировать игры с PC под управлением Windows, на котором запущен [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Если и ваша машина с Omarchy, и удалённый игровой PC подключены проводным соединением, впечатления будут неотличимы от локальной игры. Поднимите разрешение до нативного, установите частоту обновления 120Hz и максимальный битрейт — это лучший способ играть в соревновательные шутеры, такие как Fortnite, на Linux.

Вы также можете превратить машину с Omarchy в хост, выполнив `omarchy install service sunshine`, что установит Sunshine и откроет порты стриминга Moonlight для вашей LAN и Tailscale.

## Battle.net

Установите [Battle.net](https://eu.shop.battle.net/en-us), выбрав _Install > Gaming > Battle.net_ в меню Omarchy (`Super + Space`). Это даст вам такие игры, как Diablo, Starcraft и World of Warcraft, в виде отдельной установки, работающей под управлением GE-Proton — Steam, Lutris или Heroic не нужны.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (игры для Windows)

Установите [Lutris](https://lutris.net/), выбрав _Install > Gaming > Lutris_ в меню Omarchy (`Super + Space`). Lutris — это способ играть в игры для Windows из таких магазинов, как EA и Ubisoft Connect, у которых нет собственного установщика выше.

Установка немного неуклюжая, и временами кажется, что ничего не происходит, — просто наберитесь терпения, она работает в фоновом режиме.

## Heroic Launcher

Установите [Heroic Launcher](https://heroicgameslauncher.com/), выбрав _Install > Gaming > Heroic Launcher_ в меню Omarchy (`Super + Space`). Heroic — это лаунчер с открытым исходным кодом для игр из GOG и Amazon Prime Gaming, и он также может запускать вашу библиотеку Epic Games.

Как и Lutris, при установке игр он может казаться медленным и неуклюжим. Дайте ему время.
