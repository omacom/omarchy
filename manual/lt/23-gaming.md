# Žaidimai

Omarchy nėra skirta tik _pRoDUcTiVItY_, ji skirta ir pramogoms, o kas gali būti smagiau už žaidimus? Dėl neįtikėtino Valve darbo kuriant [Proton suderinamumo sluoksnį](https://en.wikipedia.org/wiki/Proton_(software)), kuris leidžia Windows žaidimams veikti Linux sistemoje, dabar čia galima žaisti dešimtis tūkstančių šiuolaikinių žaidimų. O, ir ar žinojote, kad [Steam Deck](https://store.steampowered.com/steamdeck/) iš tikrųjų veikia su Arch!

Kiekviena žaidimų diegimo programa yra Omarchy meniu skiltyje _Install > Gaming_ (`Super + Space`), o skiltis _Remove > Gaming_ bet kurią iš jų pašalina. Įdiegę kiekvieną paleisite įvedę jos pavadinimą ten pat, kaip ir bet kurią kitą programą.

| Diegimo programa | Kam ji skirta | Įrenginiai |
| --- | --- | --- |
| [Steam](#steam) | Jūsų Steam biblioteka, o Windows žaidimai veikia per Proton | Visi |
| [Epic Games](#epic-games) | Epic Games Launcher, įskaitant Fortnite | tik x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | tik x86 |
| [Lutris](#lutris-windows-games) | Windows žaidimai iš tokių parduotuvių kaip EA ir Ubisoft Connect | tik x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming ir jūsų Epic biblioteka | tik x86 |
| [RetroArch](#retroarch) | Klasikinių sistemų emuliacija | Visi |
| [Minecraft](#minecraft) | Minecraft | tik x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Debesijos srautinė transliacija iš Microsoft | Visi |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Debesijos srautinė transliacija iš NVIDIA | tik x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Transliacija iš jūsų pačių žaidimų PC | Visi |
| [Xbox valdikliai](#xbox-controllers) | Belaidžių valdiklių, kurie nesiporuoja, pataisa | Visi |

Kol žaidimas yra aktyvus, pelės žymeklis pasitraukia iš kelio: po poros sekundžių nejudėjimo jis pasislepia ir vėl atsiranda, kai pajudinate pelę. Praverčia, kai žaidžiate su valdikliu.

## Steam

Įdiekite [Steam](https://store.steampowered.com/) per _Install > Gaming > Steam_.

Atminkite, kad Steam paleidimas gali užtrukti 10-20 sekundžių ir ji neduos jokio vaizdinio signalo, kad kraunasi.

![Steam parduotuvė, veikianti Omarchy](images/gaming-steam.webp)

## Epic Games

Įdiekite [Epic Games Launcher](https://launcher.epicgames.com/) per _Install > Gaming > Epic Games_.

### Fortnite

Fortnite veikia Omarchy sistemoje per Epic Linux beta versiją, Intel ir AMD kompiuteriuose, kuriuose sukonfigūruotas Secure Boot:

1. Sukonfigūruokite [Secure Boot](49-security.md#secure-boot).
2. Įdiekite Epic Games Launcher, prisijunkite ir įdiekite Fortnite.
3. Paleiskite Fortnite ir vykdykite visus Easy Anti-Cheat nurodymus.

Linux beta versijoje turnyrai kol kas neprieinami. Žr. [Epic Linux beta versijos DUK](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Įdiekite [Battle.net](https://eu.shop.battle.net/en-us) per _Install > Gaming > Battle.net_. Taip gausite tokius žaidimus kaip Diablo, Starcraft ir World of Warcraft kaip atskirą diegimą, veikiantį per GE-Proton (bendruomenės kurtą Proton versiją), todėl nereikia nei Steam, nei Lutris, nei Heroic.

![StarCraft, veikiantis per Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows žaidimai)

Įdiekite [Lutris](https://lutris.net/) per _Install > Gaming > Lutris_. Lutris – tai būdas žaisti Windows žaidimus iš tokių parduotuvių kaip EA ir Ubisoft Connect, kurios čia neturi savo diegimo programos.

Diegimas kiek gremėzdiškas ir kartais atrodo, kad nieko nevyksta. Tiesiog būkite kantrūs – programa veikia fone.

## Heroic Launcher

Įdiekite [Heroic Launcher](https://heroicgameslauncher.com/) per _Install > Gaming > Heroic Launcher_. Heroic – tai atvirojo kodo paleidimo programa, skirta žaidimams iš GOG ir Amazon Prime Gaming, ir ji taip pat gali paleisti jūsų Epic Games biblioteką.

Kaip ir Lutris, diegiant žaidimus ji gali atrodyti lėta ir gremėzdiška. Duokite jai laiko.

## RetroArch

Įdiekite [RetroArch](https://www.retroarch.com/) per _Install > Gaming > RetroArch_. Ji tiekiama su visu libretro branduolių rinkiniu (pačiais emulatoriais), todėl aprėpiamos visos klasikinės sistemos.

RetroArch yra visiškai iš anksto sukonfigūruota su gražiu CRT Royale šešėliu, kad retro vaizdas būtų tobulas. Jos meniu – pikselių meno saulėlydis virš neoninio tinklelio, nupieštas jūsų dabartinės temos spalvomis, o nuskenavę savo ROM šalia kiekvieno žaidimo matysite jo viršelio iliustraciją. Pakeiskite temą ir kitą kartą paleidus RetroArch meniu pasikeis kartu.

Kaip pradėti:

1. Įkelkite savo BIOS failus į `~/Games/bios`, o ROM – į `~/Games/roms`.
2. Paleiskite RetroArch paspausdami `Super + Space` ir įvesdami `retro`.
3. Nuskenuokite `~/Games/roms` katalogą ir galite žaisti.

Mėgstamiausiam žaidimui Omarchy meniu galite suteikti ir atskirą įrašą per _Install > Gaming > RetroArch Game Launcher_ – taip pasirinksite branduolį bei ROM ir į žaidimą galėsite šokti tiesiai iš `Super + Space`.

![Arkadinis žaidimas, veikiantis RetroArch su CRT filtru](images/gaming-retroarch.webp)

## Minecraft

Įdiekite Minecraft per _Install > Gaming > Minecraft_.

Kaip ir Steam, prisijungus ar paleidus gali praeiti šiek tiek laiko, kol pasirodys kitas ekranas, ir laukdami negausite jokio signalo.

![Minecraft paleidimo programa](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Įdiekite Xbox Cloud Gaming žiniatinklio programėlę per _Install > Gaming > Xbox Cloud Gaming_. Tai „tik“ paslaugos žiniatinklio programėlė, bet ji greitai paleidžiama ir puikiai veikia 1080p raiška.

Ten, kur paslauga prieinama, Fortnite su Microsoft paskyra transliuojamas nemokamai, o Game Pass planai su žaidimu debesyje atveria likusį katalogą.

![Xbox Cloud Gaming biblioteka](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Įdiekite debesijos žaidimų paslaugą [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) per _Install > Gaming > NVIDIA GeForce NOW_. Dar vienas puikus būdas žaisti žaidimus, kurie nėra natyviai prieinami Linux sistemoje.

![NVIDIA GeForce NOW žaidimų biblioteka](images/gaming-geforce-now.webp)

## Moonlight (žaidimų transliacija iš PC)

Įdiekite [Moonlight klientą](https://github.com/moonlight-stream/moonlight-qt) per _Install > Gaming > Moonlight_ ir galėsite transliuoti žaidimus iš Windows PC, kuriame veikia [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jei abu įrenginiai prijungti laidu, transliacija jaučiasi kaip vietinė. Nustatykite natyvią raišką, 120Hz ir maksimalų bitų srautą, ir iš savo Omarchy darbalaukio galėsite žaisti tik Windows skirtus žaidimus, tokius kaip Valorant ar Call of Duty.

Omarchy įrenginį taip pat galite paversti pagrindiniu transliacijos įrenginiu paleisdami `omarchy install service sunshine` – tai įdiegs Sunshine ir atvers Moonlight transliacijos prievadus jūsų LAN ir Tailscale tinklams.

## Nešiojamieji kompiuteriai su dviem GPU

Kai kurie žaidimų nešiojamieji kompiuteriai, tokie kaip ASUS ROG Zephyrus G14, turi ir taupų integruotą GPU, ir atskirą GPU žaidimams. Tokiuose įrenginiuose Omarchy meniu yra jungiklis skiltyje _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ naudoja tik integruotą GPU, o atskirą GPU laiko išjungtą. Tai variantas baterijos veikimo trukmei.
- _Switch to dGPU_ grįžta į hibridinį režimą, kai atskiras GPU prieinamas žaidimams.

Rodomas tik tas variantas, kuriame šiuo metu nesate. Jį pasirinkus jūsų paprašys patvirtinti ir įrenginys persikraus, nes pakeitimas įsigalioja tik paleidus iš naujo. Pirmą kartą taip pat įdiegiamas perjungimą atliekantis `supergfxctl` įrankis.

Terminale tą patį padaro `omarchy device gpu hybrid`. Įrenginyje su vienu GPU šio įrašo meniu apskritai nėra.

## Xbox valdikliai

Xbox valdikliai tiesiog veikia. Prijunkite vieną USB kabeliu arba suporuokite per Bluetooth (`Super + Ctrl + B`).

Jei belaidis valdiklis po suporavimo vis mirksi, jei yra, paleiskite _Install > Gaming > Xbox Controllers_, tada pamirškite valdiklį ir suporuokite jį iš naujo. Kitus Bluetooth įrenginius taip pat gali tekti suporuoti iš naujo.

Jei įdiegėte kitą branduolį arba sulaikėte Omarchy branduolį nuo atnaujinimų, _Install > Gaming > Xbox Controllers_ prideda Bluetooth palaikymą, kuris veikia tik išjungus [Secure Boot](49-security.md#secure-boot). Norėdami pereiti prie pasirašytos tvarkyklės, grįžkite prie vien tik Omarchy branduolio, leiskite jam atsinaujinti ir paleiskite `omarchy install gaming xbox-controllers`.
