# Langai ir darbo erdvės

Omarchy yra plytelėmis išdėstoma darbalaukio aplinka: langai patys išsidėsto taip, kad užpildytų ekraną, užuot persidengę, o tarp jų ir tarp darbo erdvių (virtualių darbalaukių) judate klaviatūra. Viskas Omarchy sistemoje vyksta klaviatūra. _VISKAS!_

Greičiausias būdas to išmokti yra leisti Omi jums parodyti: Omarchy meniu pasirinkite _Mokytis > Ekskursija su Omi_ arba spustelėkite pranešimą, kurį gaunate naujai įdiegę sistemą. Ji atidaro kelias programas, jas pastumdo ir tada leidžia jums patiems išbandyti sparčiuosius klavišus. Tai užtrunka porą minučių, įjungia garsą, jei jis nutildytas, ir sustoja paspaudus `Super + D`.

Pirmą kartą paleidus sistemą, gaunate tuščią darbo erdvę su viršutine juosta ir doku, ir galite spustelėti programą doke arba Omarchy logotipą viršutinėje juostoje. Bet greitas būdas yra paspausti `Super + Space`, kad būtų parodytas Omarchy meniu, o iš čia galite padaryti beveik viską.

![Tuščia darbo erdvė su viršutine juosta viršuje ir prisegtų programų doku apačioje](images/navigation-dock.webp)

Bet Omarchy meniu net nėra skirtas būti pagrindiniu būdu sistemai valdyti didžiąją dalį laiko. Galite dar greičiau! Visos svarbiausios programos tiesiogiai susietos su atskirais sparčiaisiais klavišais. Terminalą paleidžiate su `Super + Return`, o naršyklę su `Super + Shift + Return`. Pabandykite vieną po kito ir pamatysite Hyprland plytelių išdėstymo magiją:

![Naršyklė ir terminalas, išdėstyti plytelėmis vienas šalia kito](images/navigation-browser-terminal.webp)

Tuomet galite paspausti `Super + J`, kad jie būtų sudėti vienas ant kito, o ne vienas šalia kito:

![Naršyklė, sudėta ant terminalo](images/navigation-stacked.webp)

Dar kartą paspauskite `Super + J`, kad grąžintumėte juos į padėtis vienas šalia kito. Tada, būdami naršyklėje, pabandykite `Super + Shift + Arrow Right`, kad sukeistumėte langus vietomis.

Dabar pabandykite `Super + Shift + T`, kad paleistumėte Activity Monitor. Ji pasirodys kaip plaukiojantis langas su pavadinimo juosta, už kurios jį galima vilkti, ir mygtukais sumažinti, padidinti, išdėstyti plytelėmis ir uždaryti. Kiekvienas plaukiojantis langas tokią gauna, kad ir kur jis būtų. Galite jį išdėstyti plytelėmis naudodami jo plytelių mygtuką arba `Super + T` (ir paspausti tai dar kartą, kad jis vėl taptų plaukiojantis, nes plytelėmis išdėstytas langas neturi pavadinimo juostos). Dabar paspauskite `Super + Shift + F`, kad atidarytumėte failų tvarkytuvę. Turėsite tvarkingą keturių dalių išdėstymą:

![Keturi plytelėmis išdėstyti langai: naršyklė, terminalas, Activity Monitor ir failų tvarkytuvė](images/navigation-fourway-tiling.webp)

### Judėjimas

Šiuos sparčiuosius klavišus naudosite visą dieną. Visas sąrašas yra [sparčiuosiuose klavišuose](10-hotkeys.md), o `Super + K` jį parodo ekrane.

| Spartusis klavišas | Funkcija |
| --- | --- |
| `Super + Arrow` | Perkelti fokusą į langą ta kryptimi. Žymeklis perkeliamas į jo centrą, o ekrano krašte fokusas pereina į tos pusės monitorių |
| `Super + Shift + Arrow` | Sukeisti langą su langu ta kryptimi |
| `Super + 2` | Eiti į antrą darbo erdvę |
| `Super + Shift + 2` | Perkelti fokusuotą langą į antrą darbo erdvę (`Super + Shift + 1` jį perkelia atgal) |
| `Super + Shift + Alt + 2` | Perkelti fokusuotą langą į antrą darbo erdvę nepersijungiant į ją |
| `Super + W` or `Super + Q` | Uždaryti langą |
| `Ctrl + Alt + Delete` | Uždaryti visus langus |
| `Super + F` | Visas ekranas |
| `Super + Alt + F` | Visas plotis, paliekant viršutinę juostą |
| `Super + Ctrl + F` | Visas ekranas lango viduje (tinka YouTube!) |

Jei laikysite nuspaudę `Super` ir pele spustelėsite langą, galėsite pertvarkyti, kur jis yra. Jei laikysite `Super` ir naudosite dešinįjį pelės mygtuką, galėsite laisvai keisti lango dydį.

### Daugiau nei vienas monitorius

Turint daugiau nei vieną monitorių, kiekvienas monitorius turi savo darbo erdvės nuo 1 iki 10, o kiekvieno monitoriaus viršutinė juosta rodo jo darbo erdvės ir tą, kurią jis rodo.

- `Super + 2` eina į antrą monitoriaus, kuriame esate, darbo erdvę.
- `Super + Tab` ciklu pereina per monitoriaus, kuriame esate, darbo erdvės.
- `Super + Shift + Ctrl + Arrows` perkelia langą, kuriame esate, į monitorių ta kryptimi, į darbo erdvę, kurią jis rodo.
- `Super + Shift + Alt + Arrows` perkelia darbo erdvę, kurioje esate, į monitorių ta kryptimi, kur ji gauna tą patį numerį, jei jis laisvas.

Monitorius išsaugo savo darbo erdvės, kai jį atjungiate: jos prisijungia prie kito ekrano, sunumeruotos po tų, kurias jis jau turi, ir grįžta su savo senais numeriais, kai monitorius sugrįžta.

### Dwindle ir slenkantis išdėstymas

Omarchy numatytasis išdėstymas vadinamas dwindle. Jis laiko visus langus, kuriuos atidarote vienoje darbo erdvėje, visada matomus, net jei tenka juos sumažinti.

![Dwindle išdėstymas su trimis langais, bendrinančiais vieną darbo erdvę](images/navigation-dwindle-layout.webp)

Bet taip pat galite pasirinkti darbo erdvę paversti slenkančiu išdėstymu, kuriame langai išrikiuoti vienas šalia kito už matomo ekrano krašto. Arba galite padaryti ją plaukiojančią, kurioje langai laisvai persidengia ir jūs patys juos išdėstote.

![Slenkantis išdėstymas su dviem viso aukščio langais ir pranešimu, kad darbo erdvės išdėstymas nustatytas kaip slenkantis](images/navigation-scrolling-layout.webp)

Paspaudus `Super + L`, viena darbo erdvė tampa plaukiojanti, paspaudus dar kartą ji tampa slenkanti, o trečias paspaudimas grąžina ją į dwindle. `Super + Alt + L` pereina per juos priešinga kryptimi.

Viršutinė juosta darbo erdvę, kurioje esate, pažymi jos išdėstymu: kvadratas reiškia dwindle, trikampis reiškia plaukiojantį, o apskritimas reiškia slenkantį. Spustelėjus tą ženklą taip pat ciklu keičiamas išdėstymas, ir taip pat veikia ekrano klavišas nešiojamuosiuose kompiuteriuose, kurie tokį turi.

Pasirinkimas yra kiekvienai darbo erdvei atskirai ir jis išlieka. Taigi galite 1 darbo erdvę laikyti dwindle naršymui, o 2 darbo erdvę slenkančią kodui, ir jos tokios sugrįš po paleidimo iš naujo.

Langas, kuris plaukioja bet kuriuo atveju (kurį iškėlėte su `Super + T` arba programa, kuri visada atsidaro plaukiojanti), lieka plaukiojantis, kai darbo erdvė grįžta į plytelių išdėstymą.

### Numatytasis išdėstymas

Naujos darbo erdvės ir visos, kurioms nesuteikėte savo išdėstymo su `Super + L`, naudoja numatytąjį išdėstymą. Pasirinkite jį skiltyje _Išvaizda > Darbo erdvės išdėstymas_: Plytelėmis, Plaukiojantis arba Slenkantis. `omarchy hyprland workspace layout default scrolling` jį nustato iš terminalo.

Pakeitus numatytąjį, kiekviena darbo erdvė be langų iš naujo nustatoma į jį, o darbo erdvė su langais išsaugo turimą išdėstymą. Langas, sumažintas į doką, vis tiek laikomas langu darbo erdvėje, kurią jis paliko.

### Plaukiojančios darbo erdvės

Plaukiojanti darbo erdvė veikia kaip tradicinis darbalaukis: langai persidengia, o jūs patys juos judinate ir keičiate jų dydį. Kiekvienas langas gauna pavadinimo juostą jūsų temos spalvomis su mygtukais sumažinti, padidinti, išdėstyti plytelėmis ir uždaryti.

![Plaukiojanti darbo erdvė su persidengiančiais langais, kurių kiekvienas turi pavadinimo juostą ir sumažinimo, padidinimo, plytelių išdėstymo ir uždarymo mygtukus](images/navigation-floating-workspace.webp)

- Spustelėkite langą, kad iškeltumėte jį į priekį.
- Keiskite jo dydį nuo bet kurio krašto ar kampo.
- Dukart spustelėkite pavadinimo juostą, kad padidintumėte langą, palikdami viršutinę juostą matomą, ir dar kartą, kad grąžintumėte jo seną dydį.
- `Super + M` taip pat sumažina fokusuotą langą. Sumažintas langas laukia doke; spustelėkite jo programą, kad jį sugrąžintumėte.

Chrome ir kitos Chromium pagrindu veikiančios naršyklės gauna tą pačią pavadinimo juostą, nes Omarchy nustato jas naudoti sistemos pavadinimo juostą. Naršyklė, kurią perjungėte atgal į jos pačios rėmą, praleidžia pavadinimo juostą ir vietoj to naudoja savo antraštę; `Super + Alt + F` ją padidina, o `Super + M` ją sumažina.

### Dokas

Kiekviena darbo erdvė turi doką su jūsų prisegtomis programomis, viskuo, kas veikia, ir programų mygtuku, kuris atidaro kiekvienos programos tinklelį. `Super + Alt + Space` ir _Programos_ Omarchy meniu taip pat atidaro tą tinklelį. Dokas lieka nuošalyje, kol darbo erdvė tuščia, o kai darbo erdvėje atsiranda langas, jis slepiasi, kol žymeklis pasiekia jo kraštą. Viso ekrano langas jį slepia visiškai.

![Dokas, rodomas virš dviejų plytelėmis išdėstytų langų, failų tvarkytuvės ir Neovim](images/navigation-dock-windows.webp)

![Programų tinklelis su paieškos lauku ir kiekvienos įdiegtos programos piktograma](images/navigation-apps-grid.webp)

| Atlikite tai | Kad |
| --- | --- |
| Spustelėkite programą | Ją atidarytumėte arba iškeltumėte jos langą į priekį. Spustelėkite dar kartą, kad ciklu pereitumėte per jos langus |
| Viduriniu mygtuku spustelėkite programą | Atidarytumėte naują langą |
| Dešiniuoju mygtuku spustelėkite programą | Ją laikytumėte doke, išimtumėte ją arba ją uždarytumėte |
| Vilkite piktogramą išilgai doko | Ją perkeltumėte. Įvilkus veikiančią programą tarp kitų, ji ten lieka |
| Vilkite programų mygtuką link kito ekrano krašto | Perkeltumėte doką ten |
| Dešiniuoju mygtuku spustelėkite programų mygtuką | Nustatytumėte _Position_, _Layout_, _Visibility_ ir _Background_ |
| Dešiniuoju mygtuku spustelėkite programą tinklelyje arba paspauskite `Delete` | Ją pašalintumėte |

Kelios programos į spustelėjimą reaguoja kitaip. Files sugrąžina tik langą iš darbo erdvės, kurioje esate, o kitu atveju atidaro naują. Terminal ir Agent visada paleidžia kitą langą, nors sumažintas langas sugrįžta pirmiausia. Programos, kurias laikote doke, yra išblukusios, kol jos neveikia.

Programų mygtuko meniu, _Appearance_ Omarchy meniu ir komandos terminale keičia tuos pačius nustatymus:

| Nustatymas | Ką jis daro | Omarchy meniu | Iš terminalo |
| --- | --- | --- | --- |
| _Position_ | Parenka ekrano kraštą, ant kurio yra dokas | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Nustato [numatytąjį išdėstymą](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Laiko doką visada įjungtą, leidžia pirmajai programai jį paslėpti arba laiko jį visada paslėptą | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Laiko piktogramas visada _Glassy_ arba _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Nebent nustatote foną, piktogramos stovi plikos tuščioje darbo erdvėje, o ant stiklinės lentynėlės, kuri sulieja viską, kas yra už jų, kai darbo erdvėje atsiranda langas.

Norėdami doką išjungti, naudokite _Appearance > Dock > Visibility > Disable_ arba `omarchy dock visibility off`. Tuomet jis pasirodo tik kol langas yra sumažintas, kad galėtumėte tą langą sugrąžinti, nebent juosta turi [langų sąrašą arba meniu juostą](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Darbalaukio piktogramos

Darbalaukis toks, koks jis yra, yra plikas. _Appearance > Desktop Icons_ deda piktogramas kairėje arba dešinėje jo pusėje jūsų kompiuteriui, namų aplankui, dokumentams, diskui, tinklui, naršyklei, terminalui, nustatymams ir šiukšlinei. Dukart spustelėkite vieną, kad ją atidarytumėte.

Norėdami turėti tik kai kurias iš jų, įvardykite norimas eilės tvarka:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Langų grupavimas

Grupė yra keli langai, bendrinantys vieną plytelę, kaip skirtukai. Langus grupuojate naudodami `Super + G`. Kai esate grupėje, kiekvienas langas, kurį paleidžiate, kol ji aktyvi, priklausys grupei. Tarp šių sugrupuotų langų galite judėti naudodami `Super + Ctrl + Arrow Left/Right` arba `Super + Alt + 1/2/3/4`, kad eitumėte tiesiai į sugrupuotus langus eilės tvarka.

Langą iš grupavimo galite iškelti su `Super + Alt + G` arba išardyti visą grupę dar kartą paspaudę `Super + G`. Galiausiai langus, esančius už grupės ribų, galite perkelti į ją su `Super + Alt + Arrows`.

### Langų iškėlimas

Langą galite iškelti iš jo darbo erdvės paskirstymo su `Super + O`. Tai jį prisegs kaip plaukiojantį langą, kuris seka jus į bet kurią darbo erdvę, į kurią einate. Puikiai tinka vaizdo grotuvams ir panašiems dalykams.

![Activity Monitor, iškelta ir plaukiojanti virš dviejų plytelėmis išdėstytų langų](images/navigation-popped-window.webp)

### Scratchpad darbo erdvė

Yra speciali viso dydžio scratchpad darbo erdvė, kuri uždengia darbo erdvę, kurioje šiuo metu esate. Tai, kas joje yra, pasiekiate naudodami `Super + S`, o langus ten dedate naudodami `Super + Alt + S`.

Ji puikiai tinka valdikliams ar terminalui, su kuriuo norite greitai sąveikauti nepalikdami dabartinės darbo erdvės.

### Quake konsolė

Galiausiai yra pusės aukščio Quake konsolė, kuri nusileidžia virš darbo erdvės, kurioje šiuo metu esate. Perjungiate ją su `Super + the key above Tab` (JAV išdėstymuose grave), o langą ten dedate naudodami `Super + Shift + the key above Tab`.

Pirmą kartą ją atidarius, ji paleidžia terminalą. Jei verčiau ten norėtumėte savo numatytojo [agent](32-ai.md), pasirinkite jį skiltyje _Setup > Keyboard > Qconsole_. Įrenginiai, įdiegti prieš atsirandant šiam nustatymui, lieka su agent, kol jo nepakeičiate.

Kol konsolėje yra vienas langas, ji nusileidžia kaip centre esantis skydelis, o ne apima ekraną. Įdėkite į ją antrą programą ir ji grįžta į visą plotį, kad abi turėtų vietos sėdėti viena šalia kitos.

Norėdami langą perkelti iš scratchpad arba konsolės, siųskite jį tiesiai į kitą darbo erdvę, pavyzdžiui, su `Super + Shift + 1`.

### Prie to reikia priprasti!

Reikia šiek tiek laiko priprasti taip naršyti darbalaukyje, bet kai priprasite, bus sunku grįžti prie tradicinės pele valdomos darbalaukio patirties!
