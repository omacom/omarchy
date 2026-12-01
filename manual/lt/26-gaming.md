# Žaidimai

Omarchy skirta ne tik _pRoDuKtYvUmUi_, ji skirta ir pramogoms, o kas gali būti smagiau už žaidimus? Kartu su Omarchy gaunate visą žaidimų parinkčių rinkinį — Steam ir RetroArch vietiniams ir retro žaidimams, Epic Games Launcher, Battle.net, Lutris ir Heroic ne Steam parduotuvėms, Moonlight srautiniam žaidimų perdavimui iš PC, Xbox Cloud Gaming + NVIDIA GeForce NOW debesijos žaidimams ir dar amžinai žaliuojantį Minecraft.

Dėl neįtikėtino Valve darbo kuriant [Proton suderinamumo sluoksnį](https://en.wikipedia.org/wiki/Proton_(software)) dabar Linux sistemoje galima žaisti dešimtis tūkstančių šiuolaikinių žaidimų. O ar žinojote, kad [Steam Deck](https://store.steampowered.com/steamdeck/) iš tikrųjų veikia su Arch!

Visi žaidimų diegimo įrankiai yra Omarchy meniu skiltyje _Install > Gaming_ (`Super + Space`). Jei kada nors norėsite kurį nors iš jų atšaukti, naudokite _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ir Heroic siūlomi tik x86 kompiuteriuose.

## Steam

Įdiekite [Steam](https://store.steampowered.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > Steam_.

Įdiegę galėsite paleisti Steam paspaudę `Super + Space`.

Atminkite, kad Steam paleidimas gali užtrukti 10-20 sekundžių ir ji nerodys jokio vaizdinio atsako, kad kraunasi.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Įdiekite [Epic Games Launcher](https://launcher.epicgames.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > Epic Games_. Tai paties Epic vietinis Linux paleidiklis, vis dar esantis peržiūros stadijoje, ir pirmą kartą, kai Windows žaidimui prireikia, jis pats paruošia Proton. Žaidimai, kurie remiasi anti-cheat, pavyzdžiui, Fortnite, Linux sistemoje kol kas neveikia.

## RetroArch

Įdiekite [RetroArch](https://www.retroarch.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > RetroArch_. Kartu gaunate visą libretro branduolių rinkinį, taigi aprėptos visos klasikinės sistemos.

RetroArch iš anksto visiškai sukonfigūruota su gražiuoju CRT Royale šeideriu, kad retro vaizdas būtų tobulas.

Norėdami pradėti:

1. Įdėkite savo BIOS failus į `~/Games/bios`, o ROM failus — į `~/Games/roms`.
2. Paleiskite RetroArch paspaudę `Super + Space` ir įvedę `retro`.
3. Nuskaitykite `~/Games/roms` katalogą ir galite žaisti.

Mėgstamam žaidimui taip pat galite sukurti atskirą įrašą programų paleidiklyje naudodami _Install > Gaming > RetroArch Game Launcher_ — taip galėsite pasirinkti branduolį ir ROM ir šokti tiesiai į žaidimą iš `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Įdiekite Xbox Cloud Gaming žiniatinklio programą Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > Xbox Cloud Gaming_. Tai „tik“ šios paslaugos žiniatinklio programa, bet ji greitai paleidžiama ir puikiai veikia 1080p raiška.

Jei jau turite Xbox Game Pass, tai patikimas būdas žaisti Fortnite ir kitus žaidimus, kurių negalite paleisti vietiškai Linux sistemoje.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Įdiekite debesijos žaidimų paslaugą [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > NVIDIA GeForce NOW_. Dar vienas puikus būdas žaisti žaidimus, kurių nėra vietiškai Linux sistemoje.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Įdiekite Minecraft Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > Minecraft_.

Kaip ir Steam atveju, atminkite, kad prisijungus ar paleidus gali praeiti šiek tiek laiko, kol pasirodys kitas ekranas, ir laukdami negausite jokio atsako.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Įdiekite Bluetooth Xbox valdiklių palaikymą Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > Xbox Controllers_. Suporuokite valdiklius per Bluetooth (`Super + Ctrl + B`) ir jie veiks visuose jūsų žaidimuose. To nereikia, jei valdiklį tiesiog prijungiate laidu USB-C kabeliu.

## Moonlight (žaidimų srautinis perdavimas iš PC)

Įdiekite [Moonlight klientą](https://github.com/moonlight-stream/moonlight-qt) Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > Moonlight_ ir galėsite srautiniu būdu perduoti žaidimus iš Windows PC, kuriame veikia [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jei ir jūsų Omarchy kompiuteris, ir nuotolinis žaidimų PC prijungti laidu, potyris bus neatskiriamas nuo žaidimo vietoje. Padidinkite raišką iki vietinės, nustatykite 120Hz atnaujinimo dažnį ir maksimalų bitų srautą — tai geriausias būdas žaisti varžybines šaudykles, pavyzdžiui, Fortnite, Linux sistemoje.

Omarchy kompiuterį taip pat galite paversti pagrindiniu kompiuteriu paleidę `omarchy install service sunshine` — tai įdiegs Sunshine ir atvers Moonlight srautinio perdavimo prievadus jūsų LAN ir Tailscale tinklams.

## Battle.net

Įdiekite [Battle.net](https://eu.shop.battle.net/en-us) Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > Battle.net_. Taip gausite tokius žaidimus kaip Diablo, Starcraft ir World of Warcraft kaip atskirą diegimą, veikiantį su GE-Proton — nereikia nei Steam, nei Lutris, nei Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows žaidimai)

Įdiekite [Lutris](https://lutris.net/) Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > Lutris_. Lutris — tai būdas žaisti Windows žaidimus iš tokių parduotuvių kaip EA ir Ubisoft Connect, kurios neturi savo diegimo programos aukščiau.

Diegimas šiek tiek gremėzdiškas ir kartais atrodo, kad nieko nevyksta — tiesiog būkite kantrūs, viskas vyksta fone.

## Heroic Launcher

Įdiekite [Heroic Launcher](https://heroicgameslauncher.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Install > Gaming > Heroic Launcher_. Heroic yra atvirojo kodo paleidiklis žaidimams iš GOG ir Amazon Prime Gaming, jis taip pat gali paleisti jūsų Epic Games biblioteką.

Kaip ir Lutris, diegiant žaidimus jis gali atrodyti lėtas ir gremėzdiškas. Duokite jam laiko.
