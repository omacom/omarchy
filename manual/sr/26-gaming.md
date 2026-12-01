# Играње

Omarchy није само за _пРоДУкТиВнОсТ_, већ је и за забаву, а шта је забавније од играња? Omarchy долази са читавим пакетом опција за играње — Steam и RetroArch за нативно и ретро играње, Epic Games Launcher, Battle.net, Lutris и Heroic за продавнице које нису Steam, Moonlight за стримовање са PC-ја, Xbox Cloud Gaming + NVIDIA GeForce NOW за облак, плус вечити Minecraft.

Захваљујући невероватном раду компаније Valve на [слоју компатибилности Proton](https://en.wikipedia.org/wiki/Proton_(software)), сада постоје десетине хиљада модерних игара које се могу играти на Linux-у. Ох, и да ли сте знали да [Steam Deck](https://store.steampowered.com/steamdeck/) заправо покреће Arch!

Сви инсталери за играње налазе се под _Install > Gaming_ у Omarchy менију (`Super + Space`). Ако икада пожелите да поништите неки од њих, користите _Remove > Gaming_. Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris и Heroic нуде се само на x86 машинама.

## Steam

Инсталирајте [Steam](https://store.steampowered.com/) тако што ћете изабрати _Install > Gaming > Steam_ из Omarchy менија (`Super + Space`).

Након што га инсталирате, моћи ћете да покренете Steam помоћу `Super + Space`.

Имајте на уму да Steam-у може бити потребно 10-20 секунди да се покрене и да неће пружити никакав визуелни знак да се учитава.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Инсталирајте [Epic Games Launcher](https://launcher.epicgames.com/) тако што ћете изабрати _Install > Gaming > Epic Games Launcher_ из Omarchy менија (`Super + Space`). Ово је Epic-ов сопствени нативни Linux покретач, још увек у прегледу, и сам подешава Proton први пут када некој Windows игри затреба. Игре које се ослањају на anti-cheat, као што је Fortnite, још увек не раде на Linux-у.

## RetroArch

Инсталирајте [RetroArch](https://www.retroarch.com/) тако што ћете изабрати _Install > Gaming > RetroArch_ из Omarchy менија (`Super + Space`). Долази са комплетним скупом libretro језгара, тако да су сви класични системи покривени.

RetroArch је у потпуности унапред конфигурисан прелепим CRT Royale шејдером за тај савршени ретро изглед.

Да бисте почели:

1. Убаците своје BIOS датотеке у `~/Games/bios`, а своје ROM-ове у `~/Games/roms`.
2. Покрените RetroArch помоћу `Super + Space` и укуцајте `retro`.
3. Скенирајте директоријум `~/Games/roms` и спремни сте за игру.

Такође можете омиљеној игри дати сопствени унос у покретачу апликација помоћу _Install > Gaming > RetroArch Game Launcher_, што вам омогућава да изаберете језгро и ROM и да скочите право у игру из `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Инсталирајте веб апликацију Xbox Cloud Gaming тако што ћете изабрати _Install > Gaming > Xbox Cloud Gaming_ из Omarchy менија (`Super + Space`). То је „само“ веб апликација за услугу, али се брзо покреће и одлично ради у 1080p.

Ако већ имате Xbox Game Pass, ово је солидан начин да играте Fortnite и друге наслове које не можете нативно да покренете на Linux-у.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Инсталирајте услугу играња у облаку [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) тако што ћете изабрати _Install > Gaming > NVIDIA GeForce NOW_ из Omarchy менија (`Super + Space`). Још један одличан начин да играте наслове који нису доступни нативно на Linux-у.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Инсталирајте Minecraft тако што ћете изабрати _Install > Gaming > Minecraft_ из Omarchy менија (`Super + Space`).

Као и код Steam-а, имајте на уму да може потрајати након пријављивања или покретања док се не појави следећи екран и да нећете добити никакав знак док чекате.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox контролери

Инсталирајте подршку за Bluetooth Xbox контролере тако што ћете изабрати _Install > Gaming > Xbox Controllers_ из Omarchy менија (`Super + Space`). Упарите контролере преко Bluetooth-а (`Super + Ctrl + B`) и они ће радити у свим вашим играма. Ово вам не треба ако контролер само повезујете жицом помоћу USB-C кабла.

## Moonlight (Стримовање игара са PC-ја)

Инсталирајте [Moonlight клијент](https://github.com/moonlight-stream/moonlight-qt) тако што ћете изабрати _Install > Gaming > Moonlight_ из Omarchy менија (`Super + Space`) и можете да стримујете игре са Windows PC-ја који покреће [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ако су и ваша Omarchy машина и удаљени гејминг PC повезани жицом, искуство се не разликује од локалног играња. Повећајте резолуцију на нативну, подесите освежавање на 120Hz и максимално повећајте проток — ово је најбољи начин да играте такмичарске пуцачине као што је Fortnite на Linux-у.

Такође можете да претворите Omarchy машину у домаћина покретањем `omarchy install service sunshine`, што инсталира Sunshine и отвара Moonlight портове за стримовање за ваш LAN и Tailscale.

## Battle.net

Инсталирајте [Battle.net](https://eu.shop.battle.net/en-us) тако што ћете изабрати _Install > Gaming > Battle.net_ из Omarchy менија (`Super + Space`). Ово вам даје наслове као што су Diablo, Starcraft и World of Warcraft као самосталну инсталацију која ради под GE-Proton — није потребан Steam, Lutris или Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows игре)

Инсталирајте [Lutris](https://lutris.net/) тако што ћете изабрати _Install > Gaming > Lutris_ из Omarchy менија (`Super + Space`). Lutris је начин да играте Windows игре из продавница као што су EA и Ubisoft Connect које изнад немају сопствени инсталер.

Инсталација је мало незграпна и понекад изгледа као да се ништа не дешава — само будите стрпљиви, ради у позадини.

## Heroic Launcher

Инсталирајте [Heroic Launcher](https://heroicgameslauncher.com/) тако што ћете изабрати _Install > Gaming > Heroic Launcher_ из Omarchy менија (`Super + Space`). Heroic је покретач отвореног кода за игре из GOG и Amazon Prime Gaming, а може да покрене и вашу Epic Games библиотеку.

Као и Lutris, може деловати споро и незграпно док инсталира игре. Дајте му времена.
