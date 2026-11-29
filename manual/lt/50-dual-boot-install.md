# Diegimas su dviguba įkrova

Galite įdiegti Omarchy į vieną skaidinį greta Windows ar kitų įdiegtų sistemų.

Šis diegimo būdas pagal numatytuosius nustatymus vis tiek naudoja LUKS šifravimą skaidiniui, todėl iš esmės jis niekuo nesiskiria nuo diegimo į visą diską ir tiesiog reikalauja, kad diske būtų laisvos vietos.

## Vietos atlaisvinimas sistemoje Windows

Norėdami įdiegti greta Windows, pradžios meniu įveskite `disk management` ir pasirinkite parinktį **Kurti ir formatuoti standžiojo disko skaidinius**.

 ![dual-boot-1](images/dual-boot-1.webp)

Raskite tinkamą skaidinį, spustelėkite jį dešiniuoju pelės mygtuku ir pasirinkite **Sutraukti tomą**.

![dual-boot-2](images/dual-boot-2.webp)

 Įveskite dydį, kuriuo norite sumažinti tomą. Atminkite, kad tai bus jūsų būsimo Omarchy diegimo dydis, įskaitant įkrovos skaidinį.

 ![dual-boot-3](images/dual-boot-3.webp)

Baigę turėtumėte matyti maždaug tokį vaizdą, kuriame 50GB skiltis šiame pavyzdyje yra vieta, kurioje įdiegsime Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy diegimas

Omarchy diegimo procesas iš esmės yra toks pat kaip įprastai. Pasirinkę diską, gausite parinktį **Diegimas laisvoje vietoje**. Pasirinkite šią parinktį, kad nebūtų ištrintas visas diskas.

 ![dual-boot-5](images/dual-boot-5.webp)

Patikrinkite, ar viskas atrodo gerai, ir palaukite, kol diegimas bus baigtas, kaip įprastai.
 ![dual-boot-6](images/dual-boot-6.webp)

## Kitų įdiegtų sistemų pridėjimas į įkrovos tvarkyklę

Baigę diegti Omarchy pastebėsite, kad dabar numatytoji įkrovos tvarkyklė yra Limine. Su ja taip pat galite pridėti Limine parinktis kitoms įdiegtoms sistemoms, pavyzdžiui, Windows.

Norėdami pridėti kitas operacines sistemas, paleiskite `limine-scan` ir vykdykite nurodymus, kad pridėtumėte norimus įrašus į savo Limine konfigūraciją. Pagal numatytuosius nustatymus įkrovos meniu lieka paslėptas ir po vienos sekundės paleidžia Omarchy. Norėdami pasirinkti Windows ar kitą įrašą, paspauskite bet kurį klavišą, kai tik paleidžiama Limine; kai pasirodys meniu, rodyklių klavišais pasirinkite įrašą ir paspauskite Enter. Jei Omarchy paleidžiama prieš jums paspaudžiant klavišą, paleiskite kompiuterį iš naujo ir bandykite dar kartą.

## Bitlocker

Svarbu atkreipti dėmesį, kad šis diegimo būdas nesuderinamas su Bitlocker, nes jis šifruoja visą diską, o ne tik skaidinį. Jei pamatysite klaidą, nurodančią, kad Bitlocker įjungtas, paleiskite Windows, eikite į **Nustatymai -> Privatumas ir sauga -> Įrenginio šifravimas** ir išjunkite Bitlocker. Disko iššifravimas gali užtrukti.

 ![dual-boot-7](images/dual-boot-7.webp)

## Pakartotinis Windows diegimas

Jei šis kompiuteris buvo pristatytas su Windows, jo produkto raktas saugomas programinėje aparatinėje įrangoje. Paleiskite `omarchy windows key`, kad jį išspausdintumėte, kad galėtumėte vėl suaktyvinti Windows, jei kada nors iš naujo įdiegsite ją šiame kompiuteryje.
