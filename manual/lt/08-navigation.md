# Langai ir darbo sritys

Omarchy yra darbalaukis su langų išdėstymu plytelėmis: langai išsidėsto taip, kad užpildytų ekraną, o ne persidengtų, o tarp jų ir tarp darbo sričių (virtualių darbalaukių) judate klaviatūra. Viskas Omarchy sistemoje vyksta klaviatūra. _VISKĄ!_

Kai sistema paleidžiama pirmą kartą, matote tuščią darbo sritį su viršutine juosta ir doku, ir galite spustelėti programą doke arba Omarchy logotipą viršutinėje juostoje. Tačiau greitasis būdas – paspausti `Super + Space`, kad atvertumėte Omarchy meniu, o iš čia galite padaryti beveik viską.

![Tuščia darbo sritis su viršutine juosta viršuje ir prisegtų programų doku apačioje](images/navigation-dock.webp)

Tačiau Omarchy meniu net nėra skirtas būti pagrindiniu sistemos valdymo būdu didžiąją laiko dalį. Galite veikti dar greičiau! Visos svarbiausios programos yra tiesiogiai susietos su atskirais sparčiaisiais klavišais. Terminalą paleidžiate su `Super + Return`, o naršyklę – su `Super + Shift + Return`. Pabandykite padaryti vieną po kito ir pamatysite Hyprland langų išdėstymo plytelėmis magiją:

![Naršyklė ir terminalas, išdėstyti plytelėmis greta](images/navigation-browser-terminal.webp)

Tada galite paspausti `Super + J`, kad sudėtumėte juos vieną ant kito, o ne greta:

![Naršyklė sudėta ant terminalo viršaus](images/navigation-stacked.webp)

Paspauskite `Super + J` dar kartą, kad grąžintumėte juos į greta esančias padėtis. Tada pabandykite `Super + Shift + Arrow Right`, būdami naršyklėje, kad sukeistumėte langus.

Dabar pabandykite `Super + Shift + T`, kad paleistumėte Activity Monitor. Jis pasirodys kaip slankusis langas su pavadinimo juosta, už kurios jį galima vilkti, ir mygtukais jam sumažinti, padidinti, išdėstyti plytele ir uždaryti. Kiekvienas slankusis langas gauna tokią juostą, kad ir kur jis būtų. Galite jį išdėstyti plytele naudodami jo plytelės mygtuką arba `Super + T` (ir paspauskite tai dar kartą, kad jis vėl taptų slankusis, nes plytele išdėstytas langas neturi pavadinimo juostos). Dabar paspauskite `Super + Shift + F`, kad atvertumėte failų tvarkyklę. Turėsite tvarkingą keturių langų išdėstymą:

![Keturi plytelėmis išdėstyti langai: naršyklė, terminalas, veiklos monitorius ir failų tvarkyklė](images/navigation-fourway-tiling.webp)

### Judėjimas

Tai spartieji klavišai, kuriuos naudosite visą dieną. Visas sąrašas yra [spartieji klavišai](10-hotkeys.md), o `Super + K` parodo jį ekrane.

| Spartusis klavišas | Funkcija |
| --- | --- |
| `Super + Arrow` | Perkelti židinį į langą ta kryptimi. Žymeklis perkeliamas į jo centrą, o ekrano krašte židinys tęsiasi į monitorių toje pusėje |
| `Super + Shift + Arrow` | Sukeisti langą su langu ta kryptimi |
| `Super + 2` | Eiti į antrą darbo sritį |
| `Super + Shift + 2` | Perkelti fokusuotą langą į antrą darbo sritį (`Super + Shift + 1` perkelia jį atgal) |
| `Super + Shift + Alt + 2` | Perkelti fokusuotą langą į antrą darbo sritį nepersijungiant į ją |
| `Super + W` arba `Super + Q` | Uždaryti langą |
| `Ctrl + Alt + Delete` | Uždaryti visus langus |
| `Super + F` | Visas ekranas |
| `Super + Alt + F` | Visas plotis, paliekant viršutinę juostą |
| `Super + Ctrl + F` | Visas ekranas lange (puikiai tinka YouTube!) |

Jei laikysite nuspaudę `Super` ir pele spustelėsite langą, galėsite pertvarkyti, kur jis yra. Jei laikysite `Super` ir naudosite dešinįjį pelės mygtuką, galėsite laisvai keisti lango dydį.

### Daugiau nei vienas monitorius

Turint daugiau nei vieną monitorių, kiekvienas monitorius turi savo darbo sritis nuo 1 iki 10, o kiekvieno monitoriaus viršutinė juosta rodo jo darbo sritis ir tą, kurią jis rodo.

- `Super + 2` eina į antrą monitoriaus, kuriame esate, darbo sritį.
- `Super + Tab` perjungia monitoriaus, kuriame esate, darbo sritis ciklu.
- `Super + Shift + Ctrl + Arrows` perkelia langą, kuriame esate, į monitorių ta kryptimi, į jo rodomą darbo sritį.
- `Super + Shift + Alt + Arrows` perkelia darbo sritį, kurioje esate, į monitorių ta kryptimi, kur ji gauna tą patį numerį, jei jis laisvas.

Monitorius išsaugo savo darbo sritis, kai jį atjungiate: jos prisijungia prie kito ekrano darbo sričių, sunumeruotos po tų, kurias jis jau turi, ir grįžta su senais numeriais, kai monitorius sugrįžta.

### Dwindle ir slenkamasis išdėstymas

Numatytasis Omarchy išdėstymas vadinamas dwindle. Jis laiko visus langus, kuriuos atidarote vienoje darbo srityje, visą laiką matomus, net jei tenka juos sumažinti.

![Dwindle išdėstymas su trimis langais, bendrinančiais vieną darbo sritį](images/navigation-dwindle-layout.webp)

Tačiau taip pat galite pasirinkti darbo sritį paversti slenkamuoju išdėstymu, kur langai išrikiuoti greta, už matomo ekrano krašto. Arba galite padaryti ją slankiąja, kur langai laisvai persidengia ir jūs patys juos išdėstote.

![Slenkamasis išdėstymas su dviem viso aukščio langais ir pranešimu, kad darbo srities išdėstymas nustatytas į slenkamąjį](images/navigation-scrolling-layout.webp)

Paspaudus `Super + L`, viena darbo sritis tampa slankioji, paspaudus dar kartą ji tampa slenkamoji, o trečias paspaudimas grąžina ją į dwindle. `Super + Alt + L` pereina juos priešinga kryptimi.

Viršutinė juosta pažymi darbo sritį, kurioje esate, jos išdėstymu: kvadratas – dwindle, trikampis – slankusis, o apskritimas – slenkamasis. Spustelėjus tą ženklą, išdėstymas taip pat keičiamas ciklu, ir tą patį daro ekrano klavišas nešiojamuosiuose kompiuteriuose, kurie jį turi.

Pasirinkimas taikomas kiekvienai darbo sričiai atskirai ir išlieka. Taigi galite laikyti 1 darbo sritį dwindle režime naršymui, o 2 darbo sritį slenkamajame režime kodui, ir jos tokios sugrįš po paleidimo iš naujo.

Langas, kuris ir taip slankus (tas, kurį iškėlėte su `Super + T`, arba programa, kuri visada atsidaro slanki), lieka slankus, kai darbo sritis grįžta į plytelių išdėstymą.

### Numatytasis išdėstymas

Naujos darbo sritys ir bet kuri, kuriai nesate suteikę savo išdėstymo su `Super + L`, naudoja numatytąjį išdėstymą. Pasirinkite jį skiltyje _Appearance > Workspace Layout_: Tiling, Floating arba Scrolling. `omarchy hyprland workspace layout default scrolling` nustato jį iš terminalo.

Pakeitus numatytąjį, kiekviena darbo sritis be langų nustatoma į jį, o ta, kurioje yra langų, išlaiko turimą išdėstymą. Langas, sumažintas į doką, vis tiek laikomas langu darbo srityje, kurią jis paliko.

### Slankiosios darbo sritys

Slankioji darbo sritis veikia kaip tradicinis darbalaukis: langai persidengia, o jūs patys juos perkeliate ir keičiate jų dydį. Kiekvienas langas gauna pavadinimo juostą jūsų temos spalvomis, su mygtukais sumažinti, padidinti, išdėstyti plytele ir uždaryti.

![Slankioji darbo sritis su persidengiančiais langais, kurių kiekvienas turi pavadinimo juostą ir mygtukus sumažinti, padidinti, išdėstyti plytele ir uždaryti](images/navigation-floating-workspace.webp)

- Spustelėkite langą, kad iškeltumėte jį į priekį.
- Keiskite jo dydį nuo bet kurio krašto ar kampo.
- Dukart spustelėkite pavadinimo juostą, kad padidintumėte langą, palikdami viršutinę juostą matomą, ir dar kartą, kad grąžintumėte seną jo dydį.
- `Super + M` taip pat sumažina fokusuotą langą. Sumažintas langas laukia doke; spustelėkite jo programą, kad jį grąžintumėte.

Chrome ir kitos Chromium pagrindu veikiančios naršyklės gauna tą pačią pavadinimo juostą, nes Omarchy nustato jas naudoti sistemos pavadinimo juostą. Naršyklė, kurią perjungėte atgal į jos pačios rėmą, praleidžia pavadinimo juostą ir vietoj to naudoja savo antraštę; `Super + Alt + F` ją padidina, o `Super + M` – sumažina.

### Dokas

Kiekviena darbo sritis turi doką su jūsų prisegtomis programomis, viskuo, kas veikia, ir programų mygtuku, kuris atveria kiekvienos programos tinklelį. `Super + Alt + Space` ir _Apps_ Omarchy meniu taip pat atveria tą tinklelį. Dokas lieka matomas, kol darbo sritis tuščia, o kai darbo srityje atsiranda langas, jis slepiasi, kol žymeklis pasiekia jo kraštą. Viso ekrano langas jį paslepia visiškai.

![Dokas, rodomas virš dviejų plytelėmis išdėstytų langų – failų tvarkyklės ir Neovim](images/navigation-dock-windows.webp)

![Programų tinklelis su paieškos lauku ir kiekvienos įdiegtos programos piktograma](images/navigation-apps-grid.webp)

| Atlikite tai | Norėdami |
| --- | --- |
| Spustelėti programą | Atverti ją arba iškelti jos langą į priekį. Spustelėkite dar kartą, kad pereitumėte per jos langus ciklu |
| Spustelėti programą viduriniu mygtuku | Atverti naują langą |
| Spustelėti programą dešiniuoju mygtuku | Laikyti ją doke, išimti ją arba uždaryti ją |
| Vilkti piktogramą palei doką | Perkelti ją. Nuvilkus veikiančią programą tarp kitų, ji ten lieka |
| Vilkti programų mygtuką kito ekrano krašto link | Perkelti doką ten |
| Spustelėti programų mygtuką dešiniuoju mygtuku | Nustatyti _Position_, _Layout_, _Visibility_ ir _Background_ |
| Spustelėti programą tinklelyje dešiniuoju mygtuku arba paspausti `Delete` | Pašalinti ją |

Kelios programos į spustelėjimą reaguoja kitaip. Files grąžina langą tik iš darbo srities, kurioje esate, o kitu atveju atveria naują. Terminal ir Agent visada paleidžia kitą langą, nors sumažintas langas grįžta pirmas. Programos, kurias laikote doke, yra išblukusios, kol neveikia.

Programų mygtuko meniu, _Appearance_ Omarchy meniu ir komandos terminale keičia tuos pačius nustatymus:

| Nustatymas | Ką jis daro | Omarchy meniu | Iš terminalo |
| --- | --- | --- | --- |
| _Position_ | Parenka ekrano kraštą, kuriame yra dokas | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Nustato [numatytąjį išdėstymą](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Laiko doką visada įjungtą, pirmoji programa jį paslepia arba laiko jį visada paslėptą | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Laiko piktogramas visada _Glassy_ arba _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Jei nenustatote fono, piktogramos matomos be fono tuščioje darbo srityje, o ant stiklinės lentynos, kuri sulieja viską, kas yra už jų, kai darbo srityje atsiranda langas.

Norėdami išjungti doką, naudokite _Appearance > Dock > Visibility > Disable_ arba `omarchy dock visibility off`.

### Langų grupavimas

Grupė – tai keli langai, bendrinantys vieną plytelę, kaip skirtukai. Langus grupuojate naudodami `Super + G`. Kai esate grupėje, kiekvienas langas, kurį paleidžiate, kol ji aktyvi, priklausys grupei. Tarp šių sugrupuotų langų galite judėti naudodami `Super + Ctrl + Arrow Left/Right` arba `Super + Alt + 1/2/3/4`, kad eitumėte tiesiai į sugrupuotus langus eilės tvarka.

Galite perkelti langą iš grupavimo su `Super + Alt + G` arba išardyti visą grupę dar kartą paspausdami `Super + G`. Galiausiai galite perkelti langus, esančius už grupės, į ją su `Super + Alt + Arrows`.

### Langų iškėlimas

Galite iškelti langą iš jam paskirtos darbo srities su `Super + O`. Tai prisegs jį kaip slankųjį langą, kuris seka jus į bet kurią darbo sritį, į kurią einate. Puikiai tinka vaizdo grotuvams ir panašiems dalykams.

![Veiklos monitorius, iškeltas ir slankus virš dviejų plytelėmis išdėstytų langų](images/navigation-popped-window.webp)

### Laikinoji darbo sritis

Yra speciali viso dydžio laikinoji darbo sritis, kuri uždengia bet kurią darbo sritį, kurioje šiuo metu esate. Tai, kas joje yra, pasiekiate naudodami `Super + S`, o langus ten dedate naudodami `Super + Alt + S`.

Ji puikiai tinka valdikliams arba terminalui, su kuriuo norite greitai sąveikauti nepalikdami dabartinės darbo srities.

### Quake konsolė

Galiausiai yra pusės aukščio Quake konsolė, kuri nusileidžia virš bet kurios darbo srities, kurioje šiuo metu esate. Perjunkite ją su `Super + the key above Tab` (JAV išdėstymuose – grave), o langą ten padėkite naudodami `Super + Shift + the key above Tab`.

Pirmą kartą atsidariusi, ji paleidžia jūsų numatytąjį [agentą](32-ai.md) arba paprašo pasirinkti vieną, jei dar nesate jo pasirinkę. Kol konsolėje yra vienas langas, ji nusileidžia kaip centre esantis skydelis, o ne apima visą ekraną. Padėkite joje antrą programą ir ji grįš į visą plotį, kad abu turėtų vietos būti greta.

Norėdami perkelti langą iš laikinosios darbo srities ar konsolės, siųskite jį tiesiai į kitą darbo sritį su kažkuo panašiu į `Super + Shift + 1`.

### Prie to reikia priprasti!

Priprasti prie tokio darbalaukio naršymo užtrunka šiek tiek laiko, bet kai priprasite, bus sunku grįžti prie tradicinės pele valdomo darbalaukio patirties!
