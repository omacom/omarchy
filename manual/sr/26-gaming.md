# Гејминг

Omarchy није само за _pRoDUcTiVItY_, већ је и за забаву, а шта је забавније од гејминга? Omarchy долази са читавим пакетом гејминг опција — Steam и RetroArch за нативно и ретро играње, Epic Games Launcher, Battle.net, Lutris и Heroic за продавнице које нису Steam, Moonlight за стримовање са PC-ја, Xbox Cloud Gaming + NVIDIA GeForce NOW за клауд, плус увек популарни Minecraft.

Захваљујући невероватном раду компаније Valve на [Proton слоју за компатибилност](https://en.wikipedia.org/wiki/Proton_(software)), сада постоје десетине хиљада модерних игара које се могу играти на Linux-у. Ох, и да ли сте знали да [Steam Deck](https://store.steampowered.com/steamdeck/) заправо покреће Arch!

Сви инсталери за игре налазе се под _Install > Gaming_ у Omarchy менију (`Super + Space`). Ако икада пожелите да поништите неки од њих, користите _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris и Heroic нуде се само на x86 машинама.

Док је игра у фокусу, показивач миша се склања с пута: сакрива се после пар секунди мировања и враћа се када померите миш. Згодно када играте контролером.

## Steam

Инсталирајте [Steam](https://store.steampowered.com/) тако што ћете изабрати _Install > Gaming > Steam_ из Omarchy менија (`Super + Space`).

Након што га инсталирате, моћи ћете да покренете Steam помоћу `Super + Space`.

Имајте на уму да Steam-у може бити потребно 10-20 секунди да се покрене и да неће пружити никакву визуелну повратну информацију да се учитава.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Инсталирајте [Epic Games Launcher](https://launcher.epicgames.com/) тако што ћете изабрати _Install > Gaming > Epic Games_ из Omarchy менија (`Super + Space`). Ово је Epic-ов сопствени нативни Linux ланчер, још увек у прегледу, и сам подешава Proton први пут када је Windows игри потребан. Игре које се ослањају на anti-cheat, као што је Fortnite, још увек не раде на Linux-у.

## RetroArch

Инсталирајте [RetroArch](https://www.retroarch.com/) тако што ћете изабрати _Install > Gaming > RetroArch_ из Omarchy менија (`Super + Space`). Долази са пуним скупом libretro језгара, тако да су сви класични системи покривени.

RetroArch је у потпуности унапред конфигурисан са прелепим CRT Royale шејдером за тај савршени ретро изглед. Његов мени је пиксел-арт залазак сунца изнад неонске мреже, нацртан у бојама ваше тренутне теме, са омотом игре поред сваке игре након што скенирате своје ROM-ове. Промените тему и мени ће је пратити следећи пут када покренете RetroArch.

Да бисте почели:

1. Убаците своје BIOS датотеке у `~/Games/bios`, а своје ROM-ове у `~/Games/roms`.
2. Покрените RetroArch помоћу `Super + Space` и куцањем `retro`.
3. Скенирајте директоријум `~/Games/roms` и спремни сте за игру.

Омиљеној игри можете дати и сопствени унос у покретачу апликација помоћу _Install > Gaming > RetroArch Game Launcher_, што вам омогућава да изаберете језгро и ROM и скочите право у игру из `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Инсталирајте веб апликацију Xbox Cloud Gaming тако што ћете изабрати _Install > Gaming > Xbox Cloud Gaming_ из Omarchy менија (`Super + Space`). То је „само” веб апликација за сервис, али се брзо покреће и одлично ради у 1080p.

Ако већ имате Xbox Game Pass, ово је солидан начин да играте Fortnite и друге наслове које не можете нативно да покренете на Linux-у.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Инсталирајте клауд-гејминг сервис [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) тако што ћете изабрати _Install > Gaming > NVIDIA GeForce NOW_ из Omarchy менија (`Super + Space`). Још један одличан начин да играте наслове који нису доступни нативно на Linux-у.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Инсталирајте Minecraft тако што ћете изабрати _Install > Gaming > Minecraft_ из Omarchy менија (`Super + Space`).

Као и код Steam-а, имајте на уму да може потрајати док се након пријављивања или покретања не појави следећи екран и да нећете добити никакву повратну информацију док чекате.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Инсталирајте подршку за Bluetooth Xbox контролере тако што ћете изабрати _Install > Gaming > Xbox Controllers_ из Omarchy менија (`Super + Space`). Упарите контролере преко Bluetooth-а (`Super + Ctrl + B`) и они ће радити у свим вашим играма. Ово вам није потребно ако контролер само повезујете жицом помоћу USB-C кабла.

## Moonlight (Стримовање игара са PC-ја)

Инсталирајте [Moonlight клијент](https://github.com/moonlight-stream/moonlight-qt) тако што ћете изабрати _Install > Gaming > Moonlight_ из Omarchy менија (`Super + Space`), и моћи ћете да стримујете игре са Windows PC-ја на коме ради [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ако су и ваша Omarchy машина и удаљени гејминг PC повезани жицом, искуство се не разликује од локалног играња. Повећајте резолуцију на нативну, подесите освежавање на 120Hz и максимизирајте битрејт — ово је најбољи начин да играте такмичарске пуцачине као што је Fortnite на Linux-у.

Omarchy машину можете претворити и у хост покретањем `omarchy install service sunshine`, што инсталира Sunshine и отвара портове за Moonlight стримовање за ваш LAN и Tailscale.

## Battle.net

Инсталирајте [Battle.net](https://eu.shop.battle.net/en-us) тако што ћете изабрати _Install > Gaming > Battle.net_ из Omarchy менија (`Super + Space`). Ово вам даје наслове као што су Diablo, Starcraft и World of Warcraft као самосталну инсталацију која ради под GE-Proton-ом — није потребан Steam, Lutris нити Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows игре)

Инсталирајте [Lutris](https://lutris.net/) тако што ћете изабрати _Install > Gaming > Lutris_ из Omarchy менија (`Super + Space`). Lutris је начин да играте Windows игре из продавница као што су EA и Ubisoft Connect које изнад немају сопствени инсталер.

Инсталација је помало незграпна и понекад изгледа као да се ништа не дешава — само будите стрпљиви, ради у позадини.

## Heroic Launcher

Инсталирајте [Heroic Launcher](https://heroicgameslauncher.com/) тако што ћете изабрати _Install > Gaming > Heroic Launcher_ из Omarchy менија (`Super + Space`). Heroic је ланчер отвореног кода за игре са GOG-а и Amazon Prime Gaming-а, а може да покреће и вашу Epic Games библиотеку.

Као и Lutris, може деловати споро и незграпно док инсталира игре. Дајте му времена.
