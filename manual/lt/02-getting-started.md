# Pradžia

Omarchy įdiegiama naudojant ISO. Galite rinktis tarp viso disko diegimo, kuris perima visą diską, arba laisvos vietos diegimo, kuris įdeda Omarchy į nepaskirstytą disko vietą — taip dvigubai paleidžiate kartu su Windows ar kita OS (žr. [dvigubo paleidimo diegimą](50-dual-boot-install.md) — atminkite, kad pirmiausia Windows reikės išjungti BitLocker). Bet kuriuo atveju diegimas pagal numatytuosius nustatymus naudoja visišką šifravimą, o viso disko parinktis ištrins pasirinktą diską, todėl prieš naudodami esamą diską būtinai pasidarykite atsarginę kopiją!

Apple Silicon Mac kompiuteryje diegiate iš macOS, be ISO ar USB atmintinės. Žr. [Omarchy, skirtą Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Pirmiausia [atsisiųskite Omarchy ISO](https://omarchy.org/), įrašykite jį į USB atmintinę (naudokite [Rufus](https://rufus.ie/) Windows, [balenaEtcher](https://etcher.balena.io/) Mac arba [caligula](https://github.com/ifd3f/caligula) Linux) ir paleiskite iš atmintinės.

_BIOS turite išjungti Secure Boot ir (arba) TPM. Turite juos išjungti, kad galėtumėte įdiegti Omarchy. Tai Microsoft saugumo schemos, skirtos Windows ir su Microsoft susijusiems Linux platinimams._

Tada atsakykite į konfigūracijos klausimus ir patvirtinkite juos taip:

 ![install-config](images/install-config.webp)

Tada pasirinkite diegimo diską, atsiloškite ir stebėkite diegimo šou. Greičiausiuose šiuolaikiniuose kompiuteriuose tai galima padaryti per mažiau nei minutę, bet net senesniame kompiuteryje tai neturėtų užtrukti ilgiau nei 5 minutes.

 ![install-done](images/install-done.webp)

Dabar esate pasiruošę Omarchy!

### Naudokite laidinę arba 2.4ghz klaviatūrą!

Visiškas disko šifravimas neleis paleidžiant įvesti slaptažodžio iš Bluetooth klaviatūros. Lygiai taip pat, kaip negalite naudoti Bluetooth klaviatūros BIOS įvesti asmeniniame kompiuteryje. Jums reikės klaviatūros, kuri naudoja 2.4ghz adapterį arba laidą (kas bet kuriuo atveju yra daug maloniau dėl delsos!). Man asmeniškai labai patinka [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Diegimas kitam savininkui

Jei ruošiate kompiuterį kitam žmogui — šeimos nariui, naujam darbuotojui, pirkėjui — neturėtumėte atsakinėti į asmeninius klausimus jų vardu. Pačiame pirmame diegimo programos ekrane (klaviatūros pasirinkime) paspauskite `Ctrl + C`, ir Omarchy pasiūlys paruošti kompiuterį kitam savininkui. Sistema įdiegiama iš karto, bet visa asmeninė sąranka — klaviatūros išdėstymas, vartotojo vardas, slaptažodis — atidedama iki pirmojo kompiuterio paleidimo. Diskas vis tiek yra užšifruotas, o slaptažodis, kurį naujasis savininkas pasirenka per tą pirmąjį paleidimą, tampa ir šifravimo slaptažodžiu. (Jau naudotą kompiuterį taip pat galima perduoti be pakartotinio diegimo — žr. [kompiuterio atstatymą](48-security.md).)

### Diegimai be priežiūros

ISO taip pat gali įsidiegti visiškai savarankiškai — be klaviatūros, be vedlio — kai jo konfigūracija pateikiama antrame diske. Taip Omarchy reikėtų laikyti baziniu atvaizdu VM ir kompiuterių parkams. Žr. [diegimus be priežiūros](51-unattended-installs.md).

### Šifravimas

Omarchy visada įdiegiama su šifravimu. Tai saugus, atsakingas pasirinkimas bet kuriam kompiuteriui, kuris gali būti pamestas ar pavogtas. Nenorite, kad kas nors, turintis prieigą prie jūsų aparatinės įrangos, galėtų pasiekti jūsų duomenis!

Kompiuteriui, kuris turi paleistis, kai nieko nėra šalia įvesti disko slaptažodžio, pavyzdžiui, nuotoliniam kompiuteriui ar tam, kurį perdavėte agentui, vietoj to įjunkite [prisijungimą be slaptažodžio](48-security.md#passwordless-login).

### Kalba

Omarchy kalba 50 kalbų — tuo pačiu rinkiniu kaip omarchy.org — o anglų kalba yra numatytoji. Norėdami pakeisti, atidarykite Omarchy meniu ir eikite į _Sąranka > Regionas > Kalba_ arba terminale paleiskite `omarchy language <code>` (`omarchy language list` rodo kodus). Meniu, darbalaukis ir paties Omarchy pranešimai iš karto pakeičia kalbą, o kiekviena po to atidaryta programa taip pat seka paskui. Jau atidarytos programos persijungia, kai jas paleidžiate iš naujo.

Norėdami išlaikyti kalbą, bet rašyti datas, laikus, skaičius, pinigus, vienetus ir popieriaus dydžius taip, kaip tai daro kitas regionas (pavyzdžiui, anglų kalbą su europietiškomis datomis ir 24 valandų laikrodžiu), pasirinkite regioną skiltyje _Sąranka > Regionas > Formatai_, kur kiekvienas pasirinkimas rodo pavyzdį, arba paleiskite `omarchy region formats <code>` (`omarchy region formats list` rodo kodus). _Kaip kalba_ grąžina kalbos formatus. Kaip ir kalbos keitimas, tai pasiekia programas, kurias atidarote po to.

Omarchy yra dviejų leidimų. Kinijos leidimas turi Omarchy Kinijos veidrodžius ir programas, veikiančias žemyninėje Kinijoje vietoj užblokuotų, su jų sparčiaisiais klavišais; pasaulinis leidimas yra visa kita. Diegimo programa Kinijos leidimą pasirenka pagal žemyninės Kinijos laiko juostą. Norėdami pakeisti, pasirinkite _Kinija_ arba _Pasaulinis_ skiltyje _Sąranka > Regionas > Leidimas_ arba paleiskite `omarchy region set cn` arba `omarchy region set global`. Tai iš karto prideda leidimo programas ir sparčiuosius klavišus ir atnaujina sistemą iš jo veidrodžių; kūrėjo įrankiai, tokie kaip npm, pip ir Go, seka po kito paleidimo iš naujo.

### Pagalba, jei užstrigsite

Jei užstrigsite, paprastai galite rasti ką nors, norintį padėti, _#omarchy-help_ kanale [bendruomenės Discord](https://omarchy.org/discord).
