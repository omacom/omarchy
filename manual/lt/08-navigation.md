# Langai ir darbo sritys

Omarchy yra darbalaukis su plytelių išdėstymu: langai patys išsidėsto taip, kad užpildytų ekraną, užuot persidengę, o tarp jų ir tarp darbo sričių (virtualių darbalaukių) judate klaviatūra. Viskas Omarchy sistemoje vyksta per klaviatūrą. _VISKAS!_

Kai sistema paleidžiama pirmą kartą, gaunate tuščią darbo sritį su viršutine juosta ir doku, ir galite spustelėti programą doke arba Omarchy logotipą viršutinėje juostoje. Tačiau greitasis būdas yra paspausti `Super + Space`, kad atvertumėte Omarchy meniu, o iš čia galite padaryti beveik viską.

![Tuščia darbo sritis su viršutine juosta viršuje ir doku su prisegtomis programomis apačioje](images/navigation-dock.webp)

Tačiau Omarchy meniu net nėra skirtas būti pagrindiniu būdu valdyti sistemą didžiąją laiko dalį. Galite dar greičiau! Visos svarbiausios programos yra tiesiogiai susietos su atskirais sparčiaisiais klavišais. Terminalą paleidžiate su `Super + Return`, o naršyklę – su `Super + Shift + Return`. Pabandykite padaryti vieną po kito ir pamatysite Hyprland plytelių išdėstymo magiją:

![Naršyklė ir terminalas, išdėstyti plytelėmis vienas šalia kito](images/navigation-browser-terminal.webp)

Tada galite paspausti `Super + J`, kad sudėtumėte juos vieną ant kito, o ne vieną šalia kito:

![Naršyklė sudėta ant terminalo viršaus](images/navigation-stacked.webp)

Paspauskite `Super + J` dar kartą, kad grąžintumėte juos į padėtis vieną šalia kito. Tada, būdami naršyklėje, pabandykite `Super + Shift + Arrow Right`, kad sukeistumėte langus.

Dabar pabandykite `Super + Shift + T`, kad paleistumėte Activity Monitor. Jis pasirodys kaip slankiojantis langas su antraštės juosta, už kurios jį galite vilkti, ir mygtukais jam sumažinti, padidinti, išdėstyti plytelėmis ir uždaryti. Kiekvienas slankiojantis langas tokią gauna, kad ir kur jis būtų. Galite jį išdėstyti plytelėmis naudodami jo plytelių mygtuką arba `Super + T` (ir paspausti tai dar kartą, kad jis vėl taptų slankiojantis, nes plytelėmis išdėstytas langas antraštės juostos neturi). Dabar paspauskite `Super + Shift + F`, kad atvertumėte failų tvarkyklę. Turėsite tvarkingą keturių langų išdėstymą:

![Keturi plytelėmis išdėstyti langai: naršyklė, terminalas, Activity Monitor ir failų tvarkyklė](images/navigation-fourway-tiling.webp)

### Judėjimas

Tai yra spartieji klavišai, kuriuos naudosite visą dieną. Visas sąrašas yra [spartieji klavišai](10-hotkeys.md), o `Super + K` jį parodo ekrane.

| Spartusis klavišas | Funkcija |
| --- | --- |
| `Super + Arrow` | Perkelti židinį į langą ta kryptimi. Žymeklis perkeliamas į jo centrą, o ekrano krašte židinys pereina į monitorių toje pusėje |
| `Super + Shift + Arrow` | Sukeisti langą su langu ta kryptimi |
| `Super + 2` | Eiti į antrąją darbo sritį |
| `Super + Shift + 2` | Perkelti sufokusuotą langą į antrąją darbo sritį (`Super + Shift + 1` jį perkelia atgal) |
| `Super + Shift + Alt + 2` | Perkelti sufokusuotą langą į antrąją darbo sritį neperjungiant į ją |
| `Super + W` or `Super + Q` | Uždaryti langą |
| `Ctrl + Alt + Delete` | Uždaryti visus langus |
| `Super + F` | Visas ekranas |
| `Super + Alt + F` | Visas plotis, paliekant viršutinę juostą |
| `Super + Ctrl + F` | Visas ekranas lango viduje (gerai tinka YouTube!) |

Jei laikysite nuspaudę `Super` ir pele spustelėsite langą, galėsite pertvarkyti, kur jis yra. Jei laikysite `Super` ir naudosite dešinįjį pelės mygtuką, galėsite laisvai keisti lango dydį.

### Daugiau nei vienas monitorius

Turint daugiau nei vieną monitorių, kiekvienas monitorius turi savo darbo sritis nuo 1 iki 10, o kiekvieno monitoriaus viršutinė juosta rodo jo darbo sritis ir tą, kurią jis rodo.

- `Super + 2` eina į antrąją monitoriaus, kuriame esate, darbo sritį.
- `Super + Tab` pereina per monitoriaus, kuriame esate, darbo sritis.
- `Super + Shift + Ctrl + Arrows` perkelia langą, kuriame esate, į monitorių ta kryptimi, į jo rodomą darbo sritį.
- `Super + Shift + Alt + Arrows` perkelia darbo sritį, kurioje esate, į monitorių ta kryptimi, kur ji gauna tą patį numerį, jei jis laisvas.

Monitorius išlaiko savo darbo sritis, kai jį atjungiate: jos prisijungia prie kito ekrano darbo sričių, sunumeruotos po tų, kurias jis jau turi, ir grįžta su savo senais numeriais, kai monitorius sugrįžta.

### Dwindle prieš slenkantį išdėstymą

Numatytasis Omarchy išdėstymas vadinamas dwindle. Jis laiko visus langus, kuriuos atidarote vienoje darbo srityje, visą laiką matomus, net jei turi juos sumažinti.

![Dwindle išdėstymas su trimis langais, besidalijančiais viena darbo sritimi](images/navigation-dwindle-layout.webp)

Tačiau taip pat galite pasirinkti darbo sritį paversti slenkančiu išdėstymu, kur langai išrikiuoti vienas šalia kito už matomo ekrano krašto. Arba galite ją padaryti slankiąją, kur langai laisvai persidengia ir juos išdėstote patys.

![Slenkantis išdėstymas su dviem viso aukščio langais ir pranešimu, kad darbo srities išdėstymas nustatytas į slenkantį](images/navigation-scrolling-layout.webp)

Paspaudus `Super + L`, viena darbo sritis paverčiama slankiąja, paspaudus dar kartą ji paverčiama slenkančia, o trečias paspaudimas ją grąžina į dwindle. `Super + Alt + L` pereina per juos kita kryptimi.

Viršutinė juosta pažymi darbo sritį, kurioje esate, jos išdėstymu: kvadratu – dwindle, trikampiu – slankiajam ir apskritimu – slenkančiam. Spustelėjus tą ženklą, išdėstymas taip pat keičiamas ciklu, kaip ir ekrano klavišu nešiojamuosiuose kompiuteriuose, kurie tokį turi.

Pasirinkimas yra atskiras kiekvienai darbo sričiai ir jis išlieka. Taigi galite palikti 1 darbo sritį su dwindle naršymui, o 2 darbo sritį su slenkančiu išdėstymu kodui, ir jos tokios sugrįš po paleidimo iš naujo.

Langas, kuris ir taip yra slankiojantis (tas, kurį iškėlėte su `Super + T`, arba programa, kuri visada atsidaro slankiojanti), lieka slankiojantis, kai darbo sritis grįžta į plytelių išdėstymą.

### Numatytasis išdėstymas

Naujos darbo sritys ir bet kuri, kuriai nesate suteikę savo išdėstymo su `Super + L`, naudoja numatytąjį išdėstymą. Pasirinkite jį skiltyje _Appearance > Workspace Layout_: Tiling, Floating arba Scrolling. `omarchy hyprland workspace layout default scrolling` jį nustato iš terminalo.

Pakeitus numatytąjį išdėstymą, kiekviena darbo sritis be langų nustatoma iš naujo į jį, o ta, kurioje yra langų, išlaiko turimą išdėstymą. Langas, sumažintas į doką, vis tiek laikomas langu darbo srityje, kurią jis paliko.

### Slankiosios darbo sritys

Slankioji darbo sritis veikia kaip tradicinis darbalaukis: langai persidengia, o jūs juos perkeliate ir jų dydį keičiate patys. Kiekvienas langas gauna antraštės juostą jūsų temos spalvomis su mygtukais sumažinti, padidinti, išdėstyti plytelėmis ir uždaryti.

![Slankioji darbo sritis su persidengiančiais langais, kurių kiekvienas turi antraštės juostą ir sumažinimo, padidinimo, išdėstymo plytelėmis ir uždarymo mygtukus](images/navigation-floating-workspace.webp)

- Spustelėkite langą, kad iškeltumėte jį į priekį.
- Keiskite jo dydį nuo bet kurio krašto ar kampo.
- Dukart spustelėkite antraštės juostą, kad padidintumėte langą palikdami viršutinę juostą matomą, ir dar kartą, kad susigrąžintumėte senąjį jo dydį.
- `Super + M` taip pat sumažina sufokusuotą langą. Sumažintas langas laukia doke; spustelėkite jo programą, kad jį susigrąžintumėte.

Chrome ir kitos Chromium pagrindu veikiančios naršyklės gauna tą pačią antraštės juostą, nes Omarchy nustato joms naudoti sistemos antraštės juostą. Naršyklė, kurią perjungėte atgal į jos pačios rėmelį, praleidžia antraštės juostą ir vietoj to naudoja savo antraštę; `Super + Alt + F` ją padidina, o `Super + M` ją sumažina.

### Dokas

Kiekviena darbo sritis turi doką su jūsų prisegtomis programomis, viskuo, kas veikia, ir programų mygtuku, kuris atveria visų programų tinklelį. `Super + Alt + Space` ir _Apps_ Omarchy meniu taip pat atveria tą tinklelį. Dokas lieka iškeltas, kol darbo sritis tuščia, o kai darbo srityje yra langas, jis slepiasi, kol žymeklis pasiekia jo kraštą. Viso ekrano langas jį paslepia visiškai.

![Dokas, rodomas virš dviejų plytelėmis išdėstytų langų – failų tvarkyklės ir Neovim](images/navigation-dock-windows.webp)

![Programų tinklelis su paieškos lauku ir piktograma kiekvienai įdiegtai programai](images/navigation-apps-grid.webp)

| Padarykite tai | Kad |
| --- | --- |
| Spustelėkite programą | Atvertumėte ją arba iškeltumėte jos langą į priekį. Spustelėkite dar kartą, kad pereitumėte per jos langus |
| Viduriniuoju mygtuku spustelėkite programą | Atvertumėte naują langą |
| Dešiniuoju mygtuku spustelėkite programą | Paliktumėte ją doke, pašalintumėte ją iš jo arba ją uždarytumėte |
| Vilkite piktogramą palei doką | Ją perkeltumėte. Įvilkus veikiančią programą tarp kitų, ji ten paliekama |
| Vilkite programų mygtuką link kito ekrano krašto | Perkeltumėte doką ten |
| Dešiniuoju mygtuku spustelėkite programų mygtuką | Nustatytumėte _Position_, _Layout_, _Visibility_ ir _Background_ |
| Dešiniuoju mygtuku spustelėkite programą tinklelyje arba paspauskite `Delete` | Ją pašalintumėte |

Kelios programos į spustelėjimą atsako kitaip. Files susigrąžina langą tik iš darbo srities, kurioje esate, o kitu atveju atveria naują. Terminal ir Agent visada paleidžia kitą langą, nors sumažintas langas sugrįžta pirmas. Programos, kurias laikote doke, yra išblukusios, kol neveikia.

Programų mygtuko meniu, _Appearance_ Omarchy meniu ir komandos terminale keičia tuos pačius nustatymus:

| Nustatymas | Ką jis daro | Omarchy meniu | Iš terminalo |
| --- | --- | --- | --- |
| _Position_ | Pasirenka ekrano kraštą, ant kurio yra dokas | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Nustato [numatytąjį išdėstymą](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Laiko doką visada įjungtą, leidžia pirmajai programai jį paslėpti arba laiko jį visada paslėptą | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Laiko piktogramas visada _Glassy_ arba _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Jei nenustatote fono, piktogramos stovi plikos tuščioje darbo srityje, o ant stiklinės lentynos, kuri sulieja tai, kas už jų, kai darbo srityje yra langas.

Norėdami išjungti doką, naudokite _Appearance > Dock > Visibility > Disable_ arba `omarchy dock visibility off`.

### Darbalaukio piktogramos

Darbalaukis, koks jis pateikiamas, yra plikas. _Appearance > Desktop Icons_ išdėsto piktogramas kairėje arba dešinėje jo pusėje jūsų kompiuteriui, namų aplankui, dokumentams, diskui, tinklui, naršyklei, terminalui, nustatymams ir šiukšlinei. Dukart spustelėkite vieną, kad ją atvertumėte.

Norėdami turėti tik kai kurias iš jų, įvardykite tas, kurių norite, eilės tvarka:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Langų grupavimas

Grupė yra keli langai, besidalijantys viena plytele, kaip skirtukai. Langus grupuojate naudodami `Super + G`. Kai esate grupėje, kiekvienas langas, kurį paleidžiate, kol ji aktyvi, priklausys grupei. Tarp šių sugrupuotų langų galite judėti naudodami `Super + Ctrl + Arrow Left/Right` arba `Super + Alt + 1/2/3/4`, kad eitumėte tiesiai į sugrupuotus langus eilės tvarka.

Galite perkelti langą iš grupavimo su `Super + Alt + G` arba išardyti visą grupę dar kartą paspausdami `Super + G`. Galiausiai galite perkelti langus už grupės ribų į ją su `Super + Alt + Arrows`.

### Langų iškėlimas

Galite iškelti langą iš jam skirtos vietos darbo srityje su `Super + O`. Tai jį prisegs kaip slankiojantį langą, kuris seka jus į bet kurią darbo sritį, į kurią einate. Puikiai tinka vaizdo grotuvams ir panašiems.

![Activity Monitor iškeltas ir slankiojantis virš dviejų plytelėmis išdėstytų langų](images/navigation-popped-window.webp)

### Scratchpad darbo sritis

Yra speciali viso dydžio Scratchpad darbo sritis, kuri uždengia bet kurią darbo sritį, kurioje šiuo metu esate. Tai, kas joje yra, pasiekiate naudodami `Super + S`, o langus ten dedate naudodami `Super + Alt + S`.

Ji gerai tinka valdikliams ar terminalui, su kuriuo norite greitai sąveikauti nepalikdami dabartinės darbo srities.

### Quake konsolė

Galiausiai yra pusės aukščio Quake konsolė, kuri nusileidžia virš bet kurios darbo srities, kurioje šiuo metu esate. Perjunkite ją su `Super + the key above Tab` (JAV išdėstymuose – grave), o langą ten padėkite naudodami `Super + Shift + the key above Tab`.

Pirmą kartą ją atvėrus, ji paleidžia jūsų numatytąjį [agent](32-ai.md) arba paprašo pasirinkti vieną, jei dar nesate jo pasirinkę. Kol konsolėje yra vienas langas, ji nusileidžia kaip centre išdėstytas skydelis, o ne apima visą ekraną. Padėkite joje antrą programą ir ji grįš į visą plotį, kad abi turėtų vietos būti viena šalia kitos.

Norėdami perkelti langą iš Scratchpad ar konsolės, nusiųskite jį tiesiai į kitą darbo sritį su kažkuo panašiu į `Super + Shift + 1`.

### Reikia šiek tiek priprasti!

Prireikia šiek tiek laiko priprasti taip naršyti darbalaukyje, bet kai priprasite, bus sunku grįžti prie tradicinės pele valdomos darbalaukio patirties!
