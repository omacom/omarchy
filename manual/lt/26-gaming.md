# Žaidimai

Omarchy skirta ne tik _pRoDUkTyVuMui_, ji skirta ir pramogoms, o kas gali būti smagiau už žaidimus? Omarchy pateikiama su visu žaidimų galimybių rinkiniu — Steam ir RetroArch vietiniams ir retro žaidimams, Epic Games Launcher, Battle.net, Lutris ir Heroic parduotuvėms, kurios nėra Steam, Moonlight žaidimų transliavimui iš kompiuterio, Xbox Cloud Gaming + NVIDIA GeForce NOW žaidimams debesyje, be to, dar ir nesenstantis Minecraft.

Dėl neįtikėtino Valve darbo kuriant [Proton suderinamumo sluoksnį](https://en.wikipedia.org/wiki/Proton_(software)), dabar Linux sistemoje galima žaisti dešimtis tūkstančių šiuolaikinių žaidimų. O, ir ar žinojote, kad [Steam Deck](https://store.steampowered.com/steamdeck/) iš tikrųjų veikia su Arch!

Visi žaidimų diegimo įrankiai yra Omarchy meniu (`Super + Space`) skiltyje _Diegti > Žaidimai_. Jei kada nors norėsite kurį nors pašalinti, naudokite _Pašalinti > Žaidimai_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ir Heroic siūlomi tik x86 kompiuteriams.

Kol žaidimas yra aktyvus, pelės žymeklis pasitraukia iš kelio: po poros sekundžių nejudėjimo jis pasislepia ir vėl pasirodo, kai pajudinate pelę. Praverčia žaidžiant su valdikliu.

## Steam

Įdiekite [Steam](https://store.steampowered.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Diegti > Žaidimai > Steam_.

Įdiegę galėsite paleisti Steam paspaudę `Super + Space`.

Atminkite, kad Steam paleidimas gali užtrukti 10-20 sekundžių ir ji nerodys jokio vaizdinio požymio, kad kraunasi.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Įdiekite [Epic Games Launcher](https://launcher.epicgames.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Diegti > Žaidimai > Epic Games_.

### Fortnite

Fortnite veikia Omarchy sistemoje per Epic Linux beta versiją Intel ir AMD kompiuteriuose su sukonfigūruotu Secure Boot:

1. Sukonfigūruokite [Secure Boot](48-security.md#secure-boot).
2. Įdiekite Epic Games Launcher, prisijunkite ir įdiekite Fortnite.
3. Paleiskite Fortnite ir vykdykite visus Easy Anti-Cheat nurodymus.

Turnyrai Linux beta versijoje kol kas nepasiekiami. Žr. [Epic Linux beta versijos DUK](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Įdiekite [RetroArch](https://www.retroarch.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Diegti > Žaidimai > RetroArch_. Ji pateikiama su visu libretro branduolių rinkiniu, taigi palaikomos visos klasikinės sistemos.

RetroArch yra visiškai iš anksto sukonfigūruota su gražiu CRT Royale shader, kad retro vaizdas būtų tobulas. Jos meniu yra pikselių meno saulėlydis virš neoninio tinklelio, nupieštas jūsų dabartinės temos spalvomis, o šalia kiekvieno žaidimo yra dėžutės viršelis, kai nuskenuosite savo ROM failus. Pakeiskite temą ir meniu prisitaikys kitą kartą paleidus RetroArch.

Norėdami pradėti:

1. Įkelkite BIOS failus į `~/Games/bios`, o ROM failus į `~/Games/roms`.
2. Paleiskite RetroArch paspaudę `Super + Space` ir įvedę `retro`.
3. Nuskenuokite `~/Games/roms` katalogą ir galite žaisti.

Mėgstamiausiam žaidimui programų paleidyklėje taip pat galite suteikti atskirą įrašą naudodami _Diegti > Žaidimai > RetroArch Game Launcher_ — tai leidžia pasirinkti branduolį ir ROM failą bei iškart pereiti prie žaidimo paspaudus `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Įdiekite Xbox Cloud Gaming žiniatinklio programą Omarchy meniu (`Super + Space`) pasirinkdami _Diegti > Žaidimai > Xbox Cloud Gaming_. Tai „tiesiog“ šios paslaugos žiniatinklio programa, tačiau ji greitai paleidžiama ir puikiai veikia 1080p raiška.

Ten, kur paslauga pasiekiama, Fortnite galima nemokamai transliuoti su Microsoft paskyra, o Game Pass planai su žaidimu debesyje atveria likusį katalogą.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Įdiekite debesų žaidimų paslaugą [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) Omarchy meniu (`Super + Space`) pasirinkdami _Diegti > Žaidimai > NVIDIA GeForce NOW_. Tai dar vienas puikus būdas žaisti žaidimus, kurie Linux sistemoje vietiškai nepasiekiami.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Įdiekite Minecraft Omarchy meniu (`Super + Space`) pasirinkdami _Diegti > Žaidimai > Minecraft_.

Kaip ir Steam atveju, atminkite, kad prisijungus ar paleidus gali praeiti šiek tiek laiko, kol pasirodys kitas ekranas, ir laukdami nematysite jokios reakcijos.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox valdikliai

Xbox valdikliai tiesiog veikia. Prijunkite vieną USB kabeliu arba susiekite per Bluetooth (`Super + Ctrl + B`).

Jei belaidis valdiklis po susiejimo toliau mirksi, Omarchy meniu (`Super + Space`) paleiskite _Diegti > Žaidimai > Xbox Controllers_, jei toks punktas yra, tada pamirškite valdiklį ir susiekite jį iš naujo. Kitus Bluetooth įrenginius taip pat gali tekti susieti iš naujo.

Jei įdiegėte kitą branduolį arba neleidote atnaujinti Omarchy branduolio, _Diegti > Žaidimai > Xbox Controllers_ prideda Bluetooth palaikymą, skirtą naudoti išjungus Secure Boot. Norėdami pereiti prie pasirašytos tvarkyklės, grįžkite tik prie Omarchy branduolio, leiskite jam atsinaujinti ir paleiskite `omarchy install gaming xbox-controllers`.

## Moonlight (žaidimų transliavimas iš kompiuterio)

Įdiekite [Moonlight klientą](https://github.com/moonlight-stream/moonlight-qt) Omarchy meniu (`Super + Space`) pasirinkdami _Diegti > Žaidimai > Moonlight_ ir galėsite transliuoti žaidimus iš Windows kompiuterio, kuriame veikia [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jei abu kompiuteriai prijungti laidais, transliacija jaučiasi kaip vietinė. Nustatykite vietinę raišką, 120Hz ir maksimalų bitų srautą ir iš savo Omarchy darbalaukio galėsite žaisti tik Windows skirtus žaidimus, tokius kaip Valorant ar Call of Duty.

Omarchy kompiuterį taip pat galite paversti pagrindiniu kompiuteriu paleidę `omarchy install service sunshine` — tai įdiegs Sunshine ir atvers Moonlight transliacijos prievadus jūsų LAN ir Tailscale tinklams.

## Battle.net

Įdiekite [Battle.net](https://eu.shop.battle.net/en-us) Omarchy meniu (`Super + Space`) pasirinkdami _Diegti > Žaidimai > Battle.net_. Taip gausite tokius žaidimus kaip Diablo, Starcraft ir World of Warcraft kaip atskirą įdiegtį, veikiančią su GE-Proton — nereikės nei Steam, nei Lutris, nei Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows žaidimai)

Įdiekite [Lutris](https://lutris.net/) Omarchy meniu (`Super + Space`) pasirinkdami _Diegti > Žaidimai > Lutris_. Lutris yra būdas žaisti Windows žaidimus iš tokių parduotuvių kaip EA ir Ubisoft Connect, kurios aukščiau neturi savo diegimo programos.

Diegimas yra šiek tiek gremėzdiškas ir kartais atrodo, kad nieko nevyksta — tiesiog būkite kantrūs, viskas veikia fone.

## Heroic Launcher

Įdiekite [Heroic Launcher](https://heroicgameslauncher.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Diegti > Žaidimai > Heroic Launcher_. Heroic yra atvirojo kodo paleidyklė žaidimams iš GOG ir Amazon Prime Gaming, ji taip pat gali paleisti jūsų Epic Games biblioteką.

Kaip ir Lutris, diegiant žaidimus ji gali atrodyti lėta ir gremėzdiška. Duokite jai laiko.
