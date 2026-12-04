# Žaidimai

Omarchy skirta ne tik _pRoDuKtYvUmUi_, bet ir pramogoms, o kas gali būti smagiau už žaidimus? Kartu su Omarchy gaunate visą žaidimų parinkčių rinkinį — Steam ir RetroArch vietiniams ir retro žaidimams, Epic Games Launcher, Battle.net, Lutris ir Heroic parduotuvėms už Steam ribų, Moonlight žaidimų transliavimui iš PC, Xbox Cloud Gaming + NVIDIA GeForce NOW debesijos žaidimams ir dar amžinai žaliuojantį Minecraft.

Dėl neįtikėtino Valve darbo prie [Proton suderinamumo sluoksnio](https://en.wikipedia.org/wiki/Proton_(software)) dabar Linux sistemoje galima žaisti dešimtis tūkstančių šiuolaikinių žaidimų. O ar žinojote, kad [Steam Deck](https://store.steampowered.com/steamdeck/) iš tikrųjų veikia su Arch!

Visi žaidimų diegikliai yra Omarchy meniu skiltyje _Įdiegti > Žaidimai_ (`Super + Space`). Jei kada nors norėsite kurį nors atšaukti, naudokite _Pašalinti > Žaidimai_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ir Heroic siūlomi tik x86 kompiuteriuose.

Kol žaidimas yra aktyvus, pelės žymeklis pasitraukia iš kelio: po poros sekundžių nejudėjimo jis pasislepia ir vėl atsiranda, kai pajudinate pelę. Patogu, kai žaidžiate su valdikliu.

## Steam

Įdiekite [Steam](https://store.steampowered.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > Steam_.

Įdiegę galėsite paleisti Steam paspaudę `Super + Space`.

Atkreipkite dėmesį, kad Steam paleidimas gali užtrukti 10-20 sekundžių ir ji nerodys jokio vaizdinio ženklio, kad kraunasi.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Įdiekite [Epic Games Launcher](https://launcher.epicgames.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > Epic Games_. Tai pačios Epic vietinė Linux paleidyklė, vis dar esanti peržiūros stadijoje, ir ji pati paruošia Proton, kai pirmą kartą to prireikia Windows žaidimui. Žaidimai, kurie remiasi apsauga nuo sukčiavimo, pavyzdžiui, Fortnite, Linux sistemoje kol kas neveikia.

## RetroArch

Įdiekite [RetroArch](https://www.retroarch.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > RetroArch_. Ji pateikiama su visu libretro branduolių rinkiniu, todėl aprėpiamos visos klasikinės sistemos.

RetroArch iš anksto visiškai sukonfigūruota su gražiuoju CRT Royale šeideriu, kad retro vaizdas būtų tobulas.

Norėdami pradėti:

1. Įkelkite BIOS failus į `~/Games/bios`, o ROM failus — į `~/Games/roms`.
2. Paleiskite RetroArch paspaudę `Super + Space` ir įvedę `retro`.
3. Nuskaitykite `~/Games/roms` katalogą ir būsite pasiruošę žaisti.

Mėgstamiausiam žaidimui taip pat galite suteikti atskirą įrašą programų paleidyklėje naudodami _Įdiegti > Žaidimai > RetroArch Game Launcher_ — taip galėsite pasirinkti branduolį ir ROM ir šokti tiesiai į žaidimą iš `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Įdiekite Xbox Cloud Gaming žiniatinklio programą Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > Xbox Cloud Gaming_. Tai „tik“ šios paslaugos žiniatinklio programa, bet ji greitai paleidžiama ir puikiai veikia 1080p raiška.

Jei jau turite Xbox Game Pass, tai tvirtas būdas žaisti Fortnite ir kitus žaidimus, kurių negalite paleisti vietiškai Linux sistemoje.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Įdiekite debesijos žaidimų paslaugą [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > NVIDIA GeForce NOW_. Dar vienas puikus būdas žaisti žaidimus, kurių nėra vietiškai Linux sistemoje.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Įdiekite Minecraft Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > Minecraft_.

Kaip ir Steam atveju, atkreipkite dėmesį, kad prisijungus ar paleidus gali praeiti šiek tiek laiko, kol pasirodys kitas ekranas, ir laukdami negausite jokio ženklio.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox valdikliai

Įdiekite Bluetooth Xbox valdiklių palaikymą Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > Xbox valdikliai_. Susiekite valdiklius per Bluetooth (`Super + Ctrl + B`) ir jie veiks visuose jūsų žaidimuose. To nereikia, jei valdiklį tiesiog prijungiate USB-C kabeliu.

## Moonlight (žaidimų transliavimas iš PC)

Įdiekite [Moonlight klientą](https://github.com/moonlight-stream/moonlight-qt) Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > Moonlight_ ir galėsite transliuoti žaidimus iš Windows PC, kuriame veikia [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jei ir jūsų Omarchy kompiuteris, ir nuotolinis žaidimų PC prijungti kabeliu, patirtis bus neatskiriama nuo žaidimo vietoje. Padidinkite raišką iki vietinės, nustatykite atnaujinimo dažnį į 120Hz ir maksimalų duomenų srautą — tai geriausias būdas Linux sistemoje žaisti varžybines šaudykles, pavyzdžiui, Fortnite.

Omarchy kompiuterį taip pat galite paversti pagrindiniu kompiuteriu paleidę `omarchy install service sunshine` — tai įdiegs Sunshine ir atvers Moonlight transliavimo prievadus jūsų LAN ir Tailscale tinklams.

## Battle.net

Įdiekite [Battle.net](https://eu.shop.battle.net/en-us) Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > Battle.net_. Taip gausite tokius žaidimus kaip Diablo, Starcraft ir World of Warcraft kaip atskirą diegimą, veikiantį su GE-Proton — Steam, Lutris ar Heroic nereikės.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows žaidimai)

Įdiekite [Lutris](https://lutris.net/) Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > Lutris_. Lutris — tai būdas žaisti Windows žaidimus iš tokių parduotuvių kaip EA ir Ubisoft Connect, kurios neturi savo diegiklio, nurodyto aukščiau.

Diegimas yra šiek tiek gremėzdiškas ir kartais atrodo, kad nieko nevyksta — tiesiog būkite kantrūs, viskas vyksta fone.

## Heroic Launcher

Įdiekite [Heroic Launcher](https://heroicgameslauncher.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > Heroic Launcher_. Heroic yra atvirojo kodo paleidyklė žaidimams iš GOG ir Amazon Prime Gaming, ji taip pat gali paleisti jūsų Epic Games biblioteką.

Kaip ir Lutris, diegdama žaidimus ji gali atrodyti lėta ir gremėzdiška. Duokite jai laiko.
