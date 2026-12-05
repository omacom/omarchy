# Игры

Omarchy нужен не только для _pRoDUcTiVItY_, он ещё и для удовольствия, а что может быть веселее игр? Omarchy поставляется с целым набором игровых возможностей — Steam и RetroArch для нативных и ретро-игр, Epic Games Launcher, Battle.net, Lutris и Heroic для магазинов вне Steam, Moonlight для стриминга с PC, Xbox Cloud Gaming + NVIDIA GeForce NOW для облачного гейминга, плюс вечно актуальный Minecraft.

Благодаря невероятной работе Valve над [слоем совместимости Proton](https://en.wikipedia.org/wiki/Proton_(software)) теперь на Linux играбельны десятки тысяч современных игр. Ах да, а вы знали, что [Steam Deck](https://store.steampowered.com/steamdeck/) на самом деле работает на Arch!

Все установщики игр находятся в разделе _Install > Gaming_ меню Omarchy (`Super + Space`). Если захотите когда-нибудь отменить один из них, используйте _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris и Heroic предлагаются только на машинах x86.

Пока игра в фокусе, курсор мыши не мешает: он скрывается после пары секунд без движения и возвращается, когда вы двигаете мышь. Удобно, когда играете с контроллером.

## Steam

Установите [Steam](https://store.steampowered.com/), выбрав _Install > Gaming > Steam_ в меню Omarchy (`Super + Space`).

После установки вы сможете запускать Steam с помощью `Super + Space`.

Учтите, что Steam может запускаться 10-20 секунд и не будет давать никакой визуальной обратной связи о том, что он загружается.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Установите [Epic Games Launcher](https://launcher.epicgames.com/), выбрав _Install > Gaming > Epic Games_ в меню Omarchy (`Super + Space`).

### Fortnite

Fortnite работает на Omarchy в бета-версии Epic для Linux, на PC с Intel и AMD при настроенном Secure Boot:

1. Настройте [Secure Boot](48-security.md#secure-boot).
2. Установите Epic Games Launcher, войдите в аккаунт и установите Fortnite.
3. Запустите Fortnite и следуйте любым подсказкам Easy Anti-Cheat.

Турниры в бета-версии для Linux пока недоступны. См. [FAQ Epic о бета-версии для Linux](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Установите [RetroArch](https://www.retroarch.com/), выбрав _Install > Gaming > RetroArch_ в меню Omarchy (`Super + Space`). Он поставляется с полным набором ядер libretro, так что охвачены все классические системы.

RetroArch полностью преднастроен с красивым шейдером CRT Royale для идеального ретро-вида. Его меню — пиксельный закат над неоновой сеткой, нарисованный в цветах вашей текущей темы, с обложками рядом с каждой игрой после того, как вы отсканируете свои ROMs. Смените тему — и меню последует за ней при следующем запуске RetroArch.

Чтобы начать:

1. Поместите файлы BIOS в `~/Games/bios`, а ROMs — в `~/Games/roms`.
2. Запустите RetroArch, нажав `Super + Space` и набрав `retro`.
3. Отсканируйте каталог `~/Games/roms` — и вы готовы играть.

Вы также можете дать любимой игре отдельную запись в лаунчере приложений с помощью _Install > Gaming > RetroArch Game Launcher_, который позволяет выбрать ядро и ROM и сразу перейти в игру из `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Установите веб-приложение Xbox Cloud Gaming, выбрав _Install > Gaming > Xbox Cloud Gaming_ в меню Omarchy (`Super + Space`). Это «всего лишь» веб-приложение для сервиса, но оно быстро запускается и отлично работает в 1080p.

Там, где сервис доступен, Fortnite стримится бесплатно с аккаунтом Microsoft, а планы Game Pass с облачной игрой открывают остальной каталог.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Установите облачный игровой сервис [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), выбрав _Install > Gaming > NVIDIA GeForce NOW_ в меню Omarchy (`Super + Space`). Ещё один отличный способ играть в игры, недоступные нативно на Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Установите Minecraft, выбрав _Install > Gaming > Minecraft_ в меню Omarchy (`Super + Space`).

Как и Steam, учтите, что после входа или запуска может пройти некоторое время, прежде чем появится следующий экран, и вы не получите никакой обратной связи, пока ждёте.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Контроллеры Xbox

Контроллеры Xbox просто работают. Подключите один с помощью USB-кабеля или соедините его по Bluetooth (`Super + Ctrl + B`).

Если беспроводной контроллер продолжает мигать после сопряжения, запустите _Install > Gaming > Xbox Controllers_ из меню Omarchy (`Super + Space`), если он там есть, затем забудьте контроллер и соедините его снова. Другие Bluetooth-устройства, возможно, тоже придётся сопрягать заново.

Если вы установили другое ядро или удерживали ядро Omarchy от обновлений, _Install > Gaming > Xbox Controllers_ добавляет поддержку Bluetooth для использования при выключенном Secure Boot. Чтобы перейти на подписанный драйвер, вернитесь только к ядру Omarchy, дайте ему обновиться, затем выполните `omarchy install gaming xbox-controllers`.

## Игровые инструменты

Установите MangoHud, Gamescope и GameMode одним махом, выбрав _Install > Gaming > Gaming Tools_ в меню Omarchy (`Super + Space`). Используйте их из параметров запуска игры в Steam или другом лаунчере: `MANGOHUD=1 %command%` показывает оверлей с FPS и временем кадра, `gamemoderun %command%` даёт игре приоритет CPU, а `gamescope -f -- %command%` запускает её в собственном микрокомпозиторе. Выйдите и войдите снова после установки, чтобы GameMode мог применить свои повышения приоритета.

## Moonlight (Стриминг игр с PC)

Установите [клиент Moonlight](https://github.com/moonlight-stream/moonlight-qt), выбрав _Install > Gaming > Moonlight_ в меню Omarchy (`Super + Space`), и вы сможете стримить игры с PC на Windows, на котором запущен [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Если обе машины подключены по проводу, стрим ощущается как локальный. Установите нативное разрешение, 120Hz и максимальный битрейт — и вы сможете играть в игры только для Windows, такие как Valorant или Call of Duty, прямо со своего рабочего стола Omarchy.

Вы также можете превратить машину с Omarchy в хост, выполнив `omarchy install service sunshine`, что установит Sunshine и откроет порты стриминга Moonlight для вашей LAN и Tailscale.

## Battle.net

Установите [Battle.net](https://eu.shop.battle.net/en-us), выбрав _Install > Gaming > Battle.net_ в меню Omarchy (`Super + Space`). Это даст вам такие игры, как Diablo, Starcraft и World of Warcraft, в виде отдельной установки, работающей под GE-Proton — без необходимости в Steam, Lutris или Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Игры для Windows)

Установите [Lutris](https://lutris.net/), выбрав _Install > Gaming > Lutris_ в меню Omarchy (`Super + Space`). Lutris — это способ играть в игры для Windows из магазинов, таких как EA и Ubisoft Connect, у которых нет собственного установщика выше.

Установка немного корявая и временами выглядит так, будто ничего не происходит — просто наберитесь терпения, всё работает в фоне.

## Heroic Launcher

Установите [Heroic Launcher](https://heroicgameslauncher.com/), выбрав _Install > Gaming > Heroic Launcher_ в меню Omarchy (`Super + Space`). Heroic — это лаунчер с открытым исходным кодом для игр из GOG и Amazon Prime Gaming, и он также может запускать вашу библиотеку Epic Games.

Как и Lutris, при установке игр он может ощущаться медленным и корявым. Дайте ему время.
