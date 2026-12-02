# Žaidimai

Omarchy skirta ne tik _pRoDUkTyVuMui_, bet ir pramogoms, o kas gali būti smagiau už žaidimus? Omarchy pateikiama su visu žaidimų parinkčių rinkiniu — Steam ir RetroArch vietiniams ir retro žaidimams, Epic Games Launcher, Battle.net, Lutris ir Heroic ne Steam parduotuvėms, Moonlight, skirtą transliuoti iš PC, Xbox Cloud Gaming + NVIDIA GeForce NOW debesijos žaidimams, taip pat nesenstančiu Minecraft.

Dėl neįtikėtino Valve darbo kuriant [Proton suderinamumo sluoksnį](https://en.wikipedia.org/wiki/Proton_(software)) dabar Linux sistemoje galima žaisti dešimtis tūkstančių šiuolaikinių žaidimų. O, ar žinojote, kad [Steam Deck](https://store.steampowered.com/steamdeck/) iš tikrųjų veikia su Arch!

Visi žaidimų diegikliai yra Omarchy meniu (`Super + Space`) skiltyje _Įdiegti > Žaidimai_. Jei kada nors norėsite kurį nors pašalinti, naudokite _Pašalinti > Žaidimai_. Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ir Heroic siūlomi tik x86 kompiuteriuose.

## Steam

Įdiekite [Steam](https://store.steampowered.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > Steam_.

Įdiegę galėsite paleisti Steam paspaudę `Super + Space`.

Atkreipkite dėmesį, kad Steam paleidimas gali užtrukti 10-20 sekundžių ir programa nerodys jokio vaizdinio signalo, kad ji kraunasi.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Įdiekite [Epic Games Launcher](https://launcher.epicgames.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > Epic Games Launcher_. Tai nuosavas Epic Linux paleidiklis, vis dar veikiantis peržiūros režimu, ir jis pats sukonfigūruoja Proton pirmą kartą, kai jo prireikia Windows žaidimui. Žaidimai, kurie remiasi apsauga nuo sukčiavimo, tokie kaip Fortnite, Linux sistemoje dar neveikia.

## RetroArch

Įdiekite [RetroArch](https://www.retroarch.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > RetroArch_. Jame yra visas libretro branduolių rinkinys, taigi palaikomos visos klasikinės sistemos.

RetroArch iš anksto visiškai sukonfigūruotas su gražiu CRT Royale šeideriu, kad retro vaizdas atrodytų tobulai.

Norėdami pradėti:

1. Įkelkite BIOS failus į `~/Games/bios`, o ROM failus į `~/Games/roms`.
2. Paleiskite RetroArch paspaudę `Super + Space` ir įvedę `retro`.
3. Nuskaitykite `~/Games/roms` katalogą ir būsite pasirengę žaisti.

Mėgstamam žaidimui taip pat galite sukurti atskirą įrašą programų paleidiklyje naudodami _Įdiegti > Žaidimai > RetroArch Game Launcher_, kuris leidžia pasirinkti branduolį ir ROM ir per `Super + Space` iškart pereiti į žaidimą.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Įdiekite Xbox Cloud Gaming žiniatinklio programą Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > Xbox Cloud Gaming_. Tai „tik“ šios paslaugos žiniatinklio programa, tačiau ji greitai paleidžiama ir puikiai veikia 1080p raiška.

Jei jau turite Xbox Game Pass, tai patikimas būdas žaisti Fortnite ir kitus žaidimus, kurių negalite paleisti vietoje Linux sistemoje.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Įdiekite debesijos žaidimų paslaugą [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > NVIDIA GeForce NOW_. Kitas puikus būdas žaisti žaidimus, kurių nėra vietoje Linux sistemoje.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Įdiekite Minecraft Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > Minecraft_.

Kaip ir Steam atveju, atkreipkite dėmesį, kad prisijungus ar paleidus programą kito ekrano pasirodymas gali šiek tiek užtrukti, ir laukdami negausite jokio signalo.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox valdikliai

Įdiekite Bluetooth Xbox valdiklių palaikymą Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > Xbox Controllers_. Suporuokite valdiklius per Bluetooth (`Super + Ctrl + B`) ir jie veiks visuose jūsų žaidimuose. Jums to nereikia, jei valdiklį tiesiog prijungiate USB-C kabeliu.

## Moonlight (žaidimų transliavimas iš PC)

Įdiekite [Moonlight klientą](https://github.com/moonlight-stream/moonlight-qt) Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > Moonlight_ ir galėsite transliuoti žaidimus iš Windows PC, kuriame veikia [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jei ir jūsų Omarchy kompiuteris, ir nuotolinis žaidimų PC yra prijungti laidais, patirtis bus neatskiriama nuo žaidimo vietoje. Padidinkite raišką iki natūralios, nustatykite 120Hz atnaujinimo dažnį ir maksimalią bitų spartą — tai geriausias būdas Linux sistemoje žaisti konkurencinius šaudyklių žaidimus, tokius kaip Fortnite.

Omarchy kompiuterį taip pat galite paversti pagrindiniu kompiuteriu paleidę `omarchy install service sunshine`, taip įdiegsite Sunshine ir atversite Moonlight transliavimo prievadus savo LAN ir Tailscale.

## Battle.net

Įdiekite [Battle.net](https://eu.shop.battle.net/en-us) Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > Battle.net_. Taip gausite tokius žaidimus kaip Diablo, Starcraft ir World of Warcraft kaip atskirą diegimą, veikiantį su GE-Proton — nereikės Steam, Lutris ar Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows žaidimai)

Įdiekite [Lutris](https://lutris.net/) Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > Lutris_. Lutris — tai būdas žaisti Windows žaidimus iš tokių parduotuvių kaip EA ir Ubisoft Connect, kurios neturi savo diegiklio, nurodyto aukščiau.

Diegimas yra šiek tiek gremėzdiškas ir kartais atrodo, kad nieko nevyksta — tiesiog būkite kantrūs, programa veikia fone.

## Heroic Launcher

Įdiekite [Heroic Launcher](https://heroicgameslauncher.com/) Omarchy meniu (`Super + Space`) pasirinkdami _Įdiegti > Žaidimai > Heroic Launcher_. Heroic yra atvirojo kodo paleidiklis žaidimams iš GOG ir Amazon Prime Gaming, jis taip pat gali paleisti jūsų Epic Games biblioteką.

Kaip ir Lutris, diegdamas žaidimus jis gali atrodyti lėtas ir gremėzdiškas. Skirkite jam laiko.
