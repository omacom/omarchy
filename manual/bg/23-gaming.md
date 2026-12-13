# Игри

Omarchy не е само за _pRoDUcTiVItY_, а и за забавление, а какво е по-забавно от игрите? Благодарение на невероятната работа на Valve по [слоя за съвместимост Proton](https://en.wikipedia.org/wiki/Proton_(software)), който позволява Windows игри да работят на Linux, сега тук могат да се играят десетки хиляди модерни игри. А, и знаете ли, че [Steam Deck](https://store.steampowered.com/steamdeck/) всъщност работи с Arch!

Всички инсталатори за игри се намират под _Install > Gaming_ в менюто на Omarchy (`Super + Space`), а _Remove > Gaming_ премахва всеки от тях. След като го инсталирате, стартирате всеки от тях, като въведете името му там, както всяко друго приложение.

| Инсталатор | За какво служи | Машини |
| --- | --- | --- |
| [Steam](#steam) | Вашата библиотека в Steam, с Windows игри, работещи чрез Proton | Всички |
| [Epic Games](#epic-games) | Epic Games Launcher, включително Fortnite | само x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | само x86 |
| [Lutris](#lutris-windows-games) | Windows игри от магазини като EA и Ubisoft Connect | само x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming и вашата библиотека в Epic | само x86 |
| [RetroArch](#retroarch) | Емулация на класическите системи | Всички |
| [Minecraft](#minecraft) | Minecraft | само x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Облачно стриймване от Microsoft | Всички |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Облачно стриймване от NVIDIA | само x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Стриймване от собствения ви компютър за игри | Всички |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope и GameMode | Всички |
| [Xbox Controllers](#xbox-controllers) | Поправка за безжични контролери, които не искат да се сдвоят | Всички |

Докато дадена игра е на фокус, курсорът на мишката не пречи: скрива се след няколко секунди неподвижност и се появява отново, когато преместите мишката. Удобно, когато играете с контролер.

## Steam

Инсталирайте [Steam](https://store.steampowered.com/) с _Install > Gaming > Steam_.

Имайте предвид, че на Steam може да му трябват 10-20 секунди, за да стартира, и няма да ви даде никаква визуална обратна връзка, че се зарежда.

![Магазинът Steam, работещ на Omarchy](images/gaming-steam.webp)

## Epic Games

Инсталирайте [Epic Games Launcher](https://launcher.epicgames.com/) с _Install > Gaming > Epic Games_.

### Fortnite

Fortnite работи на Omarchy в Linux бета версията на Epic, на компютри с Intel и AMD с настроен Secure Boot:

1. Настройте [Secure Boot](49-security.md#secure-boot).
2. Инсталирайте Epic Games Launcher, влезте и инсталирайте Fortnite.
3. Стартирайте Fortnite и следвайте всички подкани на Easy Anti-Cheat.

Турнирите все още не са налични в Linux бета версията. Вижте [често задаваните въпроси за Linux бета версията на Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Инсталирайте [Battle.net](https://eu.shop.battle.net/en-us) с _Install > Gaming > Battle.net_. Това ви дава заглавия като Diablo, Starcraft и World of Warcraft като самостоятелна инсталация, работеща под GE-Proton (общностна компилация на Proton), така че не са нужни Steam, Lutris или Heroic.

![StarCraft, работещ чрез Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows игри)

Инсталирайте [Lutris](https://lutris.net/) с _Install > Gaming > Lutris_. Lutris е начинът да играете Windows игри от магазини като EA и Ubisoft Connect, които нямат собствен инсталатор тук.

Инсталацията е малко тромава и на моменти изглежда, че нищо не се случва. Просто бъдете търпеливи, работи във фонов режим.

## Heroic Launcher

Инсталирайте [Heroic Launcher](https://heroicgameslauncher.com/) с _Install > Gaming > Heroic Launcher_. Heroic е стартер с отворен код за игри от GOG и Amazon Prime Gaming и може да работи и с вашата библиотека в Epic Games.

Подобно на Lutris, може да се усеща бавен и тромав, докато инсталира игри. Дайте му време.

## RetroArch

Инсталирайте [RetroArch](https://www.retroarch.com/) с _Install > Gaming > RetroArch_. Той идва с пълния набор от libretro ядра (самите емулатори), така че всички класически системи са покрити.

RetroArch е напълно предварително конфигуриран с красивия шейдър CRT Royale за този перфектен ретро вид. Менюто му е пикселизиран залез над неонова мрежа, нарисуван в цветовете на текущата ви тема, с обложки до всяка игра, след като сканирате вашите ROMs. Сменете темите и менюто ще ги последва при следващото стартиране на RetroArch.

За да започнете:

1. Поставете вашите BIOS файлове в `~/Games/bios`, а вашите ROMs в `~/Games/roms`.
2. Стартирайте RetroArch, като натиснете `Super + Space` и въведете `retro`.
3. Сканирайте директорията `~/Games/roms` и сте готови да играете.

Можете също така да дадете на любима игра собствен запис в менюто на Omarchy с _Install > Gaming > RetroArch Game Launcher_, което ви позволява да изберете ядро и ROM и да скочите направо в играта от `Super + Space`.

![Аркадна игра, работеща в RetroArch с CRT филтър](images/gaming-retroarch.webp)

## Minecraft

Инсталирайте Minecraft с _Install > Gaming > Minecraft_.

Подобно на Steam, може да отнеме известно време след влизане или стартиране, докато се появи следващият екран, и няма да получите никаква обратна връзка, докато чакате.

![Стартерът на Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Инсталирайте уеб приложението Xbox Cloud Gaming с _Install > Gaming > Xbox Cloud Gaming_. То е „просто“ уеб приложение за услугата, но стартира бързо и работи чудесно при 1080p.

Където услугата е налична, Fortnite се стриймва безплатно с акаунт в Microsoft, а плановете Game Pass с облачна игра отключват останалата част от каталога.

![Библиотеката на Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Инсталирайте услугата за облачни игри [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) с _Install > Gaming > NVIDIA GeForce NOW_. Още един чудесен начин да играете заглавия, които не са налични нативно за Linux.

![Библиотеката с игри на NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Стриймване на игри от компютър)

Инсталирайте [клиента Moonlight](https://github.com/moonlight-stream/moonlight-qt) с _Install > Gaming > Moonlight_ и можете да стриймвате игри от компютър с Windows, на който работи [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ако и двете машини са свързани с кабел, стриймът се усеща като локален. Задайте нативна резолюция, 120Hz и максимален битрейт и можете да играете игри само за Windows като Valorant или Call of Duty от вашия работен плот на Omarchy.

Можете също така да превърнете машина с Omarchy в хост, като изпълните `omarchy install service sunshine`, което инсталира Sunshine и отваря портовете за стриймване на Moonlight за вашата LAN и Tailscale.

## Gaming Tools

Инсталирайте MangoHud, Gamescope и GameMode наведнъж с _Install > Gaming > Gaming Tools_. Използвате ги от опциите за стартиране на дадена игра в Steam или друг стартер:

| Опция за стартиране | Какво прави |
| --- | --- |
| `MANGOHUD=1 %command%` | Показва наслагване с FPS и времена на кадрите |
| `gamemoderun %command%` | Дава на играта приоритет за процесора |
| `gamescope -f -- %command%` | Стартира играта на цял екран в собствен малък композитор, изолиран от работния плот |

Излезте и влезте отново след инсталирането, за да може GameMode да приложи повишаването на приоритета си.

## Лаптопи с два GPU

Някои лаптопи за игри, като ASUS ROG Zephyrus G14, имат както интегриран GPU с ниска консумация, така и специализиран за игри. При тях менюто на Omarchy има превключвател под _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ използва само интегрирания GPU и държи специализирания изключен. Това е вариантът за живот на батерията.
- _Switch to dGPU_ се връща към хибриден режим, при който специализираният GPU е наличен за игри.

Показва се само този, в който не сте в момента. Избирането му иска потвърждение, след което се рестартира, тъй като промяната влиза в сила само при свеж старт. Първия път също така инсталира инструмента `supergfxctl`, който извършва превключването.

От терминал `omarchy device gpu hybrid` прави същото. На машина с един GPU записът изобщо не присъства в менюто.

## Xbox Controllers

Контролерите на Xbox просто работят. Включете един с USB кабел или го сдвоете чрез Bluetooth (`Super + Ctrl + B`).

Ако безжичен контролер продължава да мига след сдвояване, изпълнете _Install > Gaming > Xbox Controllers_, ако го има там, след това забравете контролера и го сдвоете отново. Други Bluetooth устройства също може да се нуждаят от повторно сдвояване.

Ако сте инсталирали друго ядро или сте задържали ядрото на Omarchy от актуализации, _Install > Gaming > Xbox Controllers_ добавя поддръжка за Bluetooth, която работи само при изключен [Secure Boot](49-security.md#secure-boot). За да преминете към подписания драйвер, върнете се само към ядрото на Omarchy, позволете му да се актуализира, след което изпълнете `omarchy install gaming xbox-controllers`.
