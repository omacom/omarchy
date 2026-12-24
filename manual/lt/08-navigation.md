# Langai ir darbo sritys

Omarchy – tai langus išklojanti darbalaukio aplinka: langai patys išsidėsto taip, kad užpildytų ekraną, užuot persidengę, o tarp jų ir tarp darbo sričių (virtualių darbalaukių) judate klaviatūra. Viskas Omarchy sistemoje vyksta klaviatūra. _VISKAS!_

Kai sistema paleidžiama pirmą kartą, matote tuščią darbo sritį su viršutine juosta ir doku, ir galite spustelėti programą doke arba Omarchy logotipą viršutinėje juostoje. Tačiau greitasis būdas – paspausti `Super + Space`, kad atvertumėte Omarchy meniu, o iš čia galite padaryti beveik viską.

![Tuščia darbo sritis su viršutine juosta viršuje ir prisegtų programų doku apačioje](images/navigation-dock.webp)

Tačiau Omarchy meniu net nėra skirtas būti pagrindiniu sistemos valdymo būdu didžiąją laiko dalį. Galite dar greičiau! Visos svarbiausios programos tiesiogiai susietos su atskirais sparčiaisiais klavišais. Terminalą paleidžiate su `Super + Return`, o naršyklę – su `Super + Shift + Return`. Pabandykite paspausti vieną po kito ir pamatysite Hyprland išklojimo magiją veikiant:

![Naršyklė ir terminalas, iškloti vienas šalia kito](images/navigation-browser-terminal.webp)

Tuomet galite paspausti `Super + J`, kad sudėtumėte juos vieną ant kito, o ne vienas šalia kito:

![Naršyklė sudėta ant terminalo viršaus](images/navigation-stacked.webp)

Dar kartą paspauskite `Super + J`, kad grąžintumėte juos į padėtis vienas šalia kito. Tuomet, būdami naršyklėje, pabandykite `Super + Shift + Arrow Right`, kad sukeistumėte langus vietomis.

Dabar pabandykite `Super + Shift + T`, kad paleistumėte Activity Monitor. Jis pasirodys kaip slankusis langas su antraštės juosta, už kurios jį galima vilkti, ir mygtukais jam sumažinti, padidinti, iškloti ir uždaryti. Kiekvienas slankusis langas tokią gauna, kad ir kur jis būtų. Galite jį iškloti naudodami jo išklojimo mygtuką arba `Super + T` (ir paspausti tai dar kartą, kad jis vėl taptų slankusis, nes išklotas langas antraštės juostos neturi). Dabar paspauskite `Super + Shift + F`, kad atvertumėte failų tvarkyklę. Turėsite tvarkingą keturių langų išdėstymą:

![Keturi iškloti langai: naršyklė, terminalas, Activity Monitor ir failų tvarkyklė](images/navigation-fourway-tiling.webp)

### Judėjimas po aplinką

Tai spartieji klavišai, kuriuos naudosite visą dieną. Visas sąrašas yra [spartieji klavišai](10-hotkeys.md), o `Super + K` parodo jį ekrane.

| Spartusis klavišas | Funkcija |
| --- | --- |
| `Super + Arrow` | Perkelti fokusą į langą ta kryptimi. Žymeklis perkeliamas į jo centrą, o prie ekrano krašto fokusas persikelia į tos pusės monitorių |
| `Super + Shift + Arrow` | Sukeisti langą su langu ta kryptimi |
| `Super + 2` | Eiti į antrą darbo sritį |
| `Super + Shift + 2` | Perkelti fokusuotą langą į antrą darbo sritį (`Super + Shift + 1` perkelia jį atgal) |
| `Super + Shift + Alt + 2` | Perkelti fokusuotą langą į antrą darbo sritį nepersijungiant į ją |
| `Super + W` or `Super + Q` | Uždaryti langą |
| `Ctrl + Alt + Delete` | Uždaryti visus langus |
| `Super + F` | Visas ekranas |
| `Super + Alt + F` | Visas plotis, paliekant viršutinę juostą |
| `Super + Ctrl + F` | Visas ekranas lango viduje (puikiai tinka YouTube!) |

Jei laikydami nuspaudę `Super` pele spustelėsite langą, galėsite pertvarkyti, kur jis yra. Jei laikydami `Super` naudosite dešinįjį pelės mygtuką, galėsite laisvai keisti lango dydį.

### Daugiau nei vienas monitorius

Turint daugiau nei vieną monitorių, kiekvienas monitorius turi savo darbo sritis nuo 1 iki 10, o kiekvieno monitoriaus viršutinė juosta rodo jo darbo sritis ir tą, kurią jis šiuo metu rodo.

- `Super + 2` eina į antrą monitoriaus, kuriame esate, darbo sritį.
- `Super + Tab` pereina per monitoriaus, kuriame esate, darbo sritis ciklu.
- `Super + Shift + Ctrl + Arrows` perkelia langą, kuriame esate, į monitorių ta kryptimi, į jo rodomą darbo sritį.
- `Super + Shift + Alt + Arrows` perkelia darbo sritį, kurioje esate, į monitorių ta kryptimi, kur ji gauna tą patį numerį, jei jis laisvas.

Monitorius išsaugo savo darbo sritis, kai jį atjungiate: jos prisijungia prie kito ekrano, sunumeruotos po tų, kurias jis jau turi, ir grįžta prie senųjų numerių, kai monitorius sugrįžta.

### Dwindle ir slenkamasis išdėstymas

Numatytasis Omarchy išdėstymas vadinamas dwindle. Jis laiko visus langus, kuriuos atveriate vienoje darbo srityje, visą laiką matomus, net jei tenka juos sumažinti.

![Dwindle išdėstymas su trimis langais, bendrinančiais vieną darbo sritį](images/navigation-dwindle-layout.webp)

Tačiau taip pat galite pasirinkti darbo sritį paversti slenkamuoju išdėstymu, kur langai išrikiuoti vienas šalia kito už matomo ekrano krašto. Arba galite ją padaryti slankiąja, kur langai laisvai persidengia ir jūs patys juos išdėstote.

![Slenkamasis išdėstymas su dviem viso aukščio langais ir pranešimu, kad darbo srities išdėstymas nustatytas į slenkamąjį](images/navigation-scrolling-layout.webp)

Paspaudus `Super + L`, viena darbo sritis tampa slankioji, paspaudus dar kartą ji tampa slenkamoji, o trečias paspaudimas grąžina ją į dwindle. `Super + Alt + L` eina per juos priešinga kryptimi.

Viršutinėje juostoje darbo sritis, kurioje esate, pažymėta jos išdėstymo ženklu: kvadratu dwindle, trikampiu slankiajam ir apskritimu slenkamajam. Spustelėjus tą ženklą, išdėstymas taip pat keičiamas ciklu, kaip ir ekrano klavišu nešiojamuosiuose kompiuteriuose, kurie tokį turi.

Pasirinkimas taikomas kiekvienai darbo sričiai atskirai ir išlieka. Taigi darbo sritį 1 galite laikyti dwindle režimu naršymui, o darbo sritį 2 – slenkamajame kodui, ir po paleidimo iš naujo jos tokios ir sugrįš.

Langas, kuris ir taip yra slankusis (tas, kurį iškėlėte su `Super + T`, arba programa, kuri visada atsidaro kaip slankioji), lieka slankusis, kai darbo sritis grįžta į išklojimą.

### Numatytasis išdėstymas

Naujos darbo sritys ir visos, kurioms nesuteikėte savo išdėstymo su `Super + L`, naudoja numatytąjį išdėstymą. Pasirinkite jį skiltyje _Išvaizda > Darbo srities išdėstymas_: Išklojimas, Slankusis arba Slenkamasis. `omarchy hyprland workspace layout default scrolling` nustato jį iš terminalo.

Pakeitus numatytąjį, kiekviena darbo sritis be langų nustatoma į jį iš naujo, o ta, kurioje yra langų, išlaiko turimą išdėstymą. Langas, sumažintas į doką, vis tiek laikomas langu darbo srityje, kurią jis paliko.

### Slankiosios darbo sritys

Slankioji darbo sritis veikia kaip tradicinis darbalaukis: langai persidengia, o jūs patys juos perkeliate ir keičiate jų dydį. Kiekvienas langas gauna antraštės juostą jūsų temos spalvomis su mygtukais sumažinti, padidinti, iškloti ir uždaryti.

![Slankioji darbo sritis su persidengiančiais langais, kiekvienas su antraštės juosta ir mygtukais sumažinti, padidinti, iškloti ir uždaryti](images/navigation-floating-workspace.webp)

- Spustelėkite langą, kad iškeltumėte jį į priekį.
- Keiskite jo dydį nuo bet kurio krašto ar kampo.
- Dukart spustelėkite antraštės juostą, kad padidintumėte langą, palikdami viršutinę juostą matomą, ir dar kartą, kad grąžintumėte senąjį dydį.
- `Super + M` taip pat sumažina fokusuotą langą. Sumažintas langas laukia doke; spustelėkite jo programą, kad jį sugrąžintumėte.

Chrome ir kitos Chromium pagrindu sukurtos naršyklės gauna tą pačią antraštės juostą, nes Omarchy nustato jas naudoti sistemos antraštės juostą. Naršyklė, kurią perjungėte atgal į jos pačios rėmą, praleidžia antraštės juostą ir vietoj jos naudoja savo antraštę; `Super + Alt + F` ją padidina, o `Super + M` ją sumažina.

### Dokas

Kiekviena darbo sritis turi doką su jūsų prisegtomis programomis, viskuo, kas veikia, ir programų mygtuku, kuris atveria kiekvienos programos tinklelį. `Super + Alt + Space` ir _Programos_ Omarchy meniu taip pat atveria tą tinklelį. Dokas lieka matomas, kol darbo sritis tuščia, o kai darbo srityje atsiranda langas, jis slepiasi, kol žymeklis pasiekia jo kraštą. Viso ekrano langas jį paslepia visiškai.

![Dokas, rodomas virš dviejų išklotų langų – failų tvarkyklės ir Neovim](images/navigation-dock-windows.webp)

![Programų tinklelis su paieškos lauku ir kiekvienos įdiegtos programos piktograma](images/navigation-apps-grid.webp)

| Atlikite tai | Kad |
| --- | --- |
| Spustelėti programą | Atverti ją arba iškelti jos langą į priekį. Spustelėti dar kartą, kad pereitumėte per jos langus ciklu |
| Spustelėti programą viduriniu mygtuku | Atverti naują langą |
| Spustelėti programą dešiniuoju mygtuku | Laikyti ją doke, išimti ją iš jo arba ją uždaryti |
| Vilkti piktogramą išilgai doko | Perkelti ją. Įvilkus veikiančią programą tarp kitų, ji ten lieka |
| Vilkti programų mygtuką kito ekrano krašto link | Perkelti doką ten |
| Spustelėti programų mygtuką dešiniuoju mygtuku | Nustatyti _Padėtį_, _Išdėstymą_, _Matomumą_ ir _Foną_ |
| Spustelėti programą tinklelyje dešiniuoju mygtuku arba paspausti `Delete` | Pašalinti ją |

Kelios programos į spustelėjimą reaguoja kitaip. Files sugrąžina tik langą iš darbo srities, kurioje esate, o kitu atveju atveria naują. Terminal ir Agent visada paleidžia kitą langą, nors sumažintas langas sugrįžta pirmas. Programos, kurias laikote doke, yra pritemdytos, kol jos neveikia.

Programų mygtuko meniu, _Išvaizda_ Omarchy meniu ir komandos terminale keičia tuos pačius nustatymus:

| Nustatymas | Ką jis daro | Omarchy meniu | Iš terminalo |
| --- | --- | --- | --- |
| _Padėtis_ | Parenka ekrano kraštą, kuriame yra dokas | _Išvaizda > Dokas > Doko padėtis_ | `omarchy dock position left` |
| _Išdėstymas_ | Nustato [numatytąjį išdėstymą](#the-default-layout) | _Išvaizda > Darbo srities išdėstymas_ | `omarchy hyprland workspace layout default scrolling` |
| _Matomumas_ | Laiko doką visada įjungtą, leidžia pirmajai programai jį paslėpti arba laiko jį visada paslėptą | _Išvaizda > Dokas > Doko matomumas_ | `omarchy dock visibility always` |
| _Fonas_ | Laiko piktogramas visada _Glassy_ arba _Clear_ | _Išvaizda > Dokas > Doko fonas_ | `omarchy dock background glassy` |

Jei nenustatote fono, piktogramos tuščioje darbo srityje stovi plikos, o kai darbo srityje atsiranda langas – ant stiklinės lentynėlės, kuri sulieja viską, kas yra už jų.

Norėdami išjungti doką, naudokite _Išvaizda > Dokas > Doko matomumas > Išjungti doką_ arba `omarchy dock visibility off`.

### Langų grupavimas

Grupė – tai keli langai, bendrinantys vieną plytelę, kaip skirtukai. Langus grupuojate naudodami `Super + G`. Kai esate grupėje, kiekvienas langas, kurį paleidžiate, kol ji aktyvi, priklausys grupei. Tarp šių sugrupuotų langų galite judėti naudodami `Super + Ctrl + Arrow Left/Right` arba `Super + Alt + 1/2/3/4`, kad eitumėte tiesiai į sugrupuotus langus eilės tvarka.

Langą iš grupavimo galite iškelti su `Super + Alt + G` arba išardyti visą grupę dar kartą paspausdami `Super + G`. Galiausiai langus, esančius už grupės ribų, į ją galite perkelti su `Super + Alt + Arrows`.

### Langų iškėlimas

Langą iš jo darbo srities paskyrimo galite iškelti su `Super + O`. Tai prisegs jį kaip slankųjį langą, kuris seka paskui jus, į kurią darbo sritį beeitumėte. Puikiai tinka vaizdo grotuvams ir panašiems dalykams.

![Activity Monitor, iškeltas ir slankiojantis virš dviejų išklotų langų](images/navigation-popped-window.webp)

### Scratchpad darbo sritis

Yra speciali viso dydžio scratchpad darbo sritis, kuri uždengia darbo sritį, kurioje šiuo metu esate. Tai, kas joje yra, pasiekiate naudodami `Super + S`, o langus ten dedate naudodami `Super + Alt + S`.

Ji puikiai tinka valdikliams arba terminalui, su kuriuo norite greitai sąveikauti nepalikdami dabartinės darbo srities.

### Quake konsolė

Galiausiai yra pusės aukščio Quake konsolė, kuri nusileidžia virš darbo srities, kurioje šiuo metu esate. Perjunkite ją su `Super + the key above Tab` (JAV išdėstymuose – grave), o langą ten padėkite naudodami `Super + Shift + the key above Tab`.

Pirmą kartą atsidariusi ji paleidžia jūsų numatytąjį [agentą](32-ai.md) arba paprašo pasirinkti vieną, jei dar nepasirinkote. Kol konsolėje yra vienas langas, ji nusileidžia kaip centre esantis skydelis, o ne per visą ekraną. Padėkite joje antrą programą ir ji grįš į visą plotį, kad abi turėtų vietos būti viena šalia kitos.

Norėdami perkelti langą iš scratchpad arba konsolės, nusiųskite jį tiesiai į kitą darbo sritį, pavyzdžiui, su `Super + Shift + 1`.

### Prie to reikia priprasti!

Priprasti taip judėti po darbalaukį užtrunka šiek tiek laiko, bet kai priprasite, bus sunku grįžti prie tradicinės pele valdomos darbalaukio patirties!
