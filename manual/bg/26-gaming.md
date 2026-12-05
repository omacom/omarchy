# Игри

Omarchy не е само за _пРоДуКтИвНоСт_, а и за забавление, а кое е по-забавно от игрите? Omarchy идва с цяла колекция от опции за игри — Steam и RetroArch за нативна и ретро игра, Epic Games Launcher, Battle.net, Lutris и Heroic за магазини извън Steam, Moonlight за PC стрийминг, Xbox Cloud Gaming + NVIDIA GeForce NOW за облачни игри, плюс вечнозелената Minecraft.

Благодарение на невероятната работа на Valve по [слоя за съвместимост proton](https://en.wikipedia.org/wiki/Proton_(software)), сега има десетки хиляди модерни игри, които могат да се играят под Linux. О, и знаехте ли, че [Steam Deck](https://store.steampowered.com/steamdeck/) всъщност работи с Arch!

Всички инсталатори за игри се намират под _Install > Gaming_ в менюто на Omarchy (`Super + Space`). Ако някога искате да отмените някой от тях, използвайте _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris и Heroic се предлагат само на x86 машини.

Докато дадена игра е на фокус, курсорът на мишката се скрива от пътя: крие се след няколко секунди без движение и се връща, когато местите мишката. Удобно, когато играете с контролер.

## Steam

Инсталирайте [Steam](https://store.steampowered.com/), като изберете _Install > Gaming > Steam_ от менюто на Omarchy (`Super + Space`).

След като го инсталирате, ще можете да стартирате Steam с `Super + Space`.

Имайте предвид, че стартирането на Steam може да отнеме 10-20 секунди и няма да получавате никаква визуална обратна връзка, че се зарежда.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Инсталирайте [Epic Games Launcher](https://launcher.epicgames.com/), като изберете _Install > Gaming > Epic Games_ от менюто на Omarchy (`Super + Space`).

### Fortnite

Fortnite работи на Omarchy в Linux бета версията на Epic, на Intel и AMD PC с настроен Secure Boot:

1. Настройте [Secure Boot](48-security.md#secure-boot).
2. Инсталирайте Epic Games Launcher, влезте и инсталирайте Fortnite.
3. Стартирайте Fortnite и следвайте указанията на Easy Anti-Cheat.

Турнирите все още не са налични в Linux бета версията. Вижте [често задаваните въпроси за Linux бета версията на Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Инсталирайте [RetroArch](https://www.retroarch.com/), като изберете _Install > Gaming > RetroArch_ от менюто на Omarchy (`Super + Space`). Идва с пълния набор ядра libretro, така че всички класически системи са покрити.

RetroArch е напълно предварително конфигуриран с красивия шейдър CRT Royale за онзи перфектен ретро вид. Менюто му представлява залез в пиксел арт върху неонова мрежа, нарисуван в цветовете на текущата ви тема, с обложки до всяка игра, след като сканирате ROM файловете си. Сменете темите и менюто ще се адаптира следващия път, когато стартирате RetroArch.

За да започнете:

1. Пуснете BIOS файловете си в `~/Games/bios`, а ROM файловете си в `~/Games/roms`.
2. Стартирайте RetroArch с `Super + Space` и въведете `retro`.
3. Сканирайте директорията `~/Games/roms` и сте готови да играете.

Можете също да дадете на любима игра отделен запис в стартера за приложения чрез _Install > Gaming > RetroArch Game Launcher_, което ви позволява да изберете ядро и ROM и да влезете директно в играта от `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Инсталирайте уеб приложението Xbox Cloud Gaming, като изберете _Install > Gaming > Xbox Cloud Gaming_ от менюто на Omarchy (`Super + Space`). То е „просто“ уеб приложение за услугата, но стартира бързо и работи чудесно при 1080p.

Там, където услугата е налична, Fortnite се стриймва безплатно с акаунт в Microsoft, а плановете Game Pass с облачна игра отключват останалата част от каталога.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Инсталирайте услугата за облачни игри [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), като изберете _Install > Gaming > NVIDIA GeForce NOW_ от менюто на Omarchy (`Super + Space`). Още един чудесен начин да играете заглавия, които не са налични нативно под Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Инсталирайте Minecraft, като изберете _Install > Gaming > Minecraft_ от менюто на Omarchy (`Super + Space`).

Както при Steam, имайте предвид, че след влизане или стартиране може да мине известно време, докато се появи следващият екран, и няма да получавате обратна връзка, докато чакате.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Контролерите за Xbox просто работят. Включете такъв с USB кабел или го сдвоете чрез Bluetooth (`Super + Ctrl + B`).

Ако безжичен контролер продължава да мига след сдвояване, изпълнете _Install > Gaming > Xbox Controllers_ от менюто на Omarchy (`Super + Space`), ако го има там, след което забравете контролера и го сдвоете отново. Може да се наложи отново да сдвоите и други Bluetooth устройства.

Ако сте инсталирали друго ядро или сте задържали ядрото на Omarchy от актуализации, _Install > Gaming > Xbox Controllers_ добавя поддръжка на Bluetooth за използване при изключен Secure Boot. За да преминете към подписания драйвер, върнете се само към ядрото на Omarchy, оставете го да се актуализира, след което изпълнете `omarchy install gaming xbox-controllers`.

## Gaming Tools

Инсталирайте MangoHud, Gamescope и GameMode наведнъж, като изберете _Install > Gaming > Gaming Tools_ от менюто на Omarchy (`Super + Space`). Използвайте ги от опциите за стартиране на дадена игра в Steam или друг стартер: `MANGOHUD=1 %command%` показва овърлей с FPS и времена между кадрите, `gamemoderun %command%` дава приоритет на играта върху процесора, а `gamescope -f -- %command%` я стартира в собствен микро-композитор. Излезте и влезте отново след инсталирането, за да може GameMode да приложи повишаването на приоритета си.

## Moonlight (Стрийминг на игри от PC)

Инсталирайте [клиента Moonlight](https://github.com/moonlight-stream/moonlight-qt), като изберете _Install > Gaming > Moonlight_ от менюто на Omarchy (`Super + Space`), и можете да стриймвате игри от Windows PC, на което работи [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ако и двете машини са свързани с кабел, стриймът се усеща като локална игра. Задайте нативна разделителна способност, 120Hz и максимален битрейт и можете да играете игри само за Windows, като Valorant или Call of Duty, от работния плот на Omarchy.

Можете също да превърнете машина с Omarchy в хост, като изпълните `omarchy install service sunshine`, което инсталира Sunshine и отваря портовете за стрийминг на Moonlight за вашата LAN и Tailscale.

## Battle.net

Инсталирайте [Battle.net](https://eu.shop.battle.net/en-us), като изберете _Install > Gaming > Battle.net_ от менюто на Omarchy (`Super + Space`). Това ви дава заглавия като Diablo, Starcraft и World of Warcraft като самостоятелна инсталация, която работи под GE-Proton — не е необходим Steam, Lutris или Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows игри)

Инсталирайте [Lutris](https://lutris.net/), като изберете _Install > Gaming > Lutris_ от менюто на Omarchy (`Super + Space`). Lutris е начинът за игра на Windows игри от магазини като EA и Ubisoft Connect, които нямат собствен инсталатор по-горе.

Инсталацията е малко тромава и понякога изглежда, сякаш нищо не се случва — просто бъдете търпеливи, работи във фонов режим.

## Heroic Launcher

Инсталирайте [Heroic Launcher](https://heroicgameslauncher.com/), като изберете _Install > Gaming > Heroic Launcher_ от менюто на Omarchy (`Super + Space`). Heroic е стартер с отворен код за игри от GOG и Amazon Prime Gaming, а освен това може да работи и с библиотеката ви от Epic Games.

Както при Lutris, може да се усеща бавен и тромав при инсталиране на игри. Дайте му време.
