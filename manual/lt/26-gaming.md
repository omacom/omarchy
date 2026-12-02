# Žaidimai

Omarchy skirta ne tik _pRoDUkTyVUmUi_, bet ir pramogoms, o kas gali būti smagiau už žaidimus? Omarchy pateikiama su visu žaidimų parinkčių rinkiniu — Steam ir RetroArch vietiniams ir retro žaidimams, Epic Games Launcher, Battle.net, Lutris ir Heroic parduotuvėms už Steam ribų, Moonlight žaidimų transliavimui iš kompiuterio, Xbox Cloud Gaming + NVIDIA GeForce NOW debesies žaidimams ir dar amžinai žaliu Minecraft.

Dėl neįtikėtino Valve darbo kuriant [„Proton“ suderinamumo sluoksnį](https://en.wikipedia.org/wiki/Proton_(software)) dabar Linux sistemoje galima žaisti dešimtis tūkstančių šiuolaikinių žaidimų. O, ir ar žinojote, kad [Steam Deck](https://store.steampowered.com/steamdeck/) iš tikrųjų veikia su Arch!

Visi žaidimų diegimo įrankiai yra Omarchy meniu skiltyje _Install > Gaming_ (`Super + Space`). Jei kada nors norėsite kurį nors pašalinti, naudokite _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ir Heroic siūlomi tik x86 kompiuteriuose.

## Steam

Įdiekite [Steam](https://store.steampowered.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > Steam_.

Įdiegę galėsite paleisti Steam paspaudę `Super + Space`.

Atminkite, kad Steam paleidimas gali užtrukti 10-20 sekundžių ir negausite jokio vaizdinio patvirtinimo, kad ji kraunasi.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Įdiekite [Epic Games Launcher](https://launcher.epicgames.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > Epic Games_. Tai pačios Epic Games vietinė Linux paleidyklė, vis dar esanti peržiūros stadijoje, ir ji pati nustato Proton pirmą kartą, kai Windows žaidimui jo prireikia. Žaidimai, kurie remiasi apsauga nuo sukčiavimo, pavyzdžiui, Fortnite, Linux sistemoje dar neveikia.

## RetroArch

Įdiekite [RetroArch](https://www.retroarch.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > RetroArch_. Ji pateikiama su visu libretro branduolių rinkiniu, todėl palaikomos visos klasikinės sistemos.

RetroArch yra visiškai iš anksto sukonfigūruota su gražiu CRT Royale šeideriu, kad retro vaizdas būtų tobulas.

Norėdami pradėti:

1. Įkelkite BIOS failus į `~/Games/bios`, o ROM failus į `~/Games/roms`.
2. Paleiskite RetroArch paspaudę `Super + Space` ir įvedę `retro`.
3. Nuskaitykite katalogą `~/Games/roms` ir galite žaisti.

Mėgstamam žaidimui taip pat galite suteikti atskirą įrašą programų paleidyklėje naudodami _Install > Gaming > RetroArch Game Launcher_ — taip galėsite pasirinkti branduolį ir ROM failą bei pereiti tiesiai į žaidimą paspaudę `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Įdiekite Xbox Cloud Gaming žiniatinklio programą Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > Xbox Cloud Gaming_. Tai „tik“ paslaugos žiniatinklio programa, bet ji greitai paleidžiama ir puikiai veikia 1080p raiška.

Jei jau turite Xbox Game Pass, tai puikus būdas žaisti Fortnite ir kitus žaidimus, kurių negalite paleisti vietoje Linux sistemoje.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Įdiekite debesies žaidimų paslaugą [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > NVIDIA GeForce NOW_. Dar vienas puikus būdas žaisti žaidimus, kurių nėra vietoje Linux sistemoje.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Įdiekite Minecraft Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > Minecraft_.

Kaip ir Steam atveju, atminkite, kad prisijungus ar paleidus gali praeiti šiek tiek laiko, kol pasirodys kitas ekranas, ir laukdami negausite jokio patvirtinimo.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Įdiekite Bluetooth Xbox valdiklių palaikymą Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > Xbox Controllers_. Susiekite valdiklius per Bluetooth (`Super + Ctrl + B`) ir jie veiks visuose jūsų žaidimuose. To nereikia, jei valdiklį tiesiog prijungiate USB-C kabeliu.

## Moonlight (Game streaming from a PC)

Įdiekite [Moonlight klientą](https://github.com/moonlight-stream/moonlight-qt) Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > Moonlight_ ir galėsite transliuoti žaidimus iš Windows kompiuterio, kuriame veikia [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jei tiek jūsų Omarchy kompiuteris, tiek nuotolinis žaidimų kompiuteris yra prijungti laidu, patirtis bus neatskiriama nuo žaidimo vietoje. Padidinkite raišką iki vietinės, nustatykite atnaujinimo dažnį į 120Hz ir nustatykite maksimalią bitų spartą — tai geriausias būdas žaisti konkurencinius šaudyklių žaidimus, tokius kaip Fortnite, Linux sistemoje.

Omarchy kompiuterį taip pat galite paversti pagrindiniu kompiuteriu paleidę `omarchy install service sunshine` — tai įdiegs Sunshine ir atvers Moonlight transliavimo prievadus jūsų LAN ir Tailscale tinklams.

## Battle.net

Įdiekite [Battle.net](https://eu.shop.battle.net/en-us) Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > Battle.net_. Taip gausite tokius žaidimus kaip Diablo, Starcraft ir World of Warcraft kaip atskirą diegimą, veikiantį su GE-Proton — nereikia nei Steam, nei Lutris, nei Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Įdiekite [Lutris](https://lutris.net/) Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > Lutris_. Lutris yra būdas žaisti Windows žaidimus iš parduotuvių, tokių kaip EA ir Ubisoft Connect, kurios neturi savo diegimo programos, nurodytos aukščiau.

Diegimas yra šiek tiek gremėzdiškas ir kartais atrodo, kad nieko nevyksta — tiesiog būkite kantrūs, ji veikia fone.

## Heroic Launcher

Įdiekite [Heroic Launcher](https://heroicgameslauncher.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > Heroic Launcher_. Heroic yra atvirojo kodo paleidyklė, skirta žaidimams iš GOG ir Amazon Prime Gaming, ir ji taip pat gali paleisti jūsų Epic Games biblioteką.

Kaip ir Lutris, diegiant žaidimus ji gali atrodyti lėta ir gremėzdiška. Duokite jai laiko.
