# Игре

Omarchy није само за _pRoDUcTiVItY_, већ је и за забаву, а шта је забавније од играња? Omarchy долази са читавим пакетом опција за играње — Steam и RetroArch за изворно и ретро играње, Epic Games Launcher, Battle.net, Lutris и Heroic за продавнице изван Steam-а, Moonlight за стримовање са PC-ја, Xbox Cloud Gaming + NVIDIA GeForce NOW за играње у облаку, плус увек популарни Minecraft.

Захваљујући невероватном раду компаније Valve на [слоју за компатибилност Proton](https://en.wikipedia.org/wiki/Proton_(software)), сада постоје десетине хиљада модерних игара које се могу играти на Linux-у. Ох, и да ли сте знали да [Steam Deck](https://store.steampowered.com/steamdeck/) заправо покреће Arch!

Сви инсталатери за игре налазе се под _Install > Gaming_ у менију Omarchy (`Super + Space`). Ако икада пожелите да поништите неки од њих, користите _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris и Heroic нуде се само на x86 машинама.

Док је игра у фокусу, показивач миша се склања с пута: сакрива се после пар секунди мировања и враћа се када померите миша. Згодно када играте контролером.

## Steam

Инсталирајте [Steam](https://store.steampowered.com/) избором _Install > Gaming > Steam_ из менија Omarchy (`Super + Space`).

Након што га инсталирате, моћи ћете да покренете Steam са `Super + Space`.

Имајте на уму да Steam-у може бити потребно 10-20 секунди да се покрене и да неће пружити никакву визуелну повратну информацију да се учитава.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Инсталирајте [Epic Games Launcher](https://launcher.epicgames.com/) избором _Install > Gaming > Epic Games_ из менија Omarchy (`Super + Space`).

### Fortnite

Fortnite ради на Omarchy-ју у Epic-овој Linux бета верзији, на Intel и AMD PC рачунарима са подешеним Secure Boot-ом:

1. Подесите [Secure Boot](48-security.md#secure-boot).
2. Инсталирајте Epic Games Launcher, пријавите се и инсталирајте Fortnite.
3. Покрените Fortnite и пратите све упите за Easy Anti-Cheat.

Турнири још нису доступни у Linux бета верзији. Погледајте [честа питања о Linux бета верзији компаније Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Инсталирајте [RetroArch](https://www.retroarch.com/) избором _Install > Gaming > RetroArch_ из менија Omarchy (`Super + Space`). Долази са пуним скупом libretro језгара, тако да су сви класични системи покривени.

RetroArch је потпуно унапред подешен са прелепим CRT Royale шејдером за тај савршени ретро изглед. Његов мени је пиксел-арт залазак сунца изнад неонске мреже, нацртан у бојама ваше тренутне теме, са омотом поред сваке игре након што скенирате своје ROM-ове. Промените тему и мени ће то испратити следећи пут када покренете RetroArch.

Да кренете:

1. Убаците своје BIOS датотеке у `~/Games/bios`, а своје ROM-ове у `~/Games/roms`.
2. Покрените RetroArch са `Super + Space` и уносом `retro`.
3. Скенирајте директоријум `~/Games/roms` и спремни сте за играње.

Такође можете омиљеној игри дати сопствену ставку у покретачу апликација помоћу _Install > Gaming > RetroArch Game Launcher_, што вам омогућава да изаберете језгро и ROM и ускочите право у игру из `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Инсталирајте веб апликацију Xbox Cloud Gaming избором _Install > Gaming > Xbox Cloud Gaming_ из менија Omarchy (`Super + Space`). То је „само“ веб апликација за услугу, али се брзо покреће и одлично ради у 1080p.

Где је услуга доступна, Fortnite се бесплатно стримује са Microsoft налогом, а Game Pass планови са играњем у облаку отварају остатак каталога.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Инсталирајте услугу за играње у облаку [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) избором _Install > Gaming > NVIDIA GeForce NOW_ из менија Omarchy (`Super + Space`). Још један одличан начин да играте наслове који нису изворно доступни на Linux-у.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Инсталирајте Minecraft избором _Install > Gaming > Minecraft_ из менија Omarchy (`Super + Space`).

Као и код Steam-а, имајте на уму да након пријављивања или покретања може проћи неко време пре него што се појави следећи екран и да нећете добити никакву повратну информацију док чекате.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox контролери

Xbox контролери једноставно раде. Укључите један USB каблом или га упарите преко Bluetooth-а (`Super + Ctrl + B`).

Ако бежични контролер настави да трепери након упаривања, покрените _Install > Gaming > Xbox Controllers_ из менија Omarchy (`Super + Space`) ако се тамо налази, затим заборавите контролер и поново га упарите. И друге Bluetooth уређаје можда ћете морати поново да упарите.

Ако сте инсталирали друго језгро или сте задржали језгро Omarchy-ја од ажурирања, _Install > Gaming > Xbox Controllers_ додаје Bluetooth подршку за употребу са искљученим Secure Boot-ом. Да бисте прешли на потписани управљачки програм, вратите се само на језгро Omarchy-ја, дозволите му да се ажурира, затим покрените `omarchy install gaming xbox-controllers`.

## Алати за играње

Инсталирајте MangoHud, Gamescope и GameMode одједном избором _Install > Gaming > Gaming Tools_ из менија Omarchy (`Super + Space`). Користите их из опција покретања игре у Steam-у или другом покретачу: `MANGOHUD=1 %command%` приказује преклоп са FPS-ом и временима кадрова, `gamemoderun %command%` даје игри приоритет CPU-а, а `gamescope -f -- %command%` је покреће у сопственом микро-композитору. Одјавите се и поново пријавите након инсталирања како би GameMode могао да примени своја повећања приоритета.

## Moonlight (стримовање игара са PC-ја)

Инсталирајте [Moonlight клијент](https://github.com/moonlight-stream/moonlight-qt) избором _Install > Gaming > Moonlight_ из менија Omarchy (`Super + Space`) и можете да стримујете игре са Windows PC-ја који покреће [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ако су обе машине жично повезане, стрим делује као локални. Подесите изворну резолуцију, 120Hz и максималну брзину преноса и можете да играте игре само за Windows попут Valorant или Call of Duty са своје Omarchy радне површине.

Можете и да претворите Omarchy машину у домаћина покретањем `omarchy install service sunshine`, што инсталира Sunshine и отвара портове за Moonlight стримовање за вашу LAN и Tailscale.

## Battle.net

Инсталирајте [Battle.net](https://eu.shop.battle.net/en-us) избором _Install > Gaming > Battle.net_ из менија Omarchy (`Super + Space`). Ово вам пружа наслове попут Diablo, Starcraft и World of Warcraft као самосталну инсталацију која ради под GE-Proton — нису потребни Steam, Lutris ни Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows игре)

Инсталирајте [Lutris](https://lutris.net/) избором _Install > Gaming > Lutris_ из менија Omarchy (`Super + Space`). Lutris је начин да играте Windows игре из продавница попут EA и Ubisoft Connect које изнад немају сопствени инсталатер.

Инсталација је мало незграпна и понекад изгледа као да се ништа не дешава — само будите стрпљиви, ради у позадини.

## Heroic Launcher

Инсталирајте [Heroic Launcher](https://heroicgameslauncher.com/) избором _Install > Gaming > Heroic Launcher_ из менија Omarchy (`Super + Space`). Heroic је покретач отвореног кода за игре са GOG и Amazon Prime Gaming, а може да покреће и вашу библиотеку Epic Games.

Као и Lutris, може деловати споро и незграпно док инсталира игре. Дајте му времена.
