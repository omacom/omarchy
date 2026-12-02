# Игры

Omarchy — это не только про _пРоДуКтИвНоСтЬ_, это ещё и про развлечения, а что может быть веселее игр? Omarchy поставляется с целым набором игровых возможностей — Steam и RetroArch для нативных и ретро-игр, Epic Games Launcher, Battle.net, Lutris и Heroic для магазинов вне Steam, Moonlight для стриминга с PC, Xbox Cloud Gaming + NVIDIA GeForce NOW для облака, плюс вечно актуальный Minecraft.

Благодаря невероятной работе Valve над [слоем совместимости Proton](https://en.wikipedia.org/wiki/Proton_(software)) сейчас на Linux доступны десятки тысяч современных игр, в которые можно играть. Ах да, а вы знали, что [Steam Deck](https://store.steampowered.com/steamdeck/) на самом деле работает на Arch!

Все установщики игр находятся в разделе _Install > Gaming_ в меню Omarchy (`Super + Space`). Если захотите отменить один из них, используйте _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris и Heroic предлагаются только на машинах x86.

## Steam

Установите [Steam](https://store.steampowered.com/), выбрав _Install > Gaming > Steam_ в меню Omarchy (`Super + Space`).

После установки вы сможете запускать Steam с помощью `Super + Space`.

Учтите, что Steam может запускаться 10-20 секунд, и он никак не покажет визуально, что загружается.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Установите [Epic Games Launcher](https://launcher.epicgames.com/), выбрав _Install > Gaming > Epic Games_ в меню Omarchy (`Super + Space`). Это собственный нативный лаунчер Epic для Linux, пока ещё в preview, и он сам настраивает Proton при первом запуске Windows-игры, которой он нужен. Игры, зависящие от античита, вроде Fortnite, на Linux пока не работают.

## RetroArch

Установите [RetroArch](https://www.retroarch.com/), выбрав _Install > Gaming > RetroArch_ в меню Omarchy (`Super + Space`). Он поставляется с полным набором ядер libretro, так что все классические системы охвачены.

RetroArch полностью предконфигурирован с красивым шейдером CRT Royale для идеального ретро-вида.

Чтобы начать:

1. Сбросьте файлы BIOS в `~/Games/bios`, а ROM — в `~/Games/roms`.
2. Запустите RetroArch с помощью `Super + Space` и введите `retro`.
3. Просканируйте каталог `~/Games/roms` — и можно играть.

Любимой игре можно также дать отдельную запись в лаунчере приложений с помощью _Install > Gaming > RetroArch Game Launcher_, который позволяет выбрать ядро и ROM и сразу перейти в игру из `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Установите веб-приложение Xbox Cloud Gaming, выбрав _Install > Gaming > Xbox Cloud Gaming_ в меню Omarchy (`Super + Space`). Это «всего лишь» веб-приложение для сервиса, но оно быстро запускается и отлично работает в 1080p.

Если у вас уже есть Xbox Game Pass, это надёжный способ играть в Fortnite и другие игры, которые нельзя запустить нативно на Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Установите облачный игровой сервис [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), выбрав _Install > Gaming > NVIDIA GeForce NOW_ в меню Omarchy (`Super + Space`). Ещё один отличный способ играть в игры, недоступные нативно на Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Установите Minecraft, выбрав _Install > Gaming > Minecraft_ в меню Omarchy (`Super + Space`).

Как и со Steam, учтите, что после входа или запуска может пройти некоторое время, прежде чем появится следующий экран, и пока вы ждёте, никакой обратной связи не будет.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Установите поддержку Bluetooth-контроллеров Xbox, выбрав _Install > Gaming > Xbox Controllers_ в меню Omarchy (`Super + Space`). Сопрягите контроллеры по Bluetooth (`Super + Ctrl + B`), и они будут работать во всех ваших играх. Это не нужно, если вы просто подключаете контроллер кабелем USB-C.

## Moonlight (стриминг игр с PC)

Установите [клиент Moonlight](https://github.com/moonlight-stream/moonlight-qt), выбрав _Install > Gaming > Moonlight_ в меню Omarchy (`Super + Space`), и вы сможете стримить игры с Windows PC, на котором запущен [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Если и ваша машина с Omarchy, и удалённый игровой PC подключены по кабелю, впечатления неотличимы от локальной игры. Выкрутите разрешение до нативного, установите частоту обновления 120Hz и максимальный битрейт — это лучший способ играть в соревновательные шутеры вроде Fortnite на Linux.

Вы также можете превратить машину с Omarchy в хост, запустив `omarchy install service sunshine`, — это установит Sunshine и откроет порты стриминга Moonlight для вашей LAN и Tailscale.

## Battle.net

Установите [Battle.net](https://eu.shop.battle.net/en-us), выбрав _Install > Gaming > Battle.net_ в меню Omarchy (`Super + Space`). Это даёт вам такие игры, как Diablo, Starcraft и World of Warcraft, в виде отдельной установки, работающей под GE-Proton, — не нужны ни Steam, ни Lutris, ни Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (игры для Windows)

Установите [Lutris](https://lutris.net/), выбрав _Install > Gaming > Lutris_ в меню Omarchy (`Super + Space`). Lutris — это способ играть в Windows-игры из магазинов вроде EA и Ubisoft Connect, у которых нет собственного установщика выше.

Установка проходит немного коряво, и временами выглядит так, будто ничего не происходит, — просто наберитесь терпения, всё работает в фоне.

## Heroic Launcher

Установите [Heroic Launcher](https://heroicgameslauncher.com/), выбрав _Install > Gaming > Heroic Launcher_ в меню Omarchy (`Super + Space`). Heroic — это лаунчер с открытым исходным кодом для игр из GOG и Amazon Prime Gaming, и он также может запускать вашу библиотеку Epic Games.

Как и Lutris, при установке игр он может казаться медленным и корявым. Дайте ему время.
