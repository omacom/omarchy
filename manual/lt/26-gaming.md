# Žaidimai

Omarchy skirta ne tik _pRoDUcTiVItY_, bet ir pramogoms, o kas gali būti smagiau už žaidimus? Omarchy pateikiama su visu žaidimų parinkčių rinkiniu — Steam ir RetroArch vietiniams ir retro žaidimams, Epic Games Launcher, Battle.net, Lutris ir Heroic parduotuvėms, kurios nėra Steam, Moonlight transliacijai iš PC, Xbox Cloud Gaming + NVIDIA GeForce NOW debesijos žaidimams ir dar nesenstantis Minecraft.

Dėka neįtikėtino Valve darbo kuriant [proton suderinamumo sluoksnį](https://en.wikipedia.org/wiki/Proton_(software)), Linux sistemoje dabar galima žaisti dešimtis tūkstančių šiuolaikinių žaidimų. O, ir ar žinojote, kad [Steam Deck](https://store.steampowered.com/steamdeck/) iš tikrųjų veikia su Arch!

Visi žaidimų diegimo įrankiai yra Omarchy meniu skiltyje _Install > Gaming_ (`Super + Space`). Jei kada nors norėsite kurį nors pašalinti, naudokite _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ir Heroic siūlomi tik x86 kompiuteriuose.

Kai žaidimas yra aktyvus, pelės žymeklis pasitraukia iš kelio: po kelių sekundžių nejudėjimo jis pasislepia ir vėl atsiranda, kai pajudinate pelę. Patogu, kai žaidžiate su valdikliu.

## Steam

Įdiekite [Steam](https://store.steampowered.com/) Omarchy meniu pasirinkę _Install > Gaming > Steam_ (`Super + Space`).

Įdiegę galėsite paleisti Steam paspaudę `Super + Space`.

Atkreipkite dėmesį, kad Steam paleidimas gali užtrukti 10-20 sekundžių ir ji nepateiks jokio vaizdinio signalo, kad kraunasi.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Įdiekite [Epic Games Launcher](https://launcher.epicgames.com/) Omarchy meniu pasirinkę _Install > Gaming > Epic Games_ (`Super + Space`).

### Fortnite

Fortnite veikia Omarchy sistemoje per Epic Linux beta versiją, Intel ir AMD kompiuteriuose, kuriuose nustatyta Secure Boot:

1. Nustatykite [Secure Boot](48-security.md#secure-boot).
2. Įdiekite Epic Games Launcher, prisijunkite ir įdiekite Fortnite.
3. Paleiskite Fortnite ir vykdykite visus Easy Anti-Cheat nurodymus.

Turnyrai Linux beta versijoje dar neprieinami. Žr. [Epic Linux beta versijos DUK](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Įdiekite [RetroArch](https://www.retroarch.com/) Omarchy meniu pasirinkę _Install > Gaming > RetroArch_ (`Super + Space`). Ji pateikiama su visu libretro branduolių rinkiniu, todėl aprėpiamos visos klasikinės sistemos.

RetroArch iš anksto visiškai sukonfigūruota su gražiuoju CRT Royale shader tobulai retro išvaizdai. Jos meniu yra pikselių meno saulėlydis virš neoninio tinklelio, nupieštas jūsų dabartinės temos spalvomis, o nuskenavus ROM failus, šalia kiekvieno žaidimo rodoma dėžutės iliustracija. Pakeiskite temą ir meniu prie jos prisitaikys kitą kartą paleidus RetroArch.

Norėdami pradėti:

1. Įkelkite BIOS failus į `~/Games/bios`, o ROM failus į `~/Games/roms`.
2. Paleiskite RetroArch paspaudę `Super + Space` ir įvedę `retro`.
3. Nuskenuokite katalogą `~/Games/roms` ir galite žaisti.

Taip pat galite mėgstamam žaidimui suteikti atskirą įrašą programų paleidimo priemonėje naudodami _Install > Gaming > RetroArch Game Launcher_, kuris leidžia pasirinkti branduolį ir ROM failą bei pereiti tiesiai į žaidimą iš `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Įdiekite Xbox Cloud Gaming žiniatinklio programą Omarchy meniu pasirinkę _Install > Gaming > Xbox Cloud Gaming_ (`Super + Space`). Tai „tiesiog“ paslaugos žiniatinklio programa, tačiau ji greitai paleidžiama ir puikiai veikia 1080p raiška.

Ten, kur paslauga prieinama, Fortnite su Microsoft paskyra transliuojamas nemokamai, o Game Pass planai su žaidimu debesyje atveria likusį katalogą.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Įdiekite debesijos žaidimų paslaugą [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) Omarchy meniu pasirinkę _Install > Gaming > NVIDIA GeForce NOW_ (`Super + Space`). Dar vienas puikus būdas žaisti žaidimus, kurių nėra vietinių Linux sistemai.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Įdiekite Minecraft Omarchy meniu pasirinkę _Install > Gaming > Minecraft_ (`Super + Space`).

Kaip ir Steam atveju, atkreipkite dėmesį, kad prisijungus ar paleidus, kitas ekranas gali pasirodyti ne iš karto, o laukdami negausite jokio atgalinio ryšio.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox valdikliai

Xbox valdikliai tiesiog veikia. Prijunkite vieną USB kabeliu arba susiekite per Bluetooth (`Super + Ctrl + B`).

Jei belaidis valdiklis po susiejimo vis mirksi, jei yra tokia parinktis, Omarchy meniu paleiskite _Install > Gaming > Xbox Controllers_ (`Super + Space`), tada pamirškite valdiklį ir susiekite jį iš naujo. Kitus Bluetooth įrenginius taip pat gali tekti susieti iš naujo.

Jei įdiegėte kitą branduolį arba neleidote atnaujinti Omarchy branduolio, _Install > Gaming > Xbox Controllers_ prideda Bluetooth palaikymą, kai Secure Boot išjungta. Norėdami pereiti prie pasirašytos tvarkyklės, grįžkite tik prie Omarchy branduolio, leiskite jam atsinaujinti ir paleiskite `omarchy install gaming xbox-controllers`.

## Žaidimų įrankiai

Įdiekite MangoHud, Gamescope ir GameMode vienu metu Omarchy meniu pasirinkę _Install > Gaming > Gaming Tools_ (`Super + Space`). Naudokite juos žaidimo paleidimo parinktyse Steam ar kitoje paleidimo priemonėje: `MANGOHUD=1 %command%` rodo perdangą su FPS ir kadro laikais, `gamemoderun %command%` suteikia žaidimui CPU prioritetą, o `gamescope -f -- %command%` paleidžia jį atskirame mikrokompozitoriuje. Įdiegę atsijunkite ir vėl prisijunkite, kad GameMode galėtų pritaikyti prioriteto padidinimus.

## Moonlight (žaidimų transliavimas iš PC)

Įdiekite [Moonlight klientą](https://github.com/moonlight-stream/moonlight-qt) Omarchy meniu pasirinkę _Install > Gaming > Moonlight_ (`Super + Space`) ir galėsite transliuoti žaidimus iš Windows PC, kuriame veikia [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jei abu kompiuteriai prijungti kabeliu, transliacija atrodo kaip vietinė. Nustatykite vietinę raišką, 120Hz ir maksimalų bitų dažnį ir galėsite žaisti tik Windows skirtus žaidimus, pvz., Valorant ar Call of Duty, iš savo Omarchy darbalaukio.

Omarchy kompiuterį taip pat galite paversti pagrindiniu kompiuteriu paleidę `omarchy install service sunshine`, kuris įdiegs Sunshine ir atvers Moonlight transliacijos prievadus jūsų LAN ir Tailscale.

## Battle.net

Įdiekite [Battle.net](https://eu.shop.battle.net/en-us) Omarchy meniu pasirinkę _Install > Gaming > Battle.net_ (`Super + Space`). Taip gausite tokius žaidimus kaip Diablo, Starcraft ir World of Warcraft kaip atskirą diegimą, veikiantį su GE-Proton — nereikia nei Steam, nei Lutris, nei Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows žaidimai)

Įdiekite [Lutris](https://lutris.net/) Omarchy meniu pasirinkę _Install > Gaming > Lutris_ (`Super + Space`). Lutris yra būdas žaisti Windows žaidimus iš parduotuvių, tokių kaip EA ir Ubisoft Connect, kurios neturi savo pirmiau paminėto diegimo įrankio.

Diegimas yra kiek gremėzdiškas ir kartais atrodo, kad nieko nevyksta — tiesiog būkite kantrūs, jis veikia fone.

## Heroic Launcher

Įdiekite [Heroic Launcher](https://heroicgameslauncher.com/) Omarchy meniu pasirinkę _Install > Gaming > Heroic Launcher_ (`Super + Space`). Heroic yra atvirojo kodo paleidimo priemonė žaidimams iš GOG ir Amazon Prime Gaming, ji taip pat gali paleisti jūsų Epic Games biblioteką.

Kaip ir Lutris, diegdama žaidimus ji gali atrodyti lėta ir gremėzdiška. Duokite jai laiko.
