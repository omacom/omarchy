# Игры

Omarchy — это не только для _пРоДУкТиВнОсТь_, это ещё и для удовольствия, а что может быть веселее игр? Omarchy поставляется с целым набором игровых возможностей — Steam и RetroArch для нативных и ретроигр, Epic Games Launcher, Battle.net, Lutris и Heroic для магазинов вне Steam, Moonlight для стриминга с PC, Xbox Cloud Gaming + NVIDIA GeForce NOW для облачных игр, плюс нестареющий Minecraft.

Благодаря невероятной работе Valve над [слоем совместимости Proton](https://en.wikipedia.org/wiki/Proton_(software)) теперь на Linux можно играть в десятки тысяч современных игр. И да, вы знали, что [Steam Deck](https://store.steampowered.com/steamdeck/) на самом деле работает на Arch!

Все установщики игр находятся в разделе _Установка > Игры_ меню Omarchy (`Super + Space`). Если захотите отменить установку, используйте _Удаление > Игры_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris и Heroic предлагаются только на машинах x86.

Пока игра находится в фокусе, курсор мыши не мешает: он скрывается после пары секунд неподвижности и возвращается, когда вы двигаете мышь. Удобно, когда играете с контроллером.

## Steam

Установите [Steam](https://store.steampowered.com/), выбрав _Установка > Игры > Steam_ в меню Omarchy (`Super + Space`).

После установки вы сможете запускать Steam с помощью `Super + Space`.

Учтите, что Steam может запускаться 10-20 секунд, и он никак не будет показывать, что загружается.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Установите [Epic Games Launcher](https://launcher.epicgames.com/), выбрав _Установка > Игры > Epic Games_ в меню Omarchy (`Super + Space`). Это собственный нативный лаунчер Epic для Linux, пока ещё в предварительной версии, и он сам настраивает Proton при первом запуске игры для Windows, которой он нужен. Игры, зависящие от античита, такие как Fortnite, на Linux пока не работают.

## RetroArch

Установите [RetroArch](https://www.retroarch.com/), выбрав _Установка > Игры > RetroArch_ в меню Omarchy (`Super + Space`). Он поставляется с полным набором ядер libretro, так что все классические системы охвачены.

RetroArch полностью преднастроен с красивым шейдером CRT Royale для идеального ретро-вида.

Чтобы начать:

1. Поместите файлы BIOS в `~/Games/bios`, а ROM — в `~/Games/roms`.
2. Запустите RetroArch с помощью `Super + Space` и ввода `retro`.
3. Просканируйте каталог `~/Games/roms`, и можно играть.

Вы также можете дать любимой игре отдельную запись в лаунчере приложений с помощью _Установка > Игры > RetroArch Game Launcher_, что позволяет выбрать ядро и ROM и сразу переходить в игру из `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Установите веб-приложение Xbox Cloud Gaming, выбрав _Установка > Игры > Xbox Cloud Gaming_ в меню Omarchy (`Super + Space`). Это «всего лишь» веб-приложение для сервиса, но оно быстро запускается и отлично работает в 1080p.

Если у вас уже есть Xbox Game Pass, это отличный способ играть в Fortnite и другие игры, которые нельзя запустить нативно на Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Установите облачный игровой сервис [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), выбрав _Установка > Игры > NVIDIA GeForce NOW_ в меню Omarchy (`Super + Space`). Ещё один отличный способ играть в игры, недоступные нативно на Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Установите Minecraft, выбрав _Установка > Игры > Minecraft_ в меню Omarchy (`Super + Space`).

Как и в случае со Steam, учтите, что после входа или запуска может пройти некоторое время, прежде чем появится следующий экран, и вы не получите никакой обратной связи, пока ждёте.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Установите поддержку Bluetooth-контроллеров Xbox, выбрав _Установка > Игры > Xbox Controllers_ в меню Omarchy (`Super + Space`). Подключите контроллеры через Bluetooth (`Super + Ctrl + B`), и они будут работать во всех ваших играх. Это не нужно, если вы просто подключаете контроллер кабелем USB-C.

## Moonlight (Стриминг игр с PC)

Установите [клиент Moonlight](https://github.com/moonlight-stream/moonlight-qt), выбрав _Установка > Игры > Moonlight_ в меню Omarchy (`Super + Space`), и вы сможете стримить игры с PC под управлением Windows, на котором запущен [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Если и ваша машина с Omarchy, и удалённый игровой PC подключены кабелем, впечатления неотличимы от локальной игры. Поднимите разрешение до нативного, установите частоту обновления 120Hz и максимальный битрейт — это лучший способ играть в соревновательные шутеры, такие как Fortnite, на Linux.

Вы также можете превратить машину с Omarchy в хост, выполнив `omarchy install service sunshine`, что установит Sunshine и откроет порты стриминга Moonlight для вашей LAN и Tailscale.

## Battle.net

Установите [Battle.net](https://eu.shop.battle.net/en-us), выбрав _Установка > Игры > Battle.net_ в меню Omarchy (`Super + Space`). Это даст вам такие игры, как Diablo, Starcraft и World of Warcraft, в виде отдельной установки, работающей под GE-Proton — без необходимости в Steam, Lutris или Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Игры для Windows)

Установите [Lutris](https://lutris.net/), выбрав _Установка > Игры > Lutris_ в меню Omarchy (`Super + Space`). Lutris — это способ играть в игры для Windows из магазинов, таких как EA и Ubisoft Connect, у которых нет собственного установщика выше.

Установка немного кривая и временами выглядит так, будто ничего не происходит — просто наберитесь терпения, всё работает в фоне.

## Heroic Launcher

Установите [Heroic Launcher](https://heroicgameslauncher.com/), выбрав _Установка > Игры > Heroic Launcher_ в меню Omarchy (`Super + Space`). Heroic — это лаунчер с открытым исходным кодом для игр из GOG и Amazon Prime Gaming, и он также может запускать вашу библиотеку Epic Games.

Как и Lutris, он может казаться медленным и кривым при установке игр. Дайте ему время.
