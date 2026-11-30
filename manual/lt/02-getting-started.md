# Darbo pradžia

Omarchy diegiama naudojant ISO. Galite rinktis diegimą visame diske, kuris užima visą diską, arba diegimą laisvoje vietoje, kuris Omarchy įdeda į nepaskirstytą disko vietą — taip paleidžiate dvigubą įkrovą kartu su Windows ar kita OS (žr. [dvigubos įkrovos diegimas](50-dual-boot-install.md) — atminkite, kad pirmiausia Windows reikės išjungti BitLocker). Bet kuriuo atveju diegimas pagal numatytuosius nustatymus naudoja visišką šifravimą, o viso disko parinktis ištrins pasirinktą diską, todėl prieš naudodami esamą diską būtinai pasidarykite atsarginę kopiją!

Apple Silicon Mac kompiuteryje diegiate iš macOS, be ISO ar USB atmintinės. Žr. [Omarchy, skirtą Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Pirmiausia [atsisiųskite Omarchy ISO](https://omarchy.org/), įrašykite jį į USB atmintinę (naudokite [Rufus](https://rufus.ie/) Windows, [balenaEtcher](https://etcher.balena.io/) Mac arba [caligula](https://github.com/ifd3f/caligula) Linux) ir paleiskite kompiuterį iš atmintinės.

_BIOS turite išjungti Secure Boot ir (arba) TPM. Turite juos išjungti, kad galėtumėte įdiegti Omarchy. Tai Microsoft saugumo schemos, skirtos Windows ir su Microsoft susijusioms Linux distribucijoms._

Tada atsakykite į konfigūravimo klausimus ir patvirtinkite juos taip:

 ![install-config](images/install-config.webp)

Tada pasirinkite diegimo diską, atsiloškite ir stebėkite diegimo šou. Greičiausiuose šiuolaikiniuose kompiuteriuose tai galima atlikti greičiau nei per minutę, bet net senesniame kompiuteryje tai neturėtų užtrukti ilgiau nei 5 minutes.

 ![install-done](images/install-done.webp)

Dabar esate pasiruošę Omarchy!

### Naudokite laidinę arba 2.4ghz klaviatūrą!

Viso disko šifravimas neleis paleidimo metu įvesti slaptažodžio Bluetooth klaviatūra. Lygiai taip pat, kaip negalite naudoti Bluetooth klaviatūros norėdami įeiti į BIOS asmeniniame kompiuteryje. Jums reikės klaviatūros, kuri naudoja 2.4ghz adapterį arba laidą (o tai bet kuriuo atveju daug maloniau dėl delsos!). Man asmeniškai labai patinka [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Diegimas kitam savininkui

Jei ruošiate kompiuterį kam nors kitam — šeimos nariui, naujam darbuotojui, pirkėjui — neturėtumėte atsakinėti į asmeninius klausimus jų vardu. Pačiame pirmame diegimo programos ekrane (klaviatūros pasirinkimo) paspauskite `Ctrl + C`, ir Omarchy pasiūlys paruošti kompiuterį kitam savininkui. Sistema įdiegiama iš karto, bet visa asmeninė sąranka — klaviatūros išdėstymas, naudotojo vardas, slaptažodis — atidedama iki pirmojo kompiuterio paleidimo. Diskas vis tiek pagal numatytuosius nustatymus šifruojamas, o slaptažodis, kurį naujasis savininkas pasirenka per tą pirmąjį paleidimą, tampa ir šifravimo slaptažodžiu. (Jau naudotą kompiuterį taip pat galima perduoti be pakartotinio diegimo — žr. [kompiuterio atstatymas](48-security.md).)

### Diegimas be priežiūros

ISO taip pat gali įdiegti visiškai savarankiškai — be klaviatūros, be vedlio — kai jam konfigūracija pateikiama antrame diske. Taip Omarchy galima naudoti kaip bazinį atvaizdą VM ir kompiuterių parkui. Žr. [diegimas be priežiūros](51-unattended-installs.md).

### Šifravimas

Omarchy visada diegiama su šifravimu. Tai saugus, atsakingas pasirinkimas bet kuriam kompiuteriui, kuris gali būti pamestas ar pavogtas. Nenorite, kad kas nors, turintis prieigą prie jūsų aparatinės įrangos, galėtų pasiekti jūsų duomenis!

Kompiuteriui, kuris turi pasileisti, kai nėra nieko, kas įvestų disko slaptažodį, pavyzdžiui, nuotoliniam kompiuteriui arba tam, kurį perdavėte agentui, vietoj to įjunkite [prisijungimą be slaptažodžio](48-security.md#passwordless-login).

### Kalba

Omarchy kalba 50 kalbų — tuo pačiu rinkiniu kaip omarchy.org — o anglų kalba yra numatytoji. Norėdami pakeisti, atidarykite Omarchy meniu ir eikite į _Setup > Region > Language_ arba terminale paleiskite `omarchy language <code>` (`omarchy language list` rodo kodus). Meniu, darbalaukis ir paties Omarchy pranešimai iš karto pakeičia kalbą, o kiekviena vėliau atidaroma programa taip pat seka paskui. Jau atidarytos programos persijungia, kai jas paleidžiate iš naujo.

Norėdami išlaikyti kalbą, bet datas, laikus, skaičius, pinigus, vienetus ir popieriaus dydžius rašyti taip, kaip tai daroma kitame regione (pavyzdžiui, anglų kalba su europietiškomis datomis ir 24 valandų laikrodžiu), pasirinkite regioną dalyje _Setup > Region > Formats_, kur prie kiekvieno pasirinkimo rodomas pavyzdys, arba paleiskite `omarchy region formats <code>` (`omarchy region formats list` rodo kodus). _Same as language_ grąžina kalbos formatus. Kaip ir kalbos keitimas, tai pasiekia programas, kurias atidarote vėliau.

### Pagalba, jei užstrigote

Jei užstrigsite, paprastai rasite ką nors norinčio padėti _#omarchy-help_ kanale [bendruomenės Discord](https://omarchy.org/discord).
