# Игри

Omarchy не е само за _пРоДуКтИвНоСт_, а и за забавление, а какво е по-забавно от игрите? Omarchy се доставя с цял набор от възможности за игри — Steam и RetroArch за нативни и ретро игри, Epic Games Launcher, Battle.net, Lutris и Heroic за магазини извън Steam, Moonlight за стрийминг от PC, Xbox Cloud Gaming + NVIDIA GeForce NOW за облачни игри, плюс вечнозеления Minecraft.

Благодарение на невероятната работа на Valve по [слоя за съвместимост Proton](https://en.wikipedia.org/wiki/Proton_(software)) вече има десетки хиляди модерни игри, които могат да се играят на Linux. О, и знаехте ли, че [Steam Deck](https://store.steampowered.com/steamdeck/) всъщност работи с Arch!

Всички инсталатори за игри се намират под _Инсталиране > Игри_ в менюто на Omarchy (`Super + Space`). Ако някога искате да отмените някой от тях, използвайте _Премахване > Игри_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris и Heroic се предлагат само на x86 машини.

Докато дадена игра е на фокус, курсорът на мишката не пречи: скрива се след няколко секунди неподвижност и се появява отново, когато раздвижите мишката. Удобно, когато играете с контролер.

## Steam

Инсталирайте [Steam](https://store.steampowered.com/), като изберете _Инсталиране > Игри > Steam_ от менюто на Omarchy (`Super + Space`).

След като го инсталирате, ще можете да стартирате Steam със `Super + Space`.

Имайте предвид, че стартирането на Steam може да отнеме 10-20 секунди и той няма да ви даде никаква визуална обратна връзка, че се зарежда.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Инсталирайте [Epic Games Launcher](https://launcher.epicgames.com/), като изберете _Инсталиране > Игри > Epic Games_ от менюто на Omarchy (`Super + Space`).

### Fortnite

Fortnite работи на Omarchy в Linux бета версията на Epic, на PC с Intel и AMD с настроен Secure Boot:

1. Настройте [Secure Boot](48-security.md#secure-boot).
2. Инсталирайте Epic Games Launcher, влезте в акаунта си и инсталирайте Fortnite.
3. Стартирайте Fortnite и следвайте всички указания на Easy Anti-Cheat.

Турнирите все още не са налични в Linux бета версията. Вижте [често задаваните въпроси за Linux бета версията на Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Инсталирайте [RetroArch](https://www.retroarch.com/), като изберете _Инсталиране > Игри > RetroArch_ от менюто на Omarchy (`Super + Space`). Доставя се с пълния набор от libretro ядра, така че всички класически системи са покрити.

RetroArch е изцяло предварително конфигуриран с красивия CRT Royale шейдър за онзи перфектен ретро вид. Менюто му е пиксел-арт залез над неонова решетка, нарисуван в цветовете на текущата ви тема, с обложки до всяка игра, след като сканирате ROM-овете си. Сменете темите и менюто ще ги последва при следващото стартиране на RetroArch.

За да започнете:

1. Пуснете BIOS файловете си в `~/Games/bios`, а ROM-овете си в `~/Games/roms`.
2. Стартирайте RetroArch със `Super + Space` и напишете `retro`.
3. Сканирайте директорията `~/Games/roms` и сте готови за игра.

Можете също така да дадете на любима игра отделен запис в програмата за стартиране на приложения с _Инсталиране > Игри > RetroArch Game Launcher_, което ви позволява да изберете ядро и ROM и да влезете направо в играта от `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Инсталирайте уеб приложението Xbox Cloud Gaming, като изберете _Инсталиране > Игри > Xbox Cloud Gaming_ от менюто на Omarchy (`Super + Space`). То е „просто“ уеб приложение за услугата, но стартира бързо и работи чудесно на 1080p.

Където услугата е налична, Fortnite се стриймва безплатно с акаунт в Microsoft, а плановете Game Pass с облачна игра отварят останалата част от каталога.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Инсталирайте услугата за облачни игри [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), като изберете _Инсталиране > Игри > NVIDIA GeForce NOW_ от менюто на Omarchy (`Super + Space`). Още един чудесен начин да играете заглавия, които не са налични нативно на Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Инсталирайте Minecraft, като изберете _Инсталиране > Игри > Minecraft_ от менюто на Omarchy (`Super + Space`).

Подобно на Steam, имайте предвид, че може да отнеме известно време след влизане или стартиране, преди да се появи следващият екран, и няма да получите никаква обратна връзка, докато чакате.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox контролери

Xbox контролерите просто работят. Включете един с USB кабел или го сдвоете през Bluetooth (`Super + Ctrl + B`).

Ако безжичен контролер продължава да мига след сдвояване, стартирайте _Инсталиране > Игри > Xbox Controllers_ от менюто на Omarchy (`Super + Space`), ако го има там, след което забравете контролера и го сдвоете отново. Други Bluetooth устройства също може да се наложи да бъдат сдвоени отново.

Ако сте инсталирали друго ядро или сте задържали ядрото на Omarchy от актуализации, _Инсталиране > Игри > Xbox Controllers_ добавя поддръжка на Bluetooth за използване с изключен Secure Boot. За да преминете към подписания драйвер, върнете се само към ядрото на Omarchy, оставете го да се актуализира, след което изпълнете `omarchy install gaming xbox-controllers`.

## Moonlight (Стрийминг на игри от PC)

Инсталирайте [клиента Moonlight](https://github.com/moonlight-stream/moonlight-qt), като изберете _Инсталиране > Игри > Moonlight_ от менюто на Omarchy (`Super + Space`), и можете да стриймвате игри от Windows PC, на което работи [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ако и двете машини са свързани с кабел, стриймът се усеща като локален. Задайте нативна резолюция, 120Hz и максимален битрейт и можете да играете игри само за Windows като Valorant или Call of Duty от работния плот на Omarchy.

Можете също така да превърнете машина с Omarchy в хост, като изпълните `omarchy install service sunshine`, което инсталира Sunshine и отваря портовете за стрийминг на Moonlight за вашата LAN и Tailscale.

## Battle.net

Инсталирайте [Battle.net](https://eu.shop.battle.net/en-us), като изберете _Инсталиране > Игри > Battle.net_ от менюто на Omarchy (`Super + Space`). Това ви дава заглавия като Diablo, Starcraft и World of Warcraft като самостоятелна инсталация, работеща под GE-Proton — без нужда от Steam, Lutris или Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows игри)

Инсталирайте [Lutris](https://lutris.net/), като изберете _Инсталиране > Игри > Lutris_ от менюто на Omarchy (`Super + Space`). Lutris е начинът да играете Windows игри от магазини като EA и Ubisoft Connect, които нямат собствен инсталатор по-горе.

Инсталацията е малко тромава и на моменти изглежда, че нищо не се случва — просто бъдете търпеливи, работи във фонов режим.

## Heroic Launcher

Инсталирайте [Heroic Launcher](https://heroicgameslauncher.com/), като изберете _Инсталиране > Игри > Heroic Launcher_ от менюто на Omarchy (`Super + Space`). Heroic е програма за стартиране с отворен код за игри от GOG и Amazon Prime Gaming и може да работи и с вашата библиотека от Epic Games.

Подобно на Lutris, може да се усеща бавен и тромав при инсталиране на игри. Дайте му време.
