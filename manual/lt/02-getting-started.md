# Omarchy diegimas

Apple Silicon Mac kompiuteryje diegiate iš macOS, be ISO ar USB atmintinės. Žr. [Omarchy skirta Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Kituose palaikomuose kompiuteriuose Omarchy iš USB atmintinės įdiegiama per mažiau nei minutę greičiausiuose šiuolaikiniuose kompiuteriuose ir ne ilgiau kaip per 5 minutes net senesniame kompiuteryje. Diegimas visada visiškai šifruotas, o viso disko diegimas ištrina pasirinktą diską, todėl prieš naudodami jau turimą būtinai pasidarykite atsarginę kopiją!

1. [Atsisiųskite Omarchy ISO](https://omarchy.org/) savo kompiuteriui (žr. [kurį ISO](#which-iso) toliau).
2. Įrašykite jį į USB atmintinę. Naudokite [Rufus](https://rufus.ie/) sistemoje Windows, [balenaEtcher](https://etcher.balena.io/) sistemoje Mac arba [caligula](https://github.com/ifd3f/caligula) sistemoje Linux.
3. Išjunkite **Secure Boot** UEFI nustatymuose (programinės aparatinės įrangos ekrane, kurį senesni PC vadina BIOS), bet palikite **TPM 2.0** įjungtą. Omarchy palaiko Secure Boot, bet pati USB atmintinė su juo kol kas negali pasileisti, todėl jį [sukonfigūruosite](49-security.md#secure-boot), kai Omarchy bus įdiegta.
4. Paleiskite iš atmintinės.
5. Atsakykite į konfigūracijos klausimus ir patvirtinkite juos taip:

![Diegimo programos jūsų atsakymų peržiūros lentelė su Yes ir „No, change it“ apačioje](images/install-config.webp)

6. Pasirinkite diegimo diską, atsiloškite ir stebėkite diegimo šou.

![Diegimo programa praneša, kad Omarchy buvo įdiegta per 2.51 sekundės, su mygtuku Reboot Now](images/install-done.webp)

Dabar esate pasiruošę Omarchy!

Dar nepasiruošę diegti? Diegimo programos pasveikinimo ekrane paspauskite `Space`, kad išbandytumėte visą Omarchy darbalaukį neliesdami savo diskų. Jūsų kompiuterio aparatinė įranga ir tvarkyklės sukonfigūruojamos šiam seansui, todėl galite iš tikrųjų išbandyti Wi-Fi, garsą, temas ir programas.

### Kurį ISO rinktis

Yra trys ISO, todėl išsirinkite tinkamą savo kompiuteriui:

- **x86** PC su Intel arba AMD procesoriumi.
- **ARM** NVIDIA DGX Spark, RTX Spark nešiojamiesiems kompiuteriams iš ASUS ir Dell bei Raspberry Pi 4.
- **Snapdragon** nešiojamiesiems kompiuteriams su Qualcomm Snapdragon procesoriumi.

Žemyninėje Kinijoje vietoj to atsisiųskite Kinijos leidimo ISO iš [omarchy.cn](https://omarchy.cn/).

### Visas diskas ar dvigubas paleidimas

Diegimo programa siūlo dviejų rūšių diegimą:

- **Viso disko diegimas** perima visą diską ir jį ištrina.
- **Laisvos vietos diegimas** įdeda Omarchy į nepaskirstytą vietą diske. Taip paleidžiate dvigubai kartu su Windows ar kita OS. Pirmiausia turėsite išjungti BitLocker sistemoje Windows. Žr. [dvigubo paleidimo diegimas](04-dual-boot-install.md).

### Naudokite laidinę arba 2.4ghz klaviatūrą!

Viso disko šifravimas neleis paleidžiant įvesti slaptažodžio iš Bluetooth klaviatūros, lygiai kaip negalite naudoti Bluetooth klaviatūros, kad PC kompiuteryje įeitumėte į BIOS. Jums reikės klaviatūros, kuri naudoja arba 2.4ghz adapterį, arba kabelį (tai bet kuriuo atveju daug maloniau dėl delsos!). Man asmeniškai labai patinka [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Diegimas kitam savininkui

Jei paruošiate kompiuterį kitam žmogui (šeimos nariui, naujam darbuotojui, pirkėjui), neturėtumėte atsakinėti į asmeninius klausimus už jį. Pačiame pirmame diegimo programos ekrane (klaviatūros pasirinkime) paspauskite `Ctrl + C`, ir Omarchy pasiūlys vietoj to paruošti kompiuterį kitam savininkui.

Sistema įdiegiama iš karto, bet visa asmeninė sąranka (klaviatūros išdėstymas, vartotojo vardas, slaptažodis) atidedama, kol kompiuteris bus paleistas pirmą kartą. Diskas vis tiek šifruotas, o slaptažodis, kurį naujasis savininkas pasirenka per tą pirmąjį paleidimą, tampa ir šifravimo slaptažodžiu.

Kompiuterį, kurį jau naudojote, taip pat galima perduoti be pakartotinio diegimo. Žr. [kompiuterio atstatymas](49-security.md).

### Diegimas be priežiūros

ISO taip pat gali įsidiegti visiškai savarankiškai, be klaviatūros ir be vedlio, kai jo konfigūracija pateikiama antrame diske. Tai būdas naudoti Omarchy kaip bazinį atvaizdą VM ir kompiuterių parko įrenginiams. Žr. [diegimas be priežiūros](06-unattended-installs.md).

### Šifravimas

Nėra galimybės diegti be šifravimo. Tai saugus ir atsakingas pasirinkimas bet kuriam kompiuteriui, kuris gali būti pamestas ar pavogtas. Juk nenorite, kad kas nors, gavęs prieigą prie jūsų aparatinės įrangos, galėtų pasiekti jūsų duomenis!

Kompiuteriui, kuris turi pasileisti, kai nėra kam įvesti disko slaptažodžio, pavyzdžiui, nuotoliniam kompiuteriui ar tokiam, kurį perdavėte agentui, vietoj to įjunkite [prisijungimą be slaptažodžio](49-security.md#passwordless-login).

### Kalba

Omarchy kalba 50 kalbų, tą patį rinkinį kaip omarchy.org, o numatytoji yra anglų kalba. Norėdami perjungti, atidarykite Omarchy meniu ir eikite į _Setup > Region > Language_ arba terminale paleiskite `omarchy language <code>` (`omarchy language list` parodo kodus). Meniu, darbalaukis ir paties Omarchy pranešimai iš karto pakeičia kalbą, o kiekviena programa, kurią atidarysite po to, taip pat seks paskui. Jau atidarytos programos persijungia, kai jas paleidžiate iš naujo.

![Omarchy meniu persijungia tarp anglų, katalonų, graikų, lenkų ir sinhalų kalbų](images/language-menu.webp)

Norėdami išlaikyti kalbą, bet rašyti datas, laiką, skaičius, pinigus, vienetus ir popieriaus formatus taip, kaip daroma kitame regione (tarkime, anglų kalba su europietiškomis datomis ir 24 valandų laikrodžiu), pasirinkite regioną skiltyje _Setup > Region > Formats_, kur kiekvienas pasirinkimas rodo pavyzdį, arba paleiskite `omarchy region formats <code>` (`omarchy region formats list` parodo kodus). _Same as language_ grąžina pačios kalbos formatus. Kaip ir perjungiant kalbą, tai pasiekia programas, kurias atidarote po to.

Omarchy yra dviejų leidimų. Kinijos leidimas turi Omarchy Kinijos veidrodinius serverius (serverius, iš kurių atsisiunčiami atnaujinimai) ir programas, veikiančias žemyninėje Kinijoje vietoj užblokuotų, su jų sparčiaisiais klavišais. Pasaulinis leidimas yra visa kita. Diegimo programa Kinijos leidimą parenka pagal žemyninės Kinijos laiko juostą.

Norėdami perjungti, skiltyje _Setup > Region > Edition_ pasirinkite _China_ arba _Global_ arba paleiskite `omarchy region set cn` arba `omarchy region set global`. Tai iš karto prideda leidimo programas ir sparčiuosius klavišus bei atnaujina sistemą iš jo veidrodinių serverių; kūrėjų įrankiai, tokie kaip npm, pip ir Go, paseks po kito jūsų paleidimo iš naujo.

### Pagalba, jei užstrigote

Jei užstrigsite, paprastai rasite ką nors, kas nori padėti, _#omarchy-help_ kanale [bendruomenės Discord](https://omarchy.org/discord).
