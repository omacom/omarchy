# Pradžia

Omarchy diegiama naudojant ISO. Galite rinktis diegimą į visą diską, kai užimamas visas diskas, arba diegimą į laisvą vietą, kai Omarchy įdiegiama į nepaskirstytą disko vietą — taip galite naudoti dvigubą paleidimą kartu su Windows arba kita operacine sistema (žr. [dvigubo paleidimo diegimas](50-dual-boot-install.md) — atkreipkite dėmesį, kad pirmiausia Windows sistemoje reikės išjungti BitLocker). Bet kuriuo atveju diegimas pagal numatytuosius nustatymus naudoja visišką šifravimą, o pasirinkus viso disko variantą, pasirinktas diskas bus ištrintas, todėl prieš naudodami esamą diską būtinai pasidarykite atsarginę kopiją!

Apple Silicon Mac kompiuteryje diegiama iš macOS, be ISO ar USB atmintinės. Žr. [Omarchy, skirta Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Pirmiausia [atsisiųskite Omarchy ISO](https://omarchy.org/), įrašykite jį į USB atmintinę (Windows sistemoje naudokite [Rufus](https://rufus.ie/), Mac sistemoje — [balenaEtcher](https://etcher.balena.io/), Linux sistemoje — [caligula](https://github.com/ifd3f/caligula)) ir paleiskite kompiuterį iš atmintinės.

_Turite išjungti Secure Boot ir (arba) TPM BIOS nustatymuose. Turite juos išjungti, kad galėtumėte įdiegti Omarchy. Tai Microsoft saugumo schemos, skirtos Windows ir su Microsoft susijusiems Linux platinimams._

Tada atsakykite į konfigūracijos klausimus ir patvirtinkite juos šitaip:

 ![install-config](images/install-config.webp)

Tada pasirinkite diską diegimui ir atsipalaiduokite stebėdami diegimo šou. Greičiausiuose šiuolaikiniuose kompiuteriuose tai gali būti atlikta greičiau nei per minutę, tačiau net ir senesniame kompiuteryje tai neturėtų užtrukti ilgiau nei 5 minutes.

 ![install-done](images/install-done.webp)

Dabar esate pasirengę naudotis Omarchy!

### Naudokite laidinę arba 2.4ghz klaviatūrą!

Visiškas disko šifravimas neleis paleidžiant įvesti slaptažodžio iš Bluetooth klaviatūros. Lygiai taip pat negalite naudoti Bluetooth klaviatūros norėdami įvesti BIOS nustatymus asmeniniame kompiuteryje. Jums reikės klaviatūros, kuri naudoja 2.4ghz adapterį arba laidą (kas bet kuriuo atveju yra daug maloniau dėl delsos!). Man asmeniškai labai patinka [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Diegimas kitam savininkui

Jei rengiate kompiuterį kitam asmeniui — šeimos nariui, naujam darbuotojui, pirkėjui — neturėtumėte atsakinėti į asmeninius klausimus už juos. Pačiame pirmame diegimo programos ekrane (klaviatūros pasirinkimo) paspauskite `Ctrl + C`, ir Omarchy pasiūlys paruošti kompiuterį kitam savininkui. Sistema įdiegiama iš karto, tačiau visa asmeninė sąranka — klaviatūros išdėstymas, vartotojo vardas, slaptažodis — atidedama iki pirmojo kompiuterio paleidimo. Diskas pagal numatytuosius nustatymus vis tiek šifruojamas, o slaptažodis, kurį naujasis savininkas pasirenka pirmojo paleidimo metu, tampa ir šifravimo slaptažodžiu. (Jau naudotą kompiuterį taip pat galima perduoti be pakartotinio diegimo — žr. [kompiuterio atstatymas](48-security.md).)

### Diegimas be priežiūros

ISO taip pat gali įdiegti visiškai savarankiškai — be klaviatūros, be vedlio — kai jo konfigūracija pateikiama antrame diske. Tai būdas naudoti Omarchy kaip bazinį atvaizdą VM ir įrenginių parkams. Žr. [diegimas be priežiūros](51-unattended-installs.md).

### Šifravimas

Omarchy visada diegiama su šifravimu. Tai saugus ir atsakingas pasirinkimas bet kuriam kompiuteriui, kuris gali būti pamestas ar pavogtas. Nenorite, kad kas nors, turintis prieigą prie jūsų aparatinės įrangos, galėtų pasiekti jūsų duomenis!

Kompiuteriui, kuris turi pasileisti, kai nėra nieko, kas įvestų disko slaptažodį, pavyzdžiui, nuotoliniam kompiuteriui arba tokiam, kurį perdavėte agentui, vietoj to įjunkite [prisijungimą be slaptažodžio](48-security.md#passwordless-login).

### Kalba

Omarchy kalba 50 kalbų — tuo pačiu rinkiniu kaip omarchy.org — o numatytoji kalba yra anglų. Norėdami pakeisti, atidarykite Omarchy meniu ir eikite į _Sąranka > Regionas > Kalba_ arba terminale paleiskite `omarchy language <code>` (`omarchy language list` parodo kodus). Meniu, darbalaukis ir paties Omarchy pranešimai iš karto pakeičia kalbą, o kiekviena vėliau atidaryta programa taip pat ją perima. Jau atidarytos programos persijungia jas paleidus iš naujo.

Kad išlaikytumėte kalbą, bet datas, laiką, skaičius, pinigus, vienetus ir popieriaus dydžius rašytumėte taip, kaip priimta kitame regione (pavyzdžiui, anglų kalbą su europietiškomis datomis ir 24 valandų laikrodžiu), pasirinkite regioną skiltyje _Sąranka > Regionas > Formatai_, kur kiekvienas pasirinkimas rodo pavyzdį, arba paleiskite `omarchy region formats <code>` (`omarchy region formats list` parodo kodus). _Tas pats kaip kalba_ grąžina kalbos formatus. Kaip ir kalbos keitimas, tai pasiekia vėliau atidaromas programas.

Omarchy yra dviejų leidimų. Kinijos leidimas turi Omarchy Kinijos veidrodinius serverius ir programas, veikiančias žemyninėje Kinijoje vietoj užblokuotų, su jų sparčiaisiais klavišais; pasaulinis leidimas yra visa kita. Diegimo programa Kinijos leidimą pasirenka pagal žemyninės Kinijos laiko juostą. Norėdami pakeisti, pasirinkite _Kinija_ arba _Pasaulinis_ skiltyje _Sąranka > Regionas > Leidimas_ arba paleiskite `omarchy region set cn` arba `omarchy region set global`. Tai iš karto prideda leidimo programas ir sparčiuosius klavišus bei atnaujina sistemą iš jo veidrodinių serverių; kūrėjo įrankiai, tokie kaip npm, pip ir Go, perims pakeitimą po kito paleidimo iš naujo.

### Pagalba, jei užstrigote

Jei užstrigote, paprastai galite rasti ką nors, kas norės padėti, _#omarchy-help_ kanale [bendruomenės Discord](https://omarchy.org/discord).
