# Darbo pradžia

Omarchy įdiegiama naudojant ISO. Galite rinktis diegimą visame diske, kuris užima visą diską, arba diegimą laisvoje vietoje, kuris įdeda Omarchy į nepaskirtą vietą diske — taip galite paleisti dvi sistemas greta Windows arba kitos OS (žr. [dvigubo paleidimo diegimas](50-dual-boot-install.md) — atminkite, kad pirmiausia Windows reikės išjungti BitLocker). Bet kuriuo atveju diegimas pagal numatytuosius nustatymus naudoja visišką šifravimą, o viso disko parinktis ištrins pasirinktą diską, todėl prieš naudodami esamą diską būtinai pasidarykite atsarginę kopiją!

Apple Silicon Mac kompiuteryje diegiate iš macOS, be ISO ar USB atmintinės. Žr. [Omarchy, skirta Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Pirmiausia [atsisiųskite Omarchy ISO](https://omarchy.org/), įrašykite jį į USB atmintinę (naudokite [Rufus](https://rufus.ie/) sistemoje Windows, [balenaEtcher](https://etcher.balena.io/) sistemoje Mac arba [caligula](https://github.com/ifd3f/caligula) sistemoje Linux) ir paleiskite kompiuterį iš atmintinės.

_BIOS turite išjungti Secure Boot ir (arba) TPM. Turite juos išjungti, kad galėtumėte įdiegti Omarchy. Tai Microsoft saugumo schemos, skirtos Windows ir su Microsoft susijusiems Linux platinimams._

Tada atsakykite į konfigūracijos klausimus ir patvirtinkite juos taip:

 ![install-config](images/install-config.webp)

Tada pasirinkite diską diegimui ir atsipalaiduokite stebėdami diegimo šou. Greičiausiuose šiuolaikiniuose kompiuteriuose tai galima atlikti greičiau nei per minutę, bet net senesniame kompiuteryje tai neturėtų užtrukti ilgiau nei 5 minutes.

 ![install-done](images/install-done.webp)

Dabar esate pasiruošę Omarchy!

### Naudokite laidinę arba 2.4ghz klaviatūrą!

Visiškas disko šifravimas neleis paleidžiant įvesti slaptažodžio iš Bluetooth klaviatūros. Lygiai kaip negalite naudoti Bluetooth klaviatūros, kad įeitumėte į BIOS asmeniniame kompiuteryje. Jums reikės klaviatūros, kuri naudoja 2.4ghz adapterį arba laidą (kas bet kuriuo atveju yra daug geriau dėl delsos!). Man asmeniškai labai patinka [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Diegimas kitam savininkui

Jei rengiate kompiuterį kažkam kitam — šeimos nariui, naujam darbuotojui, pirkėjui — neturėtumėte atsakinėti į asmeninius klausimus jų vardu. Paspauskite `Ctrl + C` pačiame pirmame diegimo programos ekrane (klaviatūros pasirinkimo) ir Omarchy pasiūlys paruošti kompiuterį kitam savininkui. Sistema įdiegiama iš karto, bet visa asmeninė sąranka — klaviatūros išdėstymas, vartotojo vardas, slaptažodis — atidedama iki pirmojo kompiuterio paleidimo. Diskas pagal numatytuosius nustatymus vis tiek šifruojamas, o slaptažodis, kurį naujasis savininkas pasirenka per tą pirmąjį paleidimą, tampa ir šifravimo slaptažodžiu. (Jau naudotą kompiuterį galima perduoti ir be pakartotinio diegimo — žr. [kompiuterio atstatymas](48-security.md).)

### Diegimas be priežiūros

ISO taip pat gali įsidiegti visiškai savarankiškai — be klaviatūros, be vedlio — kai jo konfigūracija pateikiama antrame diske. Taip Omarchy reikėtų naudoti kaip bazinį atvaizdą VM ir kompiuterių parko įrenginiams. Žr. [diegimas be priežiūros](51-unattended-installs.md).

### Šifravimas

Omarchy visada diegiama su šifravimu. Tai saugus ir atsakingas pasirinkimas bet kuriam kompiuteriui, kuris gali būti pamestas ar pavogtas. Nenorite, kad kas nors, turintis prieigą prie jūsų aparatinės įrangos, galėtų pasiekti jūsų duomenis!

Kompiuteriui, kuris turi pasileisti, kai šalia nėra kam įvesti disko slaptažodžio, pavyzdžiui, nuotoliniam kompiuteriui arba tam, kurį perdavėte agentui, vietoj to įjunkite [prisijungimą be slaptažodžio](48-security.md#passwordless-login).

### Kalba

Omarchy kalba 50 kalbų — tuo pačiu rinkiniu kaip omarchy.org — o anglų kalba yra numatytoji. Norėdami pakeisti, atidarykite Omarchy meniu ir eikite į _Setup > Region > Language_ arba terminale paleiskite `omarchy language <code>` (`omarchy language list` rodo kodus). Meniu, darbalaukis ir paties Omarchy pranešimai iš karto pakeičia kalbą, o kiekviena po to atidaryta programa taip pat ją perima. Jau atidarytos programos persijungia, kai jas paleidžiate iš naujo.

Norėdami palikti kalbą, bet datas, laiką, skaičius, pinigus, vienetus ir popieriaus formatus rašyti taip, kaip tai daroma kitame regione (pavyzdžiui, anglų kalba su europietiškomis datomis ir 24 valandų laikrodžiu), pasirinkite regioną skiltyje _Setup > Region > Formats_, kur kiekvienas pasirinkimas rodo pavyzdį, arba paleiskite `omarchy region formats <code>` (`omarchy region formats list` rodo kodus). _Same as language_ grąžina kalbai būdingus formatus. Kaip ir kalbos keitimas, tai pasiekia programas, kurias atidarysite po to.

Omarchy yra dviejų leidimų. Kinijos leidimas turi Omarchy Kinijos veidrodinius serverius ir programas, veikiančias žemyninėje Kinijoje vietoj užblokuotų, su jų sparčiaisiais klavišais; pasaulinis leidimas yra visa kita. Diegimo programa Kinijos leidimą parenka pagal žemyninės Kinijos laiko juostą. Norėdami pakeisti, pasirinkite _China_ arba _Global_ skiltyje _Setup > Region > Edition_ arba paleiskite `omarchy region set cn` arba `omarchy region set global`. Tai iš karto prideda leidimo programas ir sparčiuosius klavišus bei atnaujina sistemą iš jo veidrodinių serverių; kūrėjų įrankiai, tokie kaip npm, pip ir Go, paseks po kito paleidimo iš naujo. ARM kompiuteriuose sistemos paketai ir toliau gaunami iš pasaulinių veidrodinių serverių, nes Kinijos serveriuose kol kas yra tik x86 paketai.

### Pagalba, jei įstrigote

Jei įstrigsite, paprastai galite rasti ką nors, kas norės padėti, kanale _#omarchy-help_ [bendruomenės Discord](https://omarchy.org/discord).
