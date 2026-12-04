# Играње

Omarchy није само за _pRoDUcTiVItY_, већ и за забаву, а шта је забавније од играња? Omarchy долази са читавим пакетом опција за играње — Steam и RetroArch за изворно и ретро играње, Epic Games Launcher, Battle.net, Lutris и Heroic за продавнице које нису Steam, Moonlight за стримовање са PC-ја, Xbox Cloud Gaming + NVIDIA GeForce NOW за играње у облаку, плус вечити Minecraft.

Захваљујући невероватном раду компаније Valve на [Proton слоју за компатибилност](https://en.wikipedia.org/wiki/Proton_(software)), сада на Linux-у постоје десетине хиљада модерних игара које се могу играти. Ох, и да ли сте знали да [Steam Deck](https://store.steampowered.com/steamdeck/) заправо покреће Arch!

Сви инсталатери за играње налазе се под _Инсталирај > Играње_ у Omarchy менију (`Super + Space`). Ако икада пожелите да поништите неки од њих, користите _Уклони > Играње_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris и Heroic нуде се само на x86 машинама.

Док је игра у фокусу, показивач миша се склања с пута: сакрива се након пар секунди мировања и враћа се када померите миша. Згодно када играте контролером.

## Steam

Инсталирајте [Steam](https://store.steampowered.com/) избором _Инсталирај > Играње > Steam_ из Omarchy менија (`Super + Space`).

Након што га инсталирате, моћи ћете да покренете Steam помоћу `Super + Space`.

Имајте на уму да Steam-у може бити потребно 10-20 секунди да се покрене и да неће дати никакав визуелни знак да се учитава.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Инсталирајте [Epic Games Launcher](https://launcher.epicgames.com/) избором _Инсталирај > Играње > Epic Games_ из Omarchy менија (`Super + Space`). Ово је Epic-ов сопствени изворни Linux лансер, још увек у прегледу, и сам подешава Proton први пут када некој Windows игри затреба. Игре које се ослањају на anti-cheat, као што је Fortnite, још увек не раде на Linux-у.

## RetroArch

Инсталирајте [RetroArch](https://www.retroarch.com/) избором _Инсталирај > Играње > RetroArch_ из Omarchy менија (`Super + Space`). Долази са пуним скупом libretro језгара, тако да су сви класични системи покривени.

RetroArch је у потпуности унапред подешен са прелепим CRT Royale шејдером за тај савршен ретро изглед.

Да бисте почели:

1. Убаците своје BIOS датотеке у `~/Games/bios`, а своје ROM-ове у `~/Games/roms`.
2. Покрените RetroArch помоћу `Super + Space` и укуцајте `retro`.
3. Скенирајте директоријум `~/Games/roms` и спремни сте за игру.

Можете и омиљеној игри дати сопствени унос у покретачу апликација помоћу _Инсталирај > Играње > RetroArch Game Launcher_, што вам омогућава да изаберете језгро и ROM и да скочите право у игру из `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Инсталирајте веб-апликацију Xbox Cloud Gaming избором _Инсталирај > Играње > Xbox Cloud Gaming_ из Omarchy менија (`Super + Space`). То је „само“ веб-апликација за тај сервис, али се брзо покреће и одлично ради у 1080p.

Ако већ имате Xbox Game Pass, ово је солидан начин да играте Fortnite и друге наслове које не можете изворно да покренете на Linux-у.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Инсталирајте сервис за играње у облаку [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) избором _Инсталирај > Играње > NVIDIA GeForce NOW_ из Omarchy менија (`Super + Space`). Још један одличан начин да играте наслове који нису доступни изворно на Linux-у.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Инсталирајте Minecraft избором _Инсталирај > Играње > Minecraft_ из Omarchy менија (`Super + Space`).

Као и код Steam-а, имајте на уму да може потрајати док се након пријављивања или покретања не појави следећи екран и да током чекања нећете добити никакву повратну информацију.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox контролери

Инсталирајте подршку за Bluetooth Xbox контролере избором _Инсталирај > Играње > Xbox Controllers_ из Omarchy менија (`Super + Space`). Упарите контролере преко Bluetooth-а (`Super + Ctrl + B`) и радиће у свим вашим играма. Ово вам није потребно ако контролер само повезујете каблом помоћу USB-C кабла.

## Moonlight (стримовање игара са PC-ја)

Инсталирајте [Moonlight клијент](https://github.com/moonlight-stream/moonlight-qt) избором _Инсталирај > Играње > Moonlight_ из Omarchy менија (`Super + Space`) и моћи ћете да стримујете игре са Windows PC-ја на коме ради [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ако су и ваша Omarchy машина и удаљени гејминг PC повезани каблом, искуство се не разликује од локалног играња. Подигните резолуцију на изворну, подесите освежавање на 120Hz и максимално повећајте битрејт — ово је најбољи начин да на Linux-у играте такмичарске пуцачине као што је Fortnite.

Можете и Omarchy машину претворити у хост покретањем `omarchy install service sunshine`, што инсталира Sunshine и отвара Moonlight портове за стримовање за ваш LAN и Tailscale.

## Battle.net

Инсталирајте [Battle.net](https://eu.shop.battle.net/en-us) избором _Инсталирај > Играње > Battle.net_ из Omarchy менија (`Super + Space`). Ово вам даје наслове као што су Diablo, Starcraft и World of Warcraft као самосталну инсталацију која ради под GE-Proton-ом — без потребе за Steam-ом, Lutris-ом или Heroic-ом.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows игре)

Инсталирајте [Lutris](https://lutris.net/) избором _Инсталирај > Играње > Lutris_ из Omarchy менија (`Super + Space`). Lutris је начин да играте Windows игре из продавница као што су EA и Ubisoft Connect које изнад немају сопствени инсталатер.

Инсталација је мало незграпна и понекад изгледа као да се ништа не дешава — само будите стрпљиви, ради у позадини.

## Heroic Launcher

Инсталирајте [Heroic Launcher](https://heroicgameslauncher.com/) избором _Инсталирај > Играње > Heroic Launcher_ из Omarchy менија (`Super + Space`). Heroic је лансер отвореног кода за игре са GOG-а и Amazon Prime Gaming-а, а може да покреће и вашу Epic Games библиотеку.

Као и Lutris, може деловати споро и незграпно док инсталира игре. Дајте му времена.
