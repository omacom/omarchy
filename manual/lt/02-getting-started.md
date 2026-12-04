# Darbo pradžia

Omarchy įdiegiama naudojant ISO. Galite rinktis tarp viso disko įdiegimo, kuris užima visą diską, arba įdiegimo į laisvą vietą, kuris įdeda Omarchy į nepaskirstytą disko vietą — taip galite dvigubai paleisti kartu su Windows arba kita OS (žr. [dvigubo paleidimo įdiegimas](50-dual-boot-install.md) — atminkite, kad pirmiausia Windows reikės išjungti BitLocker). Bet kuriuo atveju įdiegimas pagal numatytuosius nustatymus naudoja visą šifravimą, o viso disko parinktis ištrins pasirinktą diską, todėl prieš naudodami jau naudojamą diską būtinai pasidarykite atsarginę kopiją!

Apple Silicon Mac kompiuteryje vietoj to diegiate iš macOS, be ISO ar USB atmintinės. Žr. [Omarchy, skirtą Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Pirmiausia [atsisiųskite Omarchy ISO](https://omarchy.org/), įrašykite jį į USB atmintinę (naudokite [Rufus](https://rufus.ie/) Windows, [balenaEtcher](https://etcher.balena.io/) Mac arba [caligula](https://github.com/ifd3f/caligula) Linux) ir paleiskite kompiuterį iš atmintinės.

Prieš paleisdami kompiuterį iš USB atmintinės, UEFI nustatymuose išjunkite **Secure Boot**, bet palikite **TPM 2.0** įjungtą. [Nustatyti Secure Boot](48-security.md#secure-boot) galėsite, kai Omarchy bus įdiegta.

Tada atsakykite į konfigūracijos klausimus ir patvirtinkite juos taip:

 ![install-config](images/install-config.webp)

Tada pasirinkite diską įdiegimui ir atsiloškite stebėdami įdiegimo šou. Greičiausiuose šiuolaikiniuose kompiuteriuose tai gali būti padaryta per mažiau nei minutę, bet net senesniame kompiuteryje neturėtų užtrukti ilgiau nei 5 minutes.

 ![install-done](images/install-done.webp)

Dabar esate pasiruošę Omarchy!

### Naudokite laidinę arba 2.4ghz klaviatūrą!

Viso disko šifravimas neleis paleidžiant įvesti slaptažodžio iš Bluetooth klaviatūros. Lygiai taip pat, kaip negalite naudoti Bluetooth klaviatūros įeidami į PC BIOS. Jums reikės klaviatūros, kuri naudoja 2.4ghz adapterį arba laidą (kas bet kuriuo atveju daug maloniau dėl delsos!). Man asmeniškai labai patinka [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Diegimas kitam savininkui

Jei ruošiate kompiuterį kitam žmogui — šeimos nariui, naujam darbuotojui, pirkėjui — neturėtumėte atsakinėti į asmeninius klausimus už juos. Pačiame pirmame diegimo programos ekrane (klaviatūros pasirinkime) paspauskite `Ctrl + C`, ir Omarchy vietoj to pasiūlys paruošti kompiuterį kitam savininkui. Sistema įdiegiama iš karto, tačiau visa asmeninė sąranka — klaviatūros išdėstymas, vartotojo vardas, slaptažodis — atidedama, kol kompiuteris bus paleistas pirmą kartą. Diskas vis tiek yra užšifruotas, o slaptažodis, kurį naujasis savininkas pasirenka per tą pirmąjį paleidimą, tampa ir šifravimo slaptažodžiu. (Kompiuterį, kurį jau naudojote, taip pat galima perduoti be pakartotinio diegimo — žr. [kompiuterio atstatymas](48-security.md).)

### Diegimas be priežiūros

ISO taip pat gali įsidiegti visiškai savarankiškai — be klaviatūros, be vedlio — kai jo konfigūracija pateikiama antrame diske. Taip Omarchy galima naudoti kaip bazinį atvaizdą VM ir įrenginių parkams. Žr. [diegimas be priežiūros](51-unattended-installs.md).

### Šifravimas

Omarchy visada įdiegiama su šifravimu. Tai saugus ir atsakingas pasirinkimas bet kuriam kompiuteriui, kuris gali būti pamestas ar pavogtas. Juk nenorite, kad kas nors, gavęs prieigą prie jūsų aparatinės įrangos, galėtų pasiekti jūsų duomenis!

Kompiuteriui, kuris turi paleistis, kai nėra kam įvesti disko slaptažodžio, pavyzdžiui, nuotoliniam kompiuteriui arba tam, kurį perdavėte agentui, vietoj to įjunkite [prisijungimą be slaptažodžio](48-security.md#passwordless-login).

### Kalba

Omarchy kalba 50 kalbų — tas pats rinkinys kaip omarchy.org — o numatytoji kalba yra anglų. Norėdami ją pakeisti, atidarykite Omarchy meniu ir eikite į _Sąranka > Regionas > Kalba_ arba terminale paleiskite `omarchy language <code>` (`omarchy language list` rodo kodus). Meniu, darbalaukis ir patys Omarchy pranešimai kalbą pakeičia iš karto, o kiekviena po to atidaryta programa taip pat seka paskui. Jau atidarytos programos persijungia, kai jas paleidžiate iš naujo.

Norėdami palikti kalbą, bet datas, laiką, skaičius, pinigus, vienetus ir popieriaus formatus rašyti taip, kaip tai daroma kitame regione (tarkime, anglų kalba su europietiškomis datomis ir 24 valandų laikrodžiu), pasirinkite regioną skiltyje _Sąranka > Regionas > Formatai_, kur prie kiekvieno pasirinkimo rodomas pavyzdys, arba paleiskite `omarchy region formats <code>` (`omarchy region formats list` rodo kodus). _Kaip kalba_ grąžina kalbos numatytuosius formatus. Kaip ir kalbos keitimas, tai pasiekia programas, kurias atidarote po to.

Omarchy turi dvi laidas. Kinijos laida turi Omarchy Kinijos veidrodinius serverius ir programas, veikiančias žemyninėje Kinijoje vietoj užblokuotų, su jų sparčiaisiais klavišais; pasaulinė laida yra visa kita. Diegimo programa Kinijos laidą pasirenka pagal žemyninės Kinijos laiko juostą. Norėdami perjungti, pasirinkite _Kinija_ arba _Pasaulinė_ skiltyje _Sąranka > Regionas > Laida_ arba paleiskite `omarchy region set cn` arba `omarchy region set global`. Tai iš karto prideda laidos programas ir sparčiuosius klavišus bei atnaujina sistemą iš jos veidrodinių serverių; kūrėjų įrankiai, tokie kaip npm, pip ir Go, paseks po kito paleidimo iš naujo.

### Pagalba, jei užstrigote

Jei užstrigsite, paprastai rasite ką nors, kas nori padėti, _#omarchy-help_ kanale [bendruomenės Discord](https://omarchy.org/discord).
