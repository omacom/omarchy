# Оюндар

Omarchy жөн гана _пРоДуКтИвДүҮлҮк_ үчүн эмес, ал көңүл ачуу үчүн да, ал эми оюндан өткөн кызыктуу эмне бар? Omarchy оюн ойноонун бүтүндөй топтому менен келет — нативдүү жана ретро оюндар үчүн Steam жана RetroArch, Steam'ден тышкаркы дүкөндөр үчүн Epic Games Launcher, Battle.net, Lutris жана Heroic, PC'ден агым үчүн Moonlight, булут үчүн Xbox Cloud Gaming + NVIDIA GeForce NOW, ошондой эле эч качан эскирбеген Minecraft.

Valve'дын [Proton шайкештик катмары](https://en.wikipedia.org/wiki/Proton_(software)) боюнча укмуштуудай эмгегинин аркасында, азыр Linux'та ондогон миңдеген заманбап оюндарды ойносо болот. Баса, [Steam Deck](https://store.steampowered.com/steamdeck/) чындыгында Arch менен иштээрин билчү белеңиз!

Бардык оюн орнотуучулары Omarchy менюсундагы (`Super + Space`) _Орнотуу > Оюндар_ бөлүмүндө жайгашкан. Эгер кайсы бирин артка кайтаргыңыз келсе, _Алып салуу > Оюндар_ колдонуңуз. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris жана Heroic x86 машиналарында гана сунушталат.

Оюн фокуста турганда чычкандын курсору тоскоол болбойт: ал бир-эки секунд кыймылсыз турганда жашырынат, ал эми чычканды жылдырганыңызда кайра чыгат. Контроллер менен ойногондо ыңгайлуу.

## Steam

[Steam](https://store.steampowered.com/) орнотуу үчүн Omarchy менюсунан (`Super + Space`) _Орнотуу > Оюндар > Steam_ тандаңыз.

Орноткондон кийин Steam'ди `Super + Space` менен ишке киргизе аласыз.

Steam ишке кириши үчүн 10-20 секунд кетиши мүмкүн экенин жана анын жүктөлүп жатканын эч кандай көрүнүктүү белги менен билдирбей турганын эске алыңыз.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/) орнотуу үчүн Omarchy менюсунан (`Super + Space`) _Орнотуу > Оюндар > Epic Games_ тандаңыз.

### Fortnite

Fortnite Omarchy'де Epic'тин Linux бета нускасында, Secure Boot жөндөлгөн Intel жана AMD PC'лерде иштейт:

1. [Secure Boot](48-security.md#secure-boot) жөндөңүз.
2. Epic Games Launcher'ди орнотуп, аккаунтка кирип, Fortnite'ты орнотуңуз.
3. Fortnite'ты ишке киргизип, Easy Anti-Cheat'тин сунуштарын аткарыңыз.

Турнирлер Linux бета нускасында азырынча жеткиликсиз. [Epic'тин Linux бета FAQ'сын](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) караңыз.

## RetroArch

[RetroArch](https://www.retroarch.com/) орнотуу үчүн Omarchy менюсунан (`Super + Space`) _Орнотуу > Оюндар > RetroArch_ тандаңыз. Ал libretro ядролорунун толук топтому менен келет, ошондуктан бардык классикалык тутумдар камтылган.

RetroArch ошол кемчиликсиз ретро көрүнүш үчүн кооз CRT Royale шейдери менен толугу менен алдын ала жөндөлгөн. Анын менюсу — учурдагы темаңыздын түстөрүндө тартылган неон тордун үстүндөгү пиксель-арт күн батышы, ал эми ROM'дорду сканерлегенден кийин ар бир оюндун жанында анын мукабасы чыгат. Теманы алмаштырсаңыз, RetroArch'ты кийинки жолу ишке киргизгенде меню да ага ээрчийт.

Баштоо үчүн:

1. BIOS файлдарыңызды `~/Games/bios` ичине, ал эми ROM'дорду `~/Games/roms` ичине салыңыз.
2. `Super + Space` басып, `retro` деп терип, RetroArch'ты ишке киргизиңиз.
3. `~/Games/roms` каталогун сканерлеңиз, анан ойноого даярсыз.

Ошондой эле _Орнотуу > Оюндар > RetroArch оюн иштеткичи_ аркылуу сүйүктүү оюнуңузга тиркемелер иштеткичинде өзүнчө жазуу берсеңиз болот, ал ядро менен ROM тандап, `Super + Space` аркылуу түз эле оюнга кирүүгө мүмкүндүк берет.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Xbox Cloud Gaming веб-тиркемесин орнотуу үчүн Omarchy менюсунан (`Super + Space`) _Орнотуу > Оюндар > Xbox Cloud Gaming_ тандаңыз. Бул кызмат үчүн "жөн эле" веб-тиркеме, бирок ал тез ачылат жана 1080p'де сонун иштейт.

Кызмат жеткиликтүү болгон жерлерде Fortnite Microsoft аккаунту менен акысыз агым аркылуу ойнолот, ал эми булуттан ойноо мүмкүнчүлүгү бар Game Pass пландары каталогдун калганын ачат.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

[NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) булуттагы оюн кызматын орнотуу үчүн Omarchy менюсунан (`Super + Space`) _Орнотуу > Оюндар > NVIDIA GeForce NOW_ тандаңыз. Linux'та нативдүү жеткиликсиз оюндарды ойноонун дагы бир сонун жолу.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Minecraft орнотуу үчүн Omarchy менюсунан (`Super + Space`) _Орнотуу > Оюндар > Minecraft_ тандаңыз.

Steam сыяктуу эле, аккаунтка киргенден же ишке киргизгенден кийин кийинки экран пайда болушу үчүн бир аз убакыт кетиши мүмкүн экенин эске алыңыз, ал эми күтүп жатканда эч кандай белги көрбөйсүз.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox контроллерлери

Xbox контроллерлери жөн эле иштейт. Бирөөнү USB кабели менен сайыңыз же Bluetooth аркылуу (`Super + Ctrl + B`) жупташтырыңыз.

Эгер зымсыз контроллер жупташкандан кийин жымылдай берсе, Omarchy менюсунда (`Super + Space`) _Орнотуу > Оюндар > Xbox контроллерлери_ бар болсо, аны иштетиңиз, анан контроллерди унутуп, кайра жупташтырыңыз. Башка Bluetooth түзмөктөрүн да кайра жупташтыруу керек болушу мүмкүн.

Эгер башка ядро орнотсоңуз же Omarchy'нин ядросун жаңыртуудан кармап турсаңыз, _Орнотуу > Оюндар > Xbox контроллерлери_ Secure Boot өчүк болгондо колдонуу үчүн Bluetooth колдоосун кошот. Кол тамга коюлган драйверге өтүү үчүн кайра Omarchy'нин ядросуна гана кайтып, аны жаңыртыңыз, анан `omarchy install gaming xbox-controllers` иштетиңиз.

## Оюн куралдары

MangoHud, Gamescope жана GameMode'ду бир жолу орнотуу үчүн Omarchy менюсунан (`Super + Space`) _Орнотуу > Оюндар > Оюн куралдары_ тандаңыз. Аларды Steam'деги же башка лаунчердеги оюндун ишке киргизүү параметрлеринен колдонуңуз: `MANGOHUD=1 %command%` FPS жана кадр убактысы менен катмарды көрсөтөт, `gamemoderun %command%` оюнга CPU артыкчылыгын берет, ал эми `gamescope -f -- %command%` аны өзүнүн микро-композиторунда иштетет. GameMode өзүнүн артыкчылык көтөрүүлөрүн колдоно алышы үчүн орноткондон кийин сеанстан чыгып, кайра кириңиз.

## Moonlight (PC'ден оюн агымы)

[Moonlight клиентин](https://github.com/moonlight-stream/moonlight-qt) орнотуу үчүн Omarchy менюсунан (`Super + Space`) _Орнотуу > Оюндар > Moonlight_ тандаңыз, ошондо [Sunshine](https://app.lizardbyte.dev/Sunshine/) иштеп турган Windows PC'ден оюндарды агым аркылуу ойной аласыз.

Эгер эки машина тең зым менен туташкан болсо, агым жергиликтүү ойноодой сезилет. Нативдүү чечилишти, 120Hz жана эң жогорку битрейтти коюңуз, ошондо Valorant же Call of Duty сыяктуу Windows'та гана иштеген оюндарды Omarchy иш тактаңыздан ойной аласыз.

Ошондой эле `omarchy install service sunshine` иштетип, Omarchy машинасын хостко айландырсаңыз болот, ал Sunshine'ды орнотуп, LAN жана Tailscale тармактарыңыз үчүн Moonlight агым портторун ачат.

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us) орнотуу үчүн Omarchy менюсунан (`Super + Space`) _Орнотуу > Оюндар > Battle.net_ тандаңыз. Бул сизге Diablo, Starcraft жана World of Warcraft сыяктуу оюндарды GE-Proton астында иштеген өзүнчө орнотуу катары берет — Steam, Lutris же Heroic керек эмес.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows оюндары)

[Lutris](https://lutris.net/) орнотуу үчүн Omarchy менюсунан (`Super + Space`) _Орнотуу > Оюндар > Lutris_ тандаңыз. Lutris — жогоруда өз орнотуучусу жок EA жана Ubisoft Connect сыяктуу дүкөндөрдүн Windows оюндарын ойноонун жолу.

Орнотуу бир аз ыңгайсыз жана кээде эч нерсе болбой жаткандай көрүнөт — жөн гана сабыр кылыңыз, ал фондо иштеп жатат.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/) орнотуу үчүн Omarchy менюсунан (`Super + Space`) _Орнотуу > Оюндар > Heroic Launcher_ тандаңыз. Heroic — GOG жана Amazon Prime Gaming оюндары үчүн ачык булактуу лаунчер, ал Epic Games китепканаңызды да иштете алат.

Lutris сыяктуу эле, оюндарды орнотуп жатканда ал жай жана ыңгайсыз сезилиши мүмкүн. Ага убакыт бериңиз.
