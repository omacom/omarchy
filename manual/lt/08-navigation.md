# Langai ir darbo sritys

Omarchy yra plytelių principu veikiantis darbalaukis: langai patys išsidėsto taip, kad užpildytų ekraną, užuot persidengę, o tarp jų ir tarp darbo sričių (virtualių darbalaukių) judate klaviatūra. Viskas Omarchy sistemoje vyksta klaviatūra. _VISKAS!_

Kai sistema paleidžiama pirmą kartą, gaunate tuščią darbo sritį su viršutine juosta ir doku, ir galite spustelėti programą doke arba Omarchy logotipą viršutinėje juostoje. Bet greičiausias būdas – paspausti `Super + Space`, kad atvertumėte Omarchy meniu, o iš čia galite padaryti beveik viską.

![Tuščia darbo sritis su viršutine juosta viršuje ir prisegtų programų doku apačioje](images/navigation-dock.webp)

Bet Omarchy meniu net nėra skirtas būti pagrindiniu būdu valdyti sistemą didžiąją laiko dalį. Galite dar greičiau! Visos svarbiausios programos tiesiogiai susietos su atskirais sparčiaisiais klavišais. Terminalą paleidžiate su `Super + Return`, o naršyklę – su `Super + Shift + Return`. Pabandykite padaryti vieną po kito ir pamatysite Hyprland plytelių išdėstymo magiją:

![Naršyklė ir terminalas, išdėstyti plytelėmis vienas šalia kito](images/navigation-browser-terminal.webp)

Tada galite paspausti `Super + J`, kad sudėtumėte juos vieną ant kito, o ne vieną šalia kito:

![Naršyklė sudėta ant terminalo](images/navigation-stacked.webp)

Paspauskite `Super + J` dar kartą, kad grąžintumėte juos į padėtį vienas šalia kito. Tada, būdami naršyklėje, pabandykite `Super + Shift + Arrow Right`, kad sukeistumėte langus vietomis.

Dabar pabandykite `Super + Shift + T`, kad paleistumėte Activity Monitor. Ji pasirodys kaip slankusis langas su pavadinimo juosta, už kurios jį galite vilkti, ir mygtukais sumažinti, padidinti, išdėstyti plytele ir uždaryti. Tokią juostą gauna kiekvienas slankusis langas, kad ir kur jis būtų. Galite jį išdėstyti plytele naudodami jo plytelės mygtuką arba `Super + T` (ir paspausti tai dar kartą, kad vėl taptų slankusis, nes plytele išdėstytas langas pavadinimo juostos neturi). Dabar paspauskite `Super + Shift + F`, kad atvertumėte failų tvarkytuvę. Turėsite tvarkingą keturių langų išdėstymą:

![Keturi plytelėmis išdėstyti langai: naršyklė, terminalas, veiklos stebėjimo programa ir failų tvarkytuvė](images/navigation-fourway-tiling.webp)

### Judėjimas

Tai spartieji klavišai, kuriuos naudosite visą dieną. Visas sąrašas yra [spartieji klavišai](10-hotkeys.md), o `Super + K` parodo jį ekrane.

| Spartusis klavišas | Funkcija |
| --- | --- |
| `Super + Arrow` | Perkelti židinį į langą ta kryptimi. Žymeklis perkeliamas į jo centrą, o ekrano krašte židinys pereina į tos pusės monitorių |
| `Super + Shift + Arrow` | Sukeisti langą su langu ta kryptimi |
| `Super + 2` | Eiti į antrą darbo sritį |
| `Super + Shift + 2` | Perkelti fokusuotą langą į antrą darbo sritį (`Super + Shift + 1` perkelia jį atgal) |
| `Super + Shift + Alt + 2` | Perkelti fokusuotą langą į antrą darbo sritį nepersijungiant į ją |
| `Super + W` arba `Super + Q` | Uždaryti langą |
| `Ctrl + Alt + Delete` | Uždaryti visus langus |
| `Super + F` | Visas ekranas |
| `Super + Alt + F` | Visas plotis, paliekant viršutinę juostą |
| `Super + Ctrl + F` | Visas ekranas lange (puikiai tinka YouTube!) |

Jei laikysite nuspaudę `Super` ir pele spustelėsite langą, galėsite pakeisti, kur jis yra. Jei laikysite `Super` ir naudosite dešinįjį pelės mygtuką, galėsite laisvai keisti lango dydį.

### Daugiau nei vienas monitorius

Turint daugiau nei vieną monitorių, kiekvienas monitorius turi savo darbo sritis nuo 1 iki 10, o kiekvieno monitoriaus viršutinė juosta rodo jo darbo sritis ir tą, kurią jis rodo.

- `Super + 2` eina į antrą monitoriaus, kuriame esate, darbo sritį.
- `Super + Tab` ratu perjungia darbo sritis monitoriuje, kuriame esate.
- `Super + Shift + Ctrl + Arrows` perkelia langą, kuriame esate, į monitorių ta kryptimi, į darbo sritį, kurią jis rodo.
- `Super + Shift + Alt + Arrows` perkelia darbo sritį, kurioje esate, į monitorių ta kryptimi, kur ji gauna tą patį numerį, jei jis laisvas.

Monitorius išsaugo savo darbo sritis, kai jį atjungiate: jos prisijungia prie kito ekrano darbo sričių, sunumeruotos po tų, kurias jis jau turi, ir grįžta su senais numeriais, kai monitorius sugrįžta.

### Dwindle ir slenkamasis išdėstymas

Numatytasis Omarchy išdėstymas vadinamas dwindle. Jis visą laiką laiko visus langus, kuriuos atveriate vienoje darbo srityje, matomus, net jei tenka juos sumažinti.

![Dwindle išdėstymas su trimis langais, besidalijančiais viena darbo sritimi](images/navigation-dwindle-layout.webp)

Bet taip pat galite pasirinkti darbo sritį paversti slenkamuoju išdėstymu, kuriame langai išrikiuoti vienas šalia kito už matomo ekrano krašto. Arba galite ją padaryti slankiąja, kurioje langai laisvai persidengia ir juos dėliojate patys.

![Slenkamasis išdėstymas su dviem viso aukščio langais ir pranešimu, kad darbo srities išdėstymas nustatytas į slenkamąjį](images/navigation-scrolling-layout.webp)

Paspaudus `Super + L`, viena darbo sritis tampa slankioji, paspaudus dar kartą ji tampa slenkamoji, o trečias paspaudimas grąžina ją į dwindle. `Super + Alt + L` pereina juos priešinga kryptimi.

Viršutinė juosta pažymi darbo sritį, kurioje esate, jos išdėstymu: kvadratas – dwindle, trikampis – slankiajam, apskritimas – slenkamajam. Spustelėjus tą ženklą išdėstymas taip pat perjungiamas ratu, tą patį daro ir ekrano klavišas nešiojamuosiuose kompiuteriuose, kurie tokį turi.

Pasirinkimas taikomas kiekvienai darbo sričiai atskirai ir jis išlieka. Taigi 1 darbo sritį galite laikyti su dwindle naršymui, o 2 darbo sritį – su slenkamuoju kodui, ir po paleidimo iš naujo jos sugrįš tokios pačios.

Langas, kuris ir taip yra slankusis (toks, kurį iškėlėte su `Super + T`, arba programa, kuri visada atsidaro kaip slankioji), išlieka slankusis, kai darbo sritis grįžta į plytelių išdėstymą.

### Numatytasis išdėstymas

Naujos darbo sritys ir visos, kurioms nesuteikėte savo išdėstymo su `Super + L`, naudoja numatytąjį išdėstymą. Pasirinkite jį skiltyje _Appearance > Workspace Layout_: Tiling, Floating arba Scrolling. `omarchy hyprland workspace layout default scrolling` nustato jį iš terminalo.

Pakeitus numatytąjį, kiekviena darbo sritis be langų nustatoma į jį, o ta, kurioje yra langų, išlaiko turimą išdėstymą. Langas, sumažintas į doką, vis tiek laikomas langu darbo srityje, kurią jis paliko.

### Slankiosios darbo sritys

Slankioji darbo sritis veikia kaip įprastas darbalaukis: langai persidengia, o juos judinate ir jų dydį keičiate patys. Kiekvienas langas gauna pavadinimo juostą jūsų temos spalvomis, su mygtukais sumažinti, padidinti, išdėstyti plytele ir uždaryti.

![Slankioji darbo sritis su persidengiančiais langais, kurių kiekvienas turi pavadinimo juostą ir sumažinimo, padidinimo, išdėstymo plytele ir uždarymo mygtukus](images/navigation-floating-workspace.webp)

- Spustelėkite langą, kad iškeltumėte jį į priekį.
- Keiskite jo dydį nuo bet kurio krašto ar kampo.
- Dukart spustelėkite pavadinimo juostą, kad padidintumėte langą palikdami viršutinę juostą matomą, ir dar kartą, kad grąžintumėte jo seną dydį.
- `Super + M` taip pat sumažina fokusuotą langą. Sumažintas langas laukia doke; spustelėkite jo programą, kad jį sugrąžintumėte.

Chrome ir kitos Chromium pagrindu veikiančios naršyklės gauna tą pačią pavadinimo juostą, nes Omarchy nustato joms naudoti sistemos pavadinimo juostą. Naršyklė, kurią perjungėte atgal į jos pačios rėmą, pavadinimo juostą praleidžia ir vietoj jos naudoja savo antraštę; `Super + Alt + F` ją padidina, o `Super + M` ją sumažina.

### Dokas

Kiekviena darbo sritis turi doką su jūsų prisegtomis programomis, viskuo, kas veikia, ir programų mygtuku, kuris atveria kiekvienos programos tinklelį. `Super + Alt + Space` ir _Apps_ Omarchy meniu taip pat atveria tą tinklelį. Dokas lieka matomas, kol darbo sritis tuščia, o kai darbo srityje atsiranda langas, jis pasislepia, kol žymeklis pasiekia jo kraštą. Viso ekrano langas jį paslepia visiškai.

![Dokas, rodomas virš dviejų plytelėmis išdėstytų langų – failų tvarkytuvės ir Neovim](images/navigation-dock-windows.webp)

![Programų tinklelis su paieškos lauku ir kiekvienos įdiegtos programos piktograma](images/navigation-apps-grid.webp)

| Atlikite tai | Kad |
| --- | --- |
| Spustelėti programą | Atverti ją arba iškelti jos langą į priekį. Spustelėti dar kartą, kad pereitumėte jos langus ratu |
| Spustelėti programą viduriniu mygtuku | Atverti naują langą |
| Spustelėti programą dešiniuoju mygtuku | Laikyti ją doke, išimti ją arba uždaryti ją |
| Vilkti piktogramą išilgai doko | Perkelti ją. Įvilkus veikiančią programą tarp kitų, ji ten lieka |
| Vilkti programų mygtuką kito ekrano krašto link | Perkelti doką ten |
| Spustelėti programų mygtuką dešiniuoju mygtuku | Nustatyti _Position_, _Layout_, _Visibility_ ir _Background_ |
| Spustelėti programą tinklelyje dešiniuoju mygtuku arba paspausti `Delete` | Pašalinti ją |

Kelios programos į spustelėjimą reaguoja kitaip. Files sugrąžina tik langą iš darbo srities, kurioje esate, o kitu atveju atveria naują. Terminal ir Agent visada paleidžia kitą langą, nors sumažintas langas pirmiausia sugrįžta. Programos, kurias laikote doke, yra pritemdytos, kol jos neveikia.

Programų mygtuko meniu, _Appearance_ Omarchy meniu ir komandos terminale keičia tuos pačius nustatymus:

| Nustatymas | Ką jis daro | Omarchy meniu | Iš terminalo |
| --- | --- | --- | --- |
| _Position_ | Parenka ekrano kraštą, ant kurio yra dokas | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Nustato [numatytąjį išdėstymą](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Laiko doką visada įjungtą, pirmajai programai leidžia jį paslėpti arba laiko jį visada paslėptą | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Laiko piktogramas visada _Glassy_ arba _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Jei nenustatote fono, piktogramos tuščioje darbo srityje stovi plikame fone, o ant stiklinės lentynos, kuri sulieja viską, kas yra už jų, kai darbo srityje atsiranda langas.

Kad išjungtumėte doką, naudokite _Appearance > Dock > Visibility > Disable_ arba `omarchy dock visibility off`. Tada jis pasirodo tik kol langas yra sumažintas, kad galėtumėte tą langą susigrąžinti, nebent juostoje yra [langų sąrašas arba meniu juosta](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Darbalaukio piktogramos

Darbalaukis iš pradžių yra tuščias. _Appearance > Desktop Icons_ išdėsto piktogramas kairėje arba dešinėje jo pusėje – jūsų kompiuteriui, namų aplankui, dokumentams, diskui, tinklui, naršyklei, terminalui, nustatymams ir šiukšliadėžei. Dukart spustelėkite vieną, kad ją atvertumėte.

Kad turėtumėte tik kai kurias iš jų, įvardykite norimas eilės tvarka:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Langų grupavimas

Grupė – tai keli langai, besidalijantys viena plytele, kaip skirtukai. Langus grupuojate naudodami `Super + G`. Kai esate grupėje, kiekvienas langas, kurį paleidžiate, kol ji aktyvi, priklausys grupei. Tarp šių sugrupuotų langų galite judėti naudodami `Super + Ctrl + Arrow Left/Right` arba `Super + Alt + 1/2/3/4`, kad eitumėte tiesiai prie sugrupuotų langų eilės tvarka.

Galite perkelti langą iš grupės su `Super + Alt + G` arba išardyti visą grupę dar kartą paspaudę `Super + G`. Galiausiai galite perkelti langus iš už grupės ribų į ją su `Super + Alt + Arrows`.

### Iškeliami langai

Galite iškelti langą iš jo darbo srities paskirties su `Super + O`. Tai prisegs jį kaip slankųjį langą, kuris seka jus į bet kurią darbo sritį, į kurią einate. Puikiai tinka vaizdo leistuvėms ir panašiems dalykams.

![Veiklos stebėjimo programa, iškelta ir slankanti virš dviejų plytelėmis išdėstytų langų](images/navigation-popped-window.webp)

### Scratchpad darbo sritis

Yra speciali viso dydžio scratchpad darbo sritis, kuri perdengia bet kurią darbo sritį, kurioje šiuo metu esate. Tai, kas joje yra, pasiekiate naudodami `Super + S`, o langus ten dedate naudodami `Super + Alt + S`.

Ji puikiai tinka valdikliams arba terminalui, su kuriuo norite greitai sąveikauti nepalikdami dabartinės darbo srities.

### Quake konsolė

Galiausiai yra pusės aukščio Quake konsolė, kuri nusileidžia virš bet kurios darbo srities, kurioje šiuo metu esate. Perjunkite ją su `Super + the key above Tab` (grave JAV išdėstymuose) ir padėkite ten langą naudodami `Super + Shift + the key above Tab`.

Pirmą kartą atsidariusi ji paleidžia terminalą. Jei verčiau ten norėtumėte savo numatytojo [agent](32-ai.md), pasirinkite jį skiltyje _Setup > Keyboard > Qconsole_. Kompiuteriai, įdiegti prieš atsirandant šiam nustatymui, lieka su agentu, kol jo nepakeisite.

Kol konsolėje yra vienas langas, ji nusileidžia kaip centre esantis skydelis, užuot išsitempusi per ekraną. Padėkite joje antrą programą ir ji grįš į visą plotį, kad abu turėtų vietos būti vienas šalia kito.

Kad perkeltumėte langą iš scratchpad arba konsolės, nusiųskite jį tiesiai į kitą darbo sritį su kažkuo panašiu į `Super + Shift + 1`.

### Reikia šiek tiek priprasti!

Užtrunka šiek tiek laiko priprasti taip naršyti darbalaukyje, bet kai priprasite, bus sunku grįžti prie įprastos pele valdomos darbalaukio patirties!
