# Игры

Omarchy нужен не только для _пРоДУкТиВнОсТи_, он ещё и для развлечений, а что может быть веселее игр? Omarchy поставляется с целым набором игровых возможностей — Steam и RetroArch для нативных и ретроигр, Epic Games Launcher, Battle.net, Lutris и Heroic для магазинов за пределами Steam, Moonlight для стриминга с ПК, Xbox Cloud Gaming + NVIDIA GeForce NOW для облачных игр, а также вечнозелёный Minecraft.

Благодаря невероятной работе Valve над [слоем совместимости Proton](https://en.wikipedia.org/wiki/Proton_(software)) на Linux теперь доступны десятки тысяч современных игр, в которые можно играть. Ах да, а вы знали, что [Steam Deck](https://store.steampowered.com/steamdeck/) на самом деле работает на Arch!

Все установщики игр находятся в разделе _Install > Gaming_ меню Omarchy (`Super + Space`). Если когда-нибудь захотите отменить один из них, используйте _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris и Heroic предлагаются только на машинах x86.

Пока игра находится в фокусе, курсор мыши не мешает: он скрывается через пару секунд бездействия и возвращается, когда вы двигаете мышь. Удобно, когда вы играете с контроллером.

## Steam

Установите [Steam](https://store.steampowered.com/), выбрав _Install > Gaming > Steam_ в меню Omarchy (`Super + Space`).

После установки вы сможете запускать Steam с помощью `Super + Space`.

Обратите внимание, что запуск Steam может занять 10-20 секунд, и он не будет давать никаких визуальных признаков того, что загружается.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Установите [Epic Games Launcher](https://launcher.epicgames.com/), выбрав _Install > Gaming > Epic Games_ в меню Omarchy (`Super + Space`).

### Fortnite

Fortnite работает на Omarchy в бета-версии Epic для Linux, на ПК с Intel и AMD с настроенным Secure Boot:

1. Настройте [Secure Boot](48-security.md#secure-boot).
2. Установите Epic Games Launcher, войдите в аккаунт и установите Fortnite.
3. Запустите Fortnite и следуйте любым подсказкам Easy Anti-Cheat.

Турниры в бета-версии для Linux пока недоступны. См. [FAQ Epic по бета-версии для Linux](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Установите [RetroArch](https://www.retroarch.com/), выбрав _Install > Gaming > RetroArch_ в меню Omarchy (`Super + Space`). Он поставляется с полным набором ядер libretro, так что все классические системы охвачены.

RetroArch полностью предварительно настроен с красивым шейдером CRT Royale для идеального ретро-вида. Его меню — это пиксельный закат над неоновой сеткой, нарисованный в цветах вашей текущей темы, с обложками рядом с каждой игрой после того, как вы отсканируете свои ROM. Смените тему, и меню последует за ней при следующем запуске RetroArch.

Чтобы начать:

1. Поместите файлы BIOS в `~/Games/bios`, а ROM — в `~/Games/roms`.
2. Запустите RetroArch с помощью `Super + Space` и ввода `retro`.
3. Отсканируйте каталог `~/Games/roms`, и вы готовы играть.

Вы также можете дать любимой игре отдельную запись в средстве запуска приложений с помощью _Install > Gaming > RetroArch Game Launcher_, что позволяет выбрать ядро и ROM и сразу переходить в игру из `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Установите веб-приложение Xbox Cloud Gaming, выбрав _Install > Gaming > Xbox Cloud Gaming_ в меню Omarchy (`Super + Space`). Это «всего лишь» веб-приложение для сервиса, но оно быстро запускается и отлично работает в 1080p.

Там, где сервис доступен, Fortnite транслируется бесплатно с аккаунтом Microsoft, а планы Game Pass с облачными играми открывают остальной каталог.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Установите сервис облачных игр [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), выбрав _Install > Gaming > NVIDIA GeForce NOW_ в меню Omarchy (`Super + Space`). Ещё один отличный способ играть в игры, недоступные нативно на Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Установите Minecraft, выбрав _Install > Gaming > Minecraft_ в меню Omarchy (`Super + Space`).

Как и в случае со Steam, обратите внимание, что после входа в систему или запуска может пройти некоторое время, прежде чем появится следующий экран, и вы не будете получать никакой обратной связи, пока ждёте.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Контроллеры Xbox

Контроллеры Xbox просто работают. Подключите один с помощью USB-кабеля или выполните сопряжение по Bluetooth (`Super + Ctrl + B`).

Если беспроводной контроллер продолжает мигать после сопряжения, запустите _Install > Gaming > Xbox Controllers_ в меню Omarchy (`Super + Space`), если он там есть, затем забудьте контроллер и выполните сопряжение снова. Другие Bluetooth-устройства, возможно, тоже потребуется сопрячь заново.

Если вы установили другое ядро или удерживали ядро Omarchy от обновлений, _Install > Gaming > Xbox Controllers_ добавляет поддержку Bluetooth для использования с отключённым Secure Boot. Чтобы перейти на подписанный драйвер, вернитесь просто к ядру Omarchy, дайте ему обновиться, затем запустите `omarchy install gaming xbox-controllers`.

## Moonlight (стриминг игр с ПК)

Установите [клиент Moonlight](https://github.com/moonlight-stream/moonlight-qt), выбрав _Install > Gaming > Moonlight_ в меню Omarchy (`Super + Space`), и вы сможете транслировать игры с ПК с Windows, на котором запущен [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Если оба компьютера подключены по кабелю, трансляция ощущается как локальная. Установите нативное разрешение, 120Hz и максимальную скорость передачи данных, и вы сможете играть в игры, доступные только для Windows, такие как Valorant или Call of Duty, со своего рабочего стола Omarchy.

Вы также можете превратить компьютер с Omarchy в хост, запустив `omarchy install service sunshine`, что установит Sunshine и откроет порты стриминга Moonlight для вашей LAN и Tailscale.

## Battle.net

Установите [Battle.net](https://eu.shop.battle.net/en-us), выбрав _Install > Gaming > Battle.net_ в меню Omarchy (`Super + Space`). Это даёт вам такие игры, как Diablo, Starcraft и World of Warcraft, в виде отдельной установки, работающей под GE-Proton — без необходимости в Steam, Lutris или Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (игры для Windows)

Установите [Lutris](https://lutris.net/), выбрав _Install > Gaming > Lutris_ в меню Omarchy (`Super + Space`). Lutris — это способ играть в игры для Windows из магазинов, таких как EA и Ubisoft Connect, у которых нет собственного установщика выше.

Установка немного корявая, и временами выглядит так, будто ничего не происходит — просто проявите терпение, она работает в фоновом режиме.

## Heroic Launcher

Установите [Heroic Launcher](https://heroicgameslauncher.com/), выбрав _Install > Gaming > Heroic Launcher_ в меню Omarchy (`Super + Space`). Heroic — это средство запуска с открытым исходным кодом для игр из GOG и Amazon Prime Gaming, и оно также может запускать вашу библиотеку Epic Games.

Как и Lutris, оно может казаться медленным и корявым при установке игр. Дайте ему время.
