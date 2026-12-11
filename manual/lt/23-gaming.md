# Žaidimai

Omarchy skirta ne tik _pRoDUkTyVuMui_, bet ir pramogoms, o kas gali būti smagiau už žaidimus? Dėka neįtikėtino Valve darbo kuriant [Proton suderinamumo sluoksnį](https://en.wikipedia.org/wiki/Proton_(software)), leidžiantį Windows žaidimams veikti Linux sistemoje, dabar čia galima žaisti dešimtis tūkstančių šiuolaikinių žaidimų. O, ir ar žinojote, kad [Steam Deck](https://store.steampowered.com/steamdeck/) iš tikrųjų veikia su Arch!

Visos žaidimų diegimo programos yra Omarchy meniu skiltyje _Install > Gaming_ (`Super + Space`), o _Remove > Gaming_ bet kurią iš jų pašalina. Įdiegę kiekvieną paleisite ten įvesdami jos pavadinimą, kaip ir bet kurią kitą programą.

| Diegimo programa | Kam skirta | Įrenginiai |
| --- | --- | --- |
| [Steam](#steam) | Jūsų Steam biblioteka, Windows žaidimai veikia per Proton | Visi |
| [Epic Games](#epic-games) | Epic Games Launcher, įskaitant Fortnite | Tik x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Tik x86 |
| [Lutris](#lutris-windows-games) | Windows žaidimai iš tokių parduotuvių kaip EA ir Ubisoft Connect | Tik x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming ir jūsų Epic biblioteka | Tik x86 |
| [RetroArch](#retroarch) | Klasikinių sistemų emuliacija | Visi |
| [Minecraft](#minecraft) | Minecraft | Tik x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Debesies transliacija iš Microsoft | Visi |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Debesies transliacija iš NVIDIA | Tik x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Transliacija iš jūsų pačių žaidimų kompiuterio | Visi |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope ir GameMode | Visi |
| [Xbox Controllers](#xbox-controllers) | Pataisymas belaidžiams valdikliams, kurie nenori susiporuoti | Visi |

Kol žaidimas yra aktyvus, pelės žymeklis pasitraukia iš kelio: po poros sekundžių nejudėjimo jis pasislepia ir vėl atsiranda pajudinus pelę. Patogu, kai žaidžiate su valdikliu.

## Steam

Įdiekite [Steam](https://store.steampowered.com/) per _Install > Gaming > Steam_.

Atminkite, kad Steam paleidimas gali užtrukti 10-20 sekundžių ir ji nerodys jokio vaizdinio ženklio, kad kraunasi.

![Steam parduotuvė, veikianti Omarchy](images/gaming-steam.webp)

## Epic Games

Įdiekite [Epic Games Launcher](https://launcher.epicgames.com/) per _Install > Gaming > Epic Games_.

### Fortnite

Fortnite veikia Omarchy sistemoje Epic Linux beta versijoje, Intel ir AMD kompiuteriuose su sukonfigūruotu Secure Boot:

1. Sukonfigūruokite [Secure Boot](49-security.md#secure-boot).
2. Įdiekite Epic Games Launcher, prisijunkite ir įdiekite Fortnite.
3. Paleiskite Fortnite ir vykdykite visus Easy Anti-Cheat nurodymus.

Turnyrai Linux beta versijoje dar nepasiekiami. Žr. [Epic Linux beta DUK](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Įdiekite [Battle.net](https://eu.shop.battle.net/en-us) per _Install > Gaming > Battle.net_. Taip gausite tokius žaidimus kaip Diablo, Starcraft ir World of Warcraft kaip atskirą diegimą, veikiantį su GE-Proton (bendruomenės sukurta Proton versija), todėl Steam, Lutris ar Heroic nereikia.

![StarCraft, veikiantis per Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows žaidimai)

Įdiekite [Lutris](https://lutris.net/) per _Install > Gaming > Lutris_. Lutris – tai būdas žaisti Windows žaidimus iš tokių parduotuvių kaip EA ir Ubisoft Connect, kurios čia neturi savo diegimo programos.

Diegimas šiek tiek gremėzdiškas ir kartais atrodo, kad nieko nevyksta. Tiesiog būkite kantrūs, viskas veikia fone.

## Heroic Launcher

Įdiekite [Heroic Launcher](https://heroicgameslauncher.com/) per _Install > Gaming > Heroic Launcher_. Heroic – tai atvirojo kodo paleidimo programa žaidimams iš GOG ir Amazon Prime Gaming, ji taip pat gali paleisti jūsų Epic Games biblioteką.

Kaip ir Lutris, diegiant žaidimus ji gali atrodyti lėta ir gremėzdiška. Duokite jai laiko.

## RetroArch

Įdiekite [RetroArch](https://www.retroarch.com/) per _Install > Gaming > RetroArch_. Ji pateikiama su visu libretro branduolių rinkiniu (pačiais emuliatoriais), todėl aprėpiamos visos klasikinės sistemos.

RetroArch iš anksto visiškai sukonfigūruota su gražiu CRT Royale šeideriu, kad retro vaizdas būtų tobulas. Jos meniu – tai pikselių meno saulėlydis virš neoninio tinklelio, nupieštas jūsų dabartinės temos spalvomis, o šalia kiekvieno žaidimo, nuskenavus ROM failus, rodoma dėžutės iliustracija. Pakeiskite temą ir kitą kartą paleidus RetroArch meniu prisitaikys.

Norėdami pradėti:

1. Įkelkite BIOS failus į `~/Games/bios`, o ROM failus – į `~/Games/roms`.
2. Paleiskite RetroArch paspaudę `Super + Space` ir įvedę `retro`.
3. Nuskenuokite `~/Games/roms` katalogą ir būsite pasiruošę žaisti.

Mėgstamam žaidimui taip pat galite suteikti atskirą įrašą Omarchy meniu per _Install > Gaming > RetroArch Game Launcher_ – tai leidžia pasirinkti branduolį ir ROM failą bei pereiti tiesiai į žaidimą iš `Super + Space`.

![Arkadinis žaidimas, veikiantis RetroArch su CRT filtru](images/gaming-retroarch.webp)

## Minecraft

Įdiekite Minecraft per _Install > Gaming > Minecraft_.

Kaip ir Steam atveju, prisijungus ar paleidus gali tekti kurį laiką palaukti, kol pasirodys kitas ekranas, ir laukdami negausite jokio atgalinio ryšio.

![Minecraft paleidimo programa](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Įdiekite Xbox Cloud Gaming žiniatinklio programą per _Install > Gaming > Xbox Cloud Gaming_. Tai „tik“ paslaugos žiniatinklio programa, bet ji greitai paleidžiama ir puikiai veikia 1080p raiška.

Ten, kur paslauga pasiekiama, Fortnite su Microsoft paskyra transliuojamas nemokamai, o Game Pass planai su žaidimu debesyje atveria likusį katalogą.

![Xbox Cloud Gaming biblioteka](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Įdiekite debesies žaidimų paslaugą [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) per _Install > Gaming > NVIDIA GeForce NOW_. Tai dar vienas puikus būdas žaisti žaidimus, kurie nėra natyviai pasiekiami Linux sistemoje.

![NVIDIA GeForce NOW žaidimų biblioteka](images/gaming-geforce-now.webp)

## Moonlight (žaidimų transliacija iš kompiuterio)

Įdiekite [Moonlight klientą](https://github.com/moonlight-stream/moonlight-qt) per _Install > Gaming > Moonlight_ ir galėsite transliuoti žaidimus iš Windows kompiuterio, kuriame veikia [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jei abu įrenginiai prijungti laidu, transliacija jaučiasi kaip vietinė. Nustatykite natyviąją raišką, 120Hz ir maksimalų bitų srautą ir galėsite iš savo Omarchy darbalaukio žaisti tik Windows skirtus žaidimus, tokius kaip Valorant ar Call of Duty.

Omarchy įrenginį taip pat galite paversti pagrindiniu kompiuteriu paleidę `omarchy install service sunshine` – tai įdiegs Sunshine ir atvers Moonlight transliacijos prievadus jūsų LAN ir Tailscale tinklams.

## Gaming Tools

Įdiekite MangoHud, Gamescope ir GameMode vienu kartu per _Install > Gaming > Gaming Tools_. Juos naudosite žaidimo paleidimo parinktyse Steam ar kitoje paleidimo programoje:

| Paleidimo parinktis | Ką ji daro |
| --- | --- |
| `MANGOHUD=1 %command%` | Rodo perdangą su FPS ir kadrų trukmėmis |
| `gamemoderun %command%` | Suteikia žaidimui CPU prioritetą |
| `gamescope -f -- %command%` | Paleidžia žaidimą visame ekrane atskirame mažame komponuotojuje, izoliuotame nuo darbalaukio |

Įdiegę atsijunkite ir vėl prisijunkite, kad GameMode galėtų pritaikyti prioriteto padidinimus.

## Nešiojamieji kompiuteriai su dviem GPU

Kai kurie žaidimų nešiojamieji kompiuteriai, pavyzdžiui, ASUS ROG Zephyrus G14, turi ir energiją taupantį integruotą GPU, ir atskirą, skirtą žaidimams. Tokiuose kompiuteriuose Omarchy meniu yra jungiklis skiltyje _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ naudoja tik integruotą GPU, o atskirą laiko išjungtą. Tai variantas akumuliatoriaus veikimo trukmei.
- _Switch to dGPU_ grąžina į hibridinį režimą, kuriame atskiras GPU pasiekiamas žaidimams.

Rodomas tik tas, kuriame šiuo metu nesate. Jį pasirinkus jūsų paprašoma patvirtinti, tada kompiuteris paleidžiamas iš naujo, nes pakeitimas įsigalioja tik paleidus iš naujo. Pirmą kartą taip pat įdiegiamas `supergfxctl` įrankis, kuris atlieka perjungimą.

Iš terminalo tą patį daro `omarchy device gpu hybrid`. Įrenginyje su vienu GPU šio įrašo meniu apskritai nėra.

## Xbox Controllers

Xbox valdikliai tiesiog veikia. Prijunkite vieną USB laidu arba susiporuokite per Bluetooth (`Super + Ctrl + B`).

Jei belaidis valdiklis po suporavimo vis mirksi, paleiskite _Install > Gaming > Xbox Controllers_, jei jis ten yra, tada pamirškite valdiklį ir suporuokite jį iš naujo. Kitus Bluetooth įrenginius taip pat gali tekti suporuoti iš naujo.

Jei įdiegėte kitą branduolį arba sulaikėte Omarchy branduolio atnaujinimus, _Install > Gaming > Xbox Controllers_ prideda Bluetooth palaikymą, kuris veikia tik išjungus [Secure Boot](49-security.md#secure-boot). Norėdami pereiti prie pasirašytos tvarkyklės, grįžkite tik prie Omarchy branduolio, leiskite jam atsinaujinti ir paleiskite `omarchy install gaming xbox-controllers`.
