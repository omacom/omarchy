# Langai ir darbo sritys

Omarchy yra plytelių principu veikiantis darbalaukis: langai išsidėsto taip, kad užpildytų ekraną, užuot persidengę, o tarp jų ir tarp darbo sričių (virtualių darbalaukių) judate klaviatūra. Viskas Omarchy sistemoje vyksta klaviatūra. _VISKAS!_

Kai sistema paleidžiama pirmą kartą, gaunate tuščią darbo sritį su viršutine juosta ir doku, ir galite spustelėti programą doke arba Omarchy logotipą viršutinėje juostoje. Tačiau greičiausias būdas yra paspausti `Super + Space`, kad atvertumėte Omarchy meniu, o iš čia galite padaryti beveik viską.

![Tuščia darbo sritis su viršutine juosta viršuje ir prisegtų programų doku apačioje](images/navigation-dock.webp)

Tačiau Omarchy meniu net nėra skirtas būti pagrindiniu būdu valdyti sistemą didžiąją laiko dalį. Galite veikti dar greičiau! Visos svarbiausios programos yra tiesiogiai susietos su atskirais sparčiaisiais klavišais. Terminalą paleidžiate su `Super + Return`, o naršyklę – su `Super + Shift + Return`. Pabandykite padaryti vieną po kito ir pamatysite Hyprland plytelių išdėstymo magiją veiksmuose:

![Naršyklė ir terminalas, išdėstyti plytelėmis vienas šalia kito](images/navigation-browser-terminal.webp)

Tada galite paspausti `Super + J`, kad sudėtumėte juos vieną ant kito, užuot dėjus vieną šalia kito:

![Naršyklė, sudėta ant terminalo viršaus](images/navigation-stacked.webp)

Paspauskite `Super + J` dar kartą, kad grąžintumėte juos į padėtis vieną šalia kito. Tada, būdami naršyklėje, pabandykite `Super + Shift + Arrow Right`, kad sukeistumėte langus vietomis.

Dabar pabandykite `Super + Shift + T`, kad paleistumėte Activity Monitor. Jis pasirodys kaip slankiojantis langas su pavadinimo juosta, už kurios jį galima vilkti, ir mygtukais jam sumažinti, padidinti, išdėstyti plytelėmis ir uždaryti. Kiekvienas slankiojantis langas tokią gauna, kad ir kur jis būtų. Galite jį išdėstyti plytelėmis naudodami jo plytelių mygtuką arba `Super + T` (ir paspauskite tai dar kartą, kad jis vėl taptų slankiojantis, nes plytelėmis išdėstytas langas pavadinimo juostos neturi). Dabar paspauskite `Super + Shift + F`, kad atvertumėte failų tvarkyklę. Turėsite tvarkingą keturių dalių išdėstymą:

![Keturi plytelėmis išdėstyti langai: naršyklė, terminalas, veiklos stebėjimo programa ir failų tvarkyklė](images/navigation-fourway-tiling.webp)

### Judėjimas

Tai yra spartieji klavišai, kuriuos naudosite visą dieną. Visas sąrašas yra [spartieji klavišai](10-hotkeys.md), o `Super + K` jį parodo ekrane.

| Spartusis klavišas | Funkcija |
| --- | --- |
| `Super + Arrow` | Perkelia židinį į langą ta kryptimi. Žymeklis persikelia į jo centrą, o ekrano krašte židinys tęsiasi į monitorių toje pusėje |
| `Super + Shift + Arrow` | Sukeičia langą su langu ta kryptimi |
| `Super + 2` | Pereina į antrą darbo sritį |
| `Super + Shift + 2` | Perkelia sufokusuotą langą į antrą darbo sritį (`Super + Shift + 1` jį perkelia atgal) |
| `Super + Shift + Alt + 2` | Perkelia sufokusuotą langą į antrą darbo sritį nepersijungiant į ją |
| `Super + W` arba `Super + Q` | Uždaro langą |
| `Ctrl + Alt + Delete` | Uždaro visus langus |
| `Super + F` | Visas ekranas |
| `Super + Alt + F` | Visas plotis, paliekant viršutinę juostą |
| `Super + Ctrl + F` | Visas ekranas lango viduje (tinka YouTube!) |

Jei laikysite nuspaustą `Super` ir pele spustelėsite langą, galėsite pertvarkyti, kur jis yra. Jei laikysite `Super` ir naudosite dešinįjį pelės mygtuką, galėsite laisvai keisti lango dydį.

### Daugiau nei vienas monitorius

Kai monitorių yra daugiau nei vienas, kiekvienas monitorius turi savo darbo sritis nuo 1 iki 10, o kiekvieno monitoriaus viršutinė juosta rodo jo paties darbo sritis ir tą, kurią jis rodo.

- `Super + 2` pereina į antrą monitoriaus, kuriame esate, darbo sritį.
- `Super + Tab` ciklais pereina per monitoriaus, kuriame esate, darbo sritis.
- `Super + Shift + Ctrl + Arrows` perkelia langą, kuriame esate, į monitorių ta kryptimi, į darbo sritį, kurią jis rodo.
- `Super + Shift + Alt + Arrows` perkelia darbo sritį, kurioje esate, į monitorių ta kryptimi, kur ji gauna tą patį numerį, jei jis laisvas.

Monitorius išlaiko savo darbo sritis, kai jį atjungiate: jos prisijungia prie kito ekrano, sunumeruotos po tų, kurias jis jau turi, ir grįžta su senaisiais numeriais, kai monitorius sugrįžta.

### Dwindle ir slenkantis išdėstymai

Numatytasis Omarchy išdėstymas vadinamas dwindle. Jis visą laiką laiko visus langus, kuriuos atidarote vienoje darbo srityje, matomus, net jei tenka juos sumažinti.

![Dwindle išdėstymas su trimis langais, bendrinančiais vieną darbo sritį](images/navigation-dwindle-layout.webp)

Tačiau taip pat galite pasirinkti darbo sritį paversti slenkančiu išdėstymu, kur langai išrikiuojami vienas šalia kito už matomo ekrano krašto. Arba galite ją padaryti slankiojančią, kur langai laisvai persidengia ir juos išdėstote patys.

![Slenkantis išdėstymas su dviem viso aukščio langais ir pranešimu, kad darbo srities išdėstymas nustatytas kaip slenkantis](images/navigation-scrolling-layout.webp)

Paspaudus `Super + L`, viena darbo sritis tampa slankiojanti, paspaudus dar kartą ji tampa slenkanti, o trečias paspaudimas ją grąžina į dwindle. `Super + Alt + L` pereina per juos kita kryptimi.

Viršutinė juosta pažymi darbo sritį, kurioje esate, jos išdėstymu: kvadratas reiškia dwindle, trikampis – slankiojantį, o apskritimas – slenkantį. Spustelėjus tą ženklą, išdėstymas taip pat keičiamas ciklais, ir tą patį daro ekrano klavišas nešiojamuosiuose kompiuteriuose, kurie jį turi.

Pasirinkimas taikomas kiekvienai darbo sričiai atskirai ir išlieka. Taigi darbo sritį 1 galite laikyti dwindle režimu naršymui, o darbo sritį 2 – slenkančiu režimu kodui, ir jos tokios sugrįš po paleidimo iš naujo.

Langas, kuris vis tiek yra slankiojantis (tas, kurį iškėlėte su `Super + T`, arba programa, kuri visada atsidaro slankiojanti), lieka slankiojantis, kai darbo sritis grįžta į plytelių išdėstymą.

### Numatytasis išdėstymas

Naujos darbo sritys ir bet kurios, kurioms nesuteikėte savo išdėstymo su `Super + L`, naudoja numatytąjį išdėstymą. Pasirinkite jį skiltyje _Appearance > Workspace Layout_: Tiling, Floating arba Scrolling. `omarchy hyprland workspace layout default scrolling` jį nustato iš terminalo.

Pakeitus numatytąjį išdėstymą, kiekviena darbo sritis be langų nustatoma iš naujo pagal jį, o ta, kurioje yra langų, išlaiko turimą išdėstymą. Į doką sumažintas langas vis tiek laikomas langu darbo srityje, kurią jis paliko.

### Slankiojančios darbo sritys

Slankiojanti darbo sritis veikia kaip tradicinis darbalaukis: langai persidengia, o jūs juos judinate ir keičiate jų dydį patys. Kiekvienas langas gauna pavadinimo juostą jūsų temos spalvomis su mygtukais sumažinti, padidinti, išdėstyti plytelėmis ir uždaryti.

![Slankiojanti darbo sritis su persidengiančiais langais, kurių kiekvienas turi pavadinimo juostą ir mygtukus sumažinti, padidinti, išdėstyti plytelėmis ir uždaryti](images/navigation-floating-workspace.webp)

- Spustelėkite langą, kad iškeltumėte jį į priekį.
- Keiskite jo dydį nuo bet kurio krašto ar kampo.
- Dukart spustelėkite pavadinimo juostą, kad padidintumėte langą palikdami viršutinę juostą matomą, ir dar kartą, kad atgautumėte jo seną dydį.
- `Super + M` taip pat sumažina sufokusuotą langą. Sumažintas langas laukia doke; spustelėkite jo programą, kad jį sugrąžintumėte.

Chrome ir kitos Chromium pagrindu veikiančios naršyklės gauna tą pačią pavadinimo juostą, nes Omarchy jas nustato naudoti sistemos pavadinimo juostą. Naršyklė, kurią perjungėte atgal į jos pačios rėmą, praleidžia pavadinimo juostą ir vietoj to naudoja savo antraštę; `Super + Alt + F` ją padidina, o `Super + M` ją sumažina.

### Dokas

Kiekviena darbo sritis turi doką su jūsų prisegtomis programomis, viskuo, kas veikia, ir programų mygtuku, kuris atveria kiekvienos programos tinklelį. `Super + Alt + Space` ir _Apps_ Omarchy meniu taip pat atveria tą tinklelį. Dokas lieka matomas, kol darbo sritis yra tuščia, o kai darbo srityje atsiranda langas, jis slepiasi, kol žymeklis pasiekia jo kraštą. Viso ekrano langas jį paslepia visiškai.

![Dokas, rodomas virš dviejų plytelėmis išdėstytų langų – failų tvarkyklės ir Neovim](images/navigation-dock-windows.webp)

![Programų tinklelis su paieškos lauku ir kiekvienos įdiegtos programos piktograma](images/navigation-apps-grid.webp)

| Atlikite tai | Norėdami |
| --- | --- |
| Spustelėkite programą | Ją atidaryti arba iškelti jos langą į priekį. Spustelėkite dar kartą, kad ciklais pereitumėte per jos langus |
| Viduriniuoju mygtuku spustelėkite programą | Atidaryti naują langą |
| Dešiniuoju mygtuku spustelėkite programą | Ją laikyti doke, išimti iš jo arba ją uždaryti |
| Vilkite piktogramą išilgai doko | Ją perkelti. Įvilkus veikiančią programą tarp kitų, ji ten pasiliks |
| Vilkite programų mygtuką link kito ekrano krašto | Ten perkelti doką |
| Dešiniuoju mygtuku spustelėkite programų mygtuką | Nustatyti _Position_, _Layout_, _Visibility_ ir _Background_ |
| Dešiniuoju mygtuku spustelėkite programą tinklelyje arba paspauskite `Delete` | Ją pašalinti |

Kelios programos į spustelėjimą atsako kitaip. Files sugrąžina langą tik iš darbo srities, kurioje esate, o kitu atveju atidaro naują. Terminal ir Agent visada paleidžia kitą langą, nors sumažintas langas pirmiausia sugrįžta. Programos, kurias laikote doke, yra išblukusios, kol jos neveikia.

Programų mygtuko meniu, _Appearance_ Omarchy meniu ir komandos terminale keičia tuos pačius nustatymus:

| Nustatymas | Ką jis daro | Omarchy meniu | Iš terminalo |
| --- | --- | --- | --- |
| _Position_ | Parenka ekrano kraštą, kuriame yra dokas | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Nustato [numatytąjį išdėstymą](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Laiko doką visada įjungtą, leidžia pirmajai programai jį paslėpti arba laiko jį visada paslėptą | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Visada laiko piktogramas _Glassy_ arba _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Nebent nustatote foną, piktogramos tuščioje darbo srityje stovi plikos, o ant stiklinės lentynos, kuri sulieja tai, kas už jų, kai darbo srityje atsiranda langas.

Norėdami doką išjungti, naudokite _Appearance > Dock > Visibility > Disable_ arba `omarchy dock visibility off`.

### Darbalaukio piktogramos

Darbalaukis, toks, koks jis pateikiamas, yra plikas. _Appearance > Desktop Icons_ padeda piktogramas kairėje arba dešinėje jo pusėje jūsų kompiuteriui, namų aplankui, dokumentams, diskui, tinklui, naršyklei, terminalui, nustatymams ir šiukšlinei. Dukart spustelėkite vieną, kad ją atidarytumėte.

Norėdami turėti tik kai kurias iš jų, įvardykite tas, kurių norite, eilės tvarka:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Langų grupavimas

Grupė yra keli langai, bendrinantys vieną plytelę, kaip skirtukai. Langus grupuojate naudodami `Super + G`. Kai esate grupėje, kiekvienas langas, kurį paleidžiate, kol tai aktyvu, priklausys grupei. Tarp šių sugrupuotų langų galite judėti naudodami `Super + Ctrl + Arrow Left/Right` arba `Super + Alt + 1/2/3/4`, kad pereitumėte tiesiai į sugrupuotus langus eilės tvarka.

Galite langą iškelti iš grupavimo su `Super + Alt + G` arba išardyti visą grupę dar kartą paspausdami `Super + G`. Galiausiai langus, esančius už grupės ribų, galite į ją perkelti su `Super + Alt + Arrows`.

### Langų iškėlimas

Galite langą iškelti iš jo darbo srities paskyrimo su `Super + O`. Tai jį prisegs kaip slankiojantį langą, kuris seka jus į bet kurią darbo sritį, į kurią einate. Puikiai tinka vaizdo leistuvams ir panašiems dalykams.

![Veiklos stebėjimo programa, iškelta ir slankiojanti virš dviejų plytelėmis išdėstytų langų](images/navigation-popped-window.webp)

### Scratchpad darbo sritis

Yra speciali viso dydžio scratchpad darbo sritis, kuri uždengia bet kurią darbo sritį, kurioje šiuo metu esate. Tai, kas joje yra, pasiekiate naudodami `Super + S`, o langus ten dedate naudodami `Super + Alt + S`.

Ji puikiai tinka valdikliams ar terminalui, su kuriuo norite greitai sąveikauti nepalikdami dabartinės darbo srities.

### Quake konsolė

Galiausiai yra pusės aukščio Quake konsolė, kuri nusileidžia virš bet kurios darbo srities, kurioje šiuo metu esate. Ją perjungiate su `Super + the key above Tab` (grave JAV išdėstymuose), o langą ten dedate naudodami `Super + Shift + the key above Tab`.

Pirmą kartą atsidariusi ji paleidžia terminalą. Jei verčiau ten norėtumėte savo numatytojo [agento](32-ai.md), pasirinkite jį skiltyje _Setup > Keyboard > Qconsole_. Įrenginiai, įdiegti prieš atsirandant šiam nustatymui, lieka su agentu, kol jo nepakeičiate.

Kol konsolėje yra vienas langas, ji nusileidžia kaip centre esantis skydelis, užuot apėmusi visą ekraną. Padėkite į ją antrą programą ir ji grįš į visą plotį, kad abi turėtų vietos būti viena šalia kitos.

Norėdami langą perkelti iš scratchpad arba konsolės, siųskite jį tiesiai į kitą darbo sritį su kažkuo panašiu į `Super + Shift + 1`.

### Reikia šiek tiek priprasti!

Prireikia šiek tiek laiko priprasti taip naršyti darbalaukį, bet kai priprasite, bus sunku grįžti prie tradicinės pele valdomo darbalaukio patirties!
