# Гејминг

Omarchy није само за _pRoDUcTiVItY_, већ и за забаву, а шта је забавније од гејминга? Omarchy долази са читавим пакетом опција за гејминг — Steam и RetroArch за изворно и ретро играње, Epic Games Launcher, Battle.net, Lutris и Heroic за продавнице које нису Steam, Moonlight за стриминг са PC-ја, Xbox Cloud Gaming + NVIDIA GeForce NOW за клауд, плус вечити Minecraft.

Захваљујући невероватном раду компаније Valve на [слоју за компатибилност Proton](https://en.wikipedia.org/wiki/Proton_(software)), сада на Linux-у постоје десетине хиљада модерних игара које се могу играти. О, и да ли сте знали да [Steam Deck](https://store.steampowered.com/steamdeck/) заправо покреће Arch!

Сви инсталери за гејминг налазе се под _Инсталација > Гејминг_ у Omarchy менију (`Super + Space`). Ако икада пожелите да поништите неки од њих, користите _Уклањање > Гејминг_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris и Heroic нуде се само на x86 машинама.

Док је игра у фокусу, показивач миша се склања с пута: сакрива се након пар секунди мировања и враћа се када померите миш. Згодно када играте контролером.

## Steam

Инсталирајте [Steam](https://store.steampowered.com/) тако што ћете изабрати _Инсталација > Гејминг > Steam_ из Omarchy менија (`Super + Space`).

Након што га инсталирате, моћи ћете да покренете Steam помоћу `Super + Space`.

Имајте на уму да Steam-у може бити потребно 10-20 секунди да се покрене и да неће пружити никакву визуелну повратну информацију да се учитава.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Инсталирајте [Epic Games Launcher](https://launcher.epicgames.com/) тако што ћете изабрати _Инсталација > Гејминг > Epic Games_ из Omarchy менија (`Super + Space`).

### Fortnite

Fortnite ради на Omarchy-ју у Epic-овој Linux бета верзији, на Intel и AMD PC-јевима са подешеним Secure Boot-ом:

1. Подесите [Secure Boot](48-security.md#secure-boot).
2. Инсталирајте Epic Games Launcher, пријавите се и инсталирајте Fortnite.
3. Покрените Fortnite и пратите све упите за Easy Anti-Cheat.

Турнири још нису доступни у Linux бета верзији. Погледајте [Epic-ова честа питања о Linux бета верзији](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Инсталирајте [RetroArch](https://www.retroarch.com/) тако што ћете изабрати _Инсталација > Гејминг > RetroArch_ из Omarchy менија (`Super + Space`). Долази са комплетним скупом libretro језгара, тако да су сви класични системи покривени.

RetroArch је у потпуности унапред конфигурисан прелепим CRT Royale шејдером за тај савршени ретро изглед. Његов мени је пиксел-арт залазак сунца изнад неонске мреже, нацртан у бојама ваше тренутне теме, са омотом поред сваке игре након што скенирате своје ROM-ове. Промените тему и мени ће је пратити следећи пут када покренете RetroArch.

Како да почнете:

1. Убаците своје BIOS датотеке у `~/Games/bios`, а своје ROM-ове у `~/Games/roms`.
2. Покрените RetroArch помоћу `Super + Space` и укуцајте `retro`.
3. Скенирајте директоријум `~/Games/roms` и спремни сте за играње.

Омиљеној игри такође можете дати сопствену ставку у покретачу апликација помоћу _Инсталација > Гејминг > RetroArch Game Launcher_, што вам омогућава да изаберете језгро и ROM и да ускочите право у игру из `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Инсталирајте веб апликацију Xbox Cloud Gaming тако што ћете изабрати _Инсталација > Гејминг > Xbox Cloud Gaming_ из Omarchy менија (`Super + Space`). То је „само” веб апликација за ову услугу, али се брзо покреће и одлично ради у 1080p.

Тамо где је услуга доступна, Fortnite се стримује бесплатно са Microsoft налогом, а Game Pass планови са играњем у клауду отварају остатак каталога.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Инсталирајте услугу за гејминг у клауду [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) тако што ћете изабрати _Инсталација > Гејминг > NVIDIA GeForce NOW_ из Omarchy менија (`Super + Space`). Још један одличан начин да играте наслове који нису доступни изворно на Linux-у.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Инсталирајте Minecraft тако што ћете изабрати _Инсталација > Гејминг > Minecraft_ из Omarchy менија (`Super + Space`).

Као и код Steam-а, имајте на уму да може потрајати након пријављивања или покретања док се не појави следећи екран и да нећете добити никакву повратну информацију док чекате.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox контролери

Xbox контролери једноставно раде. Укључите један USB каблом или га упарите преко Bluetooth-а (`Super + Ctrl + B`).

Ако бежични контролер настави да трепери након упаривања, покрените _Инсталација > Гејминг > Xbox Controllers_ из Omarchy менија (`Super + Space`) ако се тамо налази, затим заборавите контролер и поново га упарите. Можда ће и друге Bluetooth уређаје требати поново упарити.

Ако сте инсталирали други кернел или сте задржали Omarchy-јев кернел од ажурирања, _Инсталација > Гејминг > Xbox Controllers_ додаје Bluetooth подршку за употребу са искљученим Secure Boot-ом. Да бисте прешли на потписани драјвер, вратите се само на Omarchy-јев кернел, пустите да се ажурира, затим покрените `omarchy install gaming xbox-controllers`.

## Moonlight (стриминг игара са PC-ја)

Инсталирајте [Moonlight клијент](https://github.com/moonlight-stream/moonlight-qt) тако што ћете изабрати _Инсталација > Гејминг > Moonlight_ из Omarchy менија (`Super + Space`), и моћи ћете да стримујете игре са Windows PC-ја на коме ради [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ако су обе машине повезане жицом, стрим делује као локални. Подесите изворну резолуцију, 120Hz и максимални битрејт и моћи ћете да играте игре само за Windows, као што су Valorant или Call of Duty, са своје Omarchy радне површине.

Omarchy машину такође можете претворити у домаћина покретањем `omarchy install service sunshine`, што инсталира Sunshine и отвара портове за Moonlight стриминг за вашу LAN и Tailscale мрежу.

## Battle.net

Инсталирајте [Battle.net](https://eu.shop.battle.net/en-us) тако што ћете изабрати _Инсталација > Гејминг > Battle.net_ из Omarchy менија (`Super + Space`). Ово вам доноси наслове као што су Diablo, Starcraft и World of Warcraft као самосталну инсталацију која ради под GE-Proton-ом — није потребан Steam, Lutris ни Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows игре)

Инсталирајте [Lutris](https://lutris.net/) тако што ћете изабрати _Инсталација > Гејминг > Lutris_ из Omarchy менија (`Super + Space`). Lutris је начин да играте Windows игре из продавница као што су EA и Ubisoft Connect које изнад немају сопствени инсталер.

Инсталација је помало незграпна и понекад изгледа као да се ништа не дешава — само будите стрпљиви, ради у позадини.

## Heroic Launcher

Инсталирајте [Heroic Launcher](https://heroicgameslauncher.com/) тако што ћете изабрати _Инсталација > Гејминг > Heroic Launcher_ из Omarchy менија (`Super + Space`). Heroic је покретач отвореног кода за игре са GOG-а и Amazon Prime Gaming-а, а може да покреће и вашу Epic Games библиотеку.

Као Lutris, може деловати споро и незграпно док инсталира игре. Дајте му времена.
