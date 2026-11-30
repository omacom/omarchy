# Darbo pradžia

Omarchy diegiama naudojant ISO. Galite rinktis viso disko diegimą, kuris užima visą diską, arba laisvos vietos diegimą, kuris įdeda Omarchy į nepaskirstytą disko vietą — taip greta Windows ar kitos OS paleidžiate dvi sistemas (žr. [dvigubos įkrovos diegimą](50-dual-boot-install.md) — atminkite, kad Windows sistemoje pirmiausia reikės išjungti BitLocker). Bet kuriuo atveju diegiant pagal numatytuosius nustatymus naudojamas visiškas šifravimas, o viso disko parinktis ištrins pasirinktą diską, todėl prieš naudodami esamą diską būtinai pasidarykite atsarginę kopiją!

Apple Silicon Mac kompiuteryje diegiate iš macOS, be ISO ar USB atmintinės. Žr. [Omarchy, skirtą Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Pirmiausia atsisiųskite Omarchy ISO](https://omarchy.org/), įrašykite jį į USB atmintinę (Windows sistemoje naudokite [Rufus](https://rufus.ie/), Mac kompiuteryje — [balenaEtcher](https://etcher.balena.io/), o Linux sistemoje — [caligula](https://github.com/ifd3f/caligula)) ir paleiskite kompiuterį iš atmintinės.

_BIOS nustatymuose privalote išjungti Secure Boot ir (arba) TPM. Turite juos išjungti, kad galėtumėte įdiegti Omarchy. Tai Microsoft saugumo schemos, skirtos Windows ir su Microsoft susijusioms Linux distribucijoms._

Tada atsakykite į konfigūracijos klausimus ir patvirtinkite juos taip:

 ![install-config](images/install-config.webp)

Tada pasirinkite diegimo diską, atsiloškite ir stebėkite diegimo šou. Greičiausiuose šiuolaikiniuose kompiuteriuose tai gali būti atlikta greičiau nei per minutę, bet net senesniame kompiuteryje neturėtų užtrukti ilgiau nei 5 minutes.

 ![install-done](images/install-done.webp)

Dabar esate pasiruošę Omarchy!

### Naudokite laidinę arba 2.4ghz klaviatūrą!

Viso disko šifravimas neleis paleidimo metu įvesti slaptažodžio iš Bluetooth klaviatūros. Lygiai taip pat negalite naudoti Bluetooth klaviatūros, kad įeitumėte į BIOS PC kompiuteryje. Jums reikės klaviatūros, kuri naudoja 2.4ghz raktą arba laidą (o tai bet kuriuo atveju kur kas geriau dėl vėlinimo!). Man asmeniškai labai patinka [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Diegimas kitam savininkui

Jei rengiate kompiuterį kitam žmogui — šeimos nariui, naujam darbuotojui, pirkėjui — neturėtumėte jų vardu atsakinėti į asmeninius klausimus. Pačiame pirmame diegimo programos ekrane (klaviatūros pasirinkimo) paspauskite `Ctrl + C` ir Omarchy vietoj to pasiūlys paruošti kompiuterį kitam savininkui. Sistema įdiegiama iš karto, bet visa asmeninė sąranka — klaviatūros išdėstymas, naudotojo vardas, slaptažodis — atidedama iki pirmojo kompiuterio paleidimo. Diskas pagal numatytuosius nustatymus vis tiek šifruojamas, o slaptažodis, kurį naujasis savininkas pasirenka per tą pirmąjį paleidimą, tampa ir šifravimo slaptažodžiu. (Kompiuterį, kurį jau naudojote, taip pat galima perduoti neįdiegiant iš naujo — žr. [kompiuterio atstatymą](48-security.md).)

### Diegimas be priežiūros

ISO taip pat gali įsidiegti visiškai savarankiškai — be klaviatūros, be vedlio — kai jo konfigūracija jam perduodama antrame diske. Taip Omarchy reikėtų traktuoti kaip bazinį atvaizdą VM ir kompiuterių parko mašinoms. Žr. [diegimą be priežiūros](51-unattended-installs.md).

### Šifravimas

Omarchy visada diegiama su šifravimu. Tai saugus ir atsakingas pasirinkimas bet kuriam kompiuteriui, kuris gali būti pamestas ar pavogtas. Nenorite, kad kas nors, gavęs prieigą prie jūsų aparatinės įrangos, galėtų pasiekti jūsų duomenis!

Kompiuteriui, kuris turi įsijungti niekam neįvedant disko slaptažodžio, pavyzdžiui, nuotoliniam kompiuteriui arba tam, kurį perdavėte agentui, vietoj to įjunkite [prisijungimą be slaptažodžio](48-security.md#passwordless-login).

### Kalba

Omarchy kalba 50 kalbų — tas pats rinkinys kaip omarchy.org — o numatytoji kalba yra anglų. Norėdami ją pakeisti, atidarykite Omarchy meniu ir eikite į _Sąranka > Regionas > Kalba_ arba terminale paleiskite `omarchy language <code>` (`omarchy language list` parodo kodus). Meniu, darbalaukis ir paties Omarchy pranešimai kalbą pakeičia iš karto, o kiekviena po to atidaryta programa taip pat paseks paskui. Jau atidarytos programos persijungs, kai jas paleisite iš naujo.

Jei norite išsaugoti kalbą, bet datas, laikus, skaičius, pinigus, vienetus ir popieriaus formatus rašyti taip, kaip įprasta kitame regione (tarkime, anglų kalbą su europietiškomis datomis ir 24 valandų laikrodžiu), pasirinkite regioną skiltyje _Sąranka > Regionas > Formatai_, kur prie kiekvieno pasirinkimo rodomas pavyzdys, arba paleiskite `omarchy region formats <code>` (`omarchy region formats list` parodo kodus). _Tas pats kaip kalba_ grąžina pačios kalbos formatus. Kaip ir keičiant kalbą, tai paveikia programas, kurias atidarote po to.

Omarchy turi du leidimus. Kinijos leidime yra Omarchy Kinijos veidrodiniai serveriai ir programos, veikiančios žemyninėje Kinijoje, vietoj užblokuotų programų, su jų sparčiaisiais klavišais; pasaulinis leidimas yra visa kita. Diegimo programa Kinijos leidimą parenka pagal žemyninės Kinijos laiko juostą. Norėdami perjungti, skiltyje _Sąranka > Regionas > Leidimas_ pasirinkite _Kinija_ arba _Pasaulinis_ arba paleiskite `omarchy region set cn` arba `omarchy region set global`. Tai iš karto prideda leidimo programas ir sparčiuosius klavišus bei atnaujina sistemą iš jo veidrodinių serverių; kūrėjų įrankiai, tokie kaip npm, pip ir Go, paseks po kito jūsų paleidimo iš naujo. Apple Silicon įrenginiuose Asahi paketai vis tiek gaunami iš GitHub, todėl norint ten atnaujinti, GitHub turi būti pasiekiamas.

### Pagalba, jei užstrigote

Jei užstrigsite, paprastai rasite ką nors, kas norės padėti, _#omarchy-help_ kanale [bendruomenės Discord](https://omarchy.org/discord).
