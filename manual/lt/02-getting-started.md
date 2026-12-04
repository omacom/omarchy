# Pradžia

Omarchy įdiegiama iš ISO. Galite rinktis diegimą į visą diską, kai užimamas visas diskas, arba diegimą į laisvą vietą, kai Omarchy įdiegiama į nepaskirstytą disko vietą — taip galite turėti dvigubą įkrovą kartu su Windows ar kita OS (žr. [dvigubos įkrovos diegimas](50-dual-boot-install.md) — atkreipkite dėmesį, kad Windows sistemoje pirmiausia reikės išjungti BitLocker). Bet kuriuo atveju diegimas visada visiškai užšifruojamas, o pasirinkus viso disko variantą pasirinktas diskas bus ištrintas, todėl prieš naudodami esamą diską būtinai pasidarykite atsarginę kopiją!

Apple Silicon Mac kompiuteryje diegiama iš macOS, be ISO ar USB atmintinės. Žr. [Omarchy, skirta Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Pirmiausia atsisiųskite [Omarchy ISO](https://omarchy.org/), įrašykite jį į USB atmintinę (Windows sistemoje naudokite [Rufus](https://rufus.ie/), Mac — [balenaEtcher](https://etcher.balena.io/), o Linux — [caligula](https://github.com/ifd3f/caligula)) ir paleiskite kompiuterį iš atmintinės.

Yra trys ISO atvaizdai, todėl rinkitės tinkamą savo kompiuteriui:

- **x86** — PC su Intel arba AMD procesoriumi.
- **ARM** — NVIDIA DGX Spark, ASUS ir Dell RTX Spark nešiojamiesiems kompiuteriams bei Raspberry Pi 4.
- **Snapdragon** — nešiojamiesiems kompiuteriams su Qualcomm Snapdragon procesoriumi.

Žemyninėje Kinijoje vietoj to atsisiųskite Kinijos leidimo ISO atvaizdus iš [omarchy.cn](https://omarchy.cn/).

Omarchy palaiko Secure Boot, ir jį [sukonfigūruosite](48-security.md#secure-boot), kai Omarchy bus įdiegta. Pati USB atmintinė su įjungta šia funkcija dar paleisti negali, todėl prieš paleisdami iš atmintinės UEFI nustatymuose išjunkite **Secure Boot**, bet **TPM 2.0** palikite įjungtą.

Dar nepasiruošę diegti? Diegimo programos pasveikinimo ekrane paspauskite `Space` ir išbandykite visą Omarchy darbalaukį neliesdami savo diskų. Jūsų kompiuterio aparatinė įranga ir tvarkyklės bus paruoštos seansui, todėl galėsite iš tikrųjų išbandyti Wi-Fi, garsą, temas ir programas.

Tada atsakykite į konfigūracijos klausimus ir patvirtinkite juos taip:

 ![install-config](images/install-config.webp)

Tada pasirinkite diegimo diską, atsiloškite ir stebėkite diegimo šou. Greičiausiuose šiuolaikiniuose kompiuteriuose tai gali užtrukti mažiau nei minutę, bet net senesniame kompiuteryje neturėtų užtrukti ilgiau nei 5 minutes.

 ![install-done](images/install-done.webp)

Dabar esate pasiruošę Omarchy!

### Naudokite laidinę arba 2.4ghz klaviatūrą!

Viso disko šifravimas neleis paleidžiant įvesti slaptažodžio iš Bluetooth klaviatūros. Lygiai taip pat negalite naudoti Bluetooth klaviatūros BIOS slaptažodžiui PC kompiuteryje įvesti. Jums reikės klaviatūros, kuri naudoja 2.4ghz raktą arba laidą (o tai bet kuriuo atveju daug maloniau dėl vėlavimo!). Aš asmeniškai dievinu [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Diegimas kitam savininkui

Jei ruošiate kompiuterį kitam žmogui — šeimos nariui, naujam darbuotojui, pirkėjui — neturėtumėte už jį atsakinėti į asmeninius klausimus. Pačiame pirmame diegimo programos ekrane (klaviatūros pasirinkimo) paspauskite `Ctrl + C`, ir Omarchy pasiūlys vietoj to paruošti kompiuterį kitam savininkui. Sistema įdiegiama iš karto, bet visa asmeninė sąranka — klaviatūros išdėstymas, vartotojo vardas, slaptažodis — atidedama iki pirmojo kompiuterio paleidimo. Diskas vis tiek užšifruojamas, o slaptažodis, kurį naujasis savininkas pasirenka per tą pirmąjį paleidimą, tampa ir šifravimo slaptažodžiu. (Kompiuterį, kurį jau naudojote, taip pat galima perduoti neįdiegiant iš naujo — žr. [kompiuterio nustatymas iš naujo](48-security.md).)

### Diegimas be priežiūros

ISO taip pat gali įsidiegti visiškai savarankiškai — be klaviatūros, be vedlio — kai jo konfigūracija pateikiama antrame diske. Taip Omarchy galima naudoti kaip pagrindinį atvaizdą VM ir kompiuterių parko įrenginiams. Žr. [diegimas be priežiūros](51-unattended-installs.md).

### Šifravimas

Omarchy visada diegiama su šifravimu. Tai saugus ir atsakingas pasirinkimas bet kuriam kompiuteriui, kuris gali būti pamestas ar pavogtas. Nenorite, kad kas nors, gavęs prieigą prie jūsų aparatinės įrangos, galėtų pasiekti jūsų duomenis!

Kompiuteriui, kuris turi paleistis, kai nieko nėra šalia įvesti disko slaptažodžio, pavyzdžiui, nuotoliniam kompiuteriui ar tokiam, kurį perdavėte agentui, vietoj to įjunkite [prisijungimą be slaptažodžio](48-security.md#passwordless-login).

### Kalba

Omarchy kalba 50 kalbų — tuo pačiu rinkiniu kaip omarchy.org — o numatytoji kalba yra anglų. Norėdami perjungti, atidarykite Omarchy meniu ir eikite į _Setup > Region > Language_ arba terminale paleiskite `omarchy language <code>` (`omarchy language list` parodo kodus). Meniu, darbalaukis ir paties Omarchy pranešimai kalbą pakeičia iš karto, o kiekviena vėliau atidaryta programa taip pat paseks paskui. Jau atidarytos programos persijungs, kai jas paleisite iš naujo.

Norėdami palikti kalbą, bet datas, laikus, skaičius, pinigus, vienetus ir popieriaus formatus rašyti taip, kaip priimta kitame regione (pavyzdžiui, anglų kalbą su europietiškomis datomis ir 24 valandų laikrodžiu), pasirinkite regioną skiltyje _Setup > Region > Formats_, kur prie kiekvieno pasirinkimo rodomas pavyzdys, arba paleiskite `omarchy region formats <code>` (`omarchy region formats list` parodo kodus). _Same as language_ grąžina kalbai būdingus formatus. Kaip ir pakeitus kalbą, tai pasiekia programas, kurias atidarote vėliau.

Omarchy turi du leidimus. Kinijos leidime yra Omarchy Kinijos veidrodiniai serveriai ir programos, veikiančios žemyninėje Kinijoje vietoj užblokuotų, su jų sparčiaisiais klavišais; pasaulinis leidimas yra visa kita. Diegimo programa Kinijos leidimą parenka pagal žemyninės Kinijos laiko juostą. Norėdami perjungti, skiltyje _Setup > Region > Edition_ pasirinkite _China_ arba _Global_, arba paleiskite `omarchy region set cn` arba `omarchy region set global`. Leidimo programos ir spartieji klavišai pridedami, o sistema iš karto atnaujinama iš jo veidrodinių serverių; kūrėjo įrankiai, tokie kaip npm, pip ir Go, paseks po kito paleidimo iš naujo.

### Pagalba, jei užstrigote

Jei užstrigsite, _#omarchy-help_ kanale [bendruomenės Discord](https://omarchy.org/discord) paprastai rasite ką nors, kas nori padėti.
