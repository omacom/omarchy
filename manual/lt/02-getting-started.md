# Omarchy diegimas

Apple Silicon Mac kompiuteryje diegiate iš macOS, be ISO ar USB atmintinės. Žr. [Omarchy, skirta Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Kitose palaikomose mašinose Omarchy įdiegiama iš USB atmintinės per vos kelias sekundes greičiausiose šiuolaikinėse mašinose ir ne daugiau kaip per 30 sekundžių net senesniame kompiuteryje. Diegimas visada visiškai užšifruotas, o viso disko diegimas išvalo pasirinktą diską, todėl prieš naudodami esamą būtinai pasidarykite atsarginę kopiją!

1. [Atsisiųskite Omarchy ISO](https://omarchy.org/) savo mašinai (žr. [kurį ISO](#which-iso) žemiau).
2. Įrašykite jį į USB atmintinę. Naudokite [Rufus](https://rufus.ie/) Windows sistemoje, [balenaEtcher](https://etcher.balena.io/) Mac kompiuteryje arba [caligula](https://github.com/ifd3f/caligula) Linux sistemoje.
3. Išjunkite **Secure Boot** savo UEFI nustatymuose (programinės aparatinės įrangos ekrane, kurį senesni PC vadina BIOS), bet palikite **TPM 2.0** įjungtą. Omarchy palaiko Secure Boot, bet pati USB atmintinė su juo kol kas negali pasileisti, todėl jį [sukonfigūruosite](49-security.md#secure-boot), kai Omarchy bus įdiegta.
4. Paleiskite iš atmintinės.
5. Atsakykite į konfigūracijos klausimus ir patvirtinkite juos taip:

   ![Diegimo programos jūsų atsakymų peržiūros lentelė su Yes ir „No, change it“ apačioje](images/install-config.webp)

6. Pasirinkite diską diegimui, atsiloškite ir stebėkite diegimo šou.

   ![Diegimo programa praneša, kad Omarchy buvo įdiegta per 2.51 sekundės, su mygtuku Reboot Now](images/install-done.webp)

Dabar esate pasiruošę Omarchy!

Dar nesate pasiruošę diegti? Paspauskite `Space` diegimo programos pasveikinimo ekrane, kad išbandytumėte visą Omarchy darbalaukį neliesdami savo diskų. Jūsų mašinos aparatinė įranga ir tvarkyklės sukonfigūruojamos seansui, todėl galite iš tikrųjų išbandyti Wi-Fi, garsą, temas ir programas.

### Kurį ISO pasirinkti

Yra trys ISO, todėl pasirinkite tą, kuris skirtas jūsų mašinai:

- **x86** PC su Intel arba AMD procesoriumi.
- **ARM** NVIDIA DGX Spark, ASUS ir Dell RTX Spark nešiojamiesiems kompiuteriams ir Raspberry Pi 4.
- **Snapdragon** nešiojamiesiems kompiuteriams su Qualcomm Snapdragon procesoriumi.

Žemyninėje Kinijoje vietoj to atsisiųskite China leidimo ISO iš [omarchy.cn](https://omarchy.cn/).

### Visas diskas ar dvigubas paleidimas

Diegimo programa siūlo dviejų rūšių diegimą:

- **Viso disko diegimas** perima visą diską ir jį išvalo.
- **Laisvos vietos diegimas** įdeda Omarchy į nepaskirstytą disko vietą. Taip galite paleisti dvigubai kartu su Windows ar kita OS. Pirmiausia Windows sistemoje reikės išjungti BitLocker. Žr. [dvigubo paleidimo diegimas](04-dual-boot-install.md).

### Naudokite laidinę arba 2.4ghz klaviatūrą!

Viso disko šifravimas neleis jums įvesti slaptažodžio iš Bluetooth klaviatūros paleidimo metu, lygiai taip pat, kaip negalite naudoti Bluetooth klaviatūros BIOS įvesti PC kompiuteryje. Jums reikės klaviatūros, kuri naudoja arba 2.4ghz adapterį, arba kabelį (kas bet kuriuo atveju daug maloniau dėl delsos!). Man asmeniškai labai patinka [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Diegimas kitam savininkui

Jei ruošiate mašiną kam nors kitam (šeimos nariui, naujam darbuotojui, pirkėjui), neturėtumėte atsakinėti į asmeninius klausimus jų vardu. Paspauskite `Ctrl + C` pačiame pirmame diegimo programos ekrane (klaviatūros pasirinkimo) ir Omarchy pasiūlys vietoj to paruošti mašiną kitam savininkui.

Sistema įsirašo iš karto, bet visa asmeninė sąranka (klaviatūros išdėstymas, vartotojo vardas, slaptažodis) atidedama iki pirmojo mašinos paleidimo. Diskas vis tiek užšifruotas, o slaptažodis, kurį naujasis savininkas pasirenka per tą pirmąjį paleidimą, tampa ir šifravimo slaptažodžiu.

Mašiną, kurią jau naudojote, taip pat galima perduoti be pakartotinio diegimo. Žr. [kompiuterio atstatymas](49-security.md).

### Diegimas be priežiūros

ISO taip pat gali įsidiegti visiškai savarankiškai, be klaviatūros ir be vedlio, kai jam perduodama konfigūracija antrame diske. Taip Omarchy reikėtų traktuoti kaip bazinį atvaizdą VM ir mašinų parkui. Žr. [diegimai be priežiūros](06-unattended-installs.md).

### Šifravimas

Nėra galimybės diegti be šifravimo. Tai saugus, atsakingas pasirinkimas bet kuriam kompiuteriui, kuris gali būti pamestas ar pavogtas. Nenorite, kad kas nors, turintis prieigą prie jūsų aparatinės įrangos, galėtų pasiekti jūsų duomenis!

Mašinai, kuri turi pasileisti, kai nėra kam įvesti disko slaptažodžio, pavyzdžiui, nuotolinei mašinai arba tai, kurią perdavėte agentui, vietoj to įjunkite [Prisijungimas be slaptažodžio](49-security.md#passwordless-login).

### Pagalba, jei užstrigote

Jei užstrigsite, paprastai galite rasti ką nors, norintį padėti, _#omarchy-help_ kanale [bendruomenės Discord](https://omarchy.org/discord).
