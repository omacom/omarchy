# Navigacija

Viskas Omarchy sistemoje vyksta klaviatūra — _VISKAS!_ Kai sistema paleidžiama pirmą kartą, gaunate tuščią darbo sritį su viršutine juosta ir doku, ir galite spustelėti programą doke arba Omarchy logotipą juostoje. Tačiau greitasis būdas yra paspausti `Super + Space`, kad atskleistumėte Omarchy meniu, o iš čia galite padaryti beveik viską.

Tačiau Omarchy meniu net nėra skirtas būti pagrindiniu sistemos valdymo būdu didžiąją laiko dalį. Galime dar greičiau! Visos svarbiausios programos tiesiogiai susietos su atskirais sparčiaisiais klavišais. Terminalą paleidžiate su `Super + Return`, o naršyklę — su `Super + Shift + Return`. Pabandykite padaryti vieną po kito ir pamatysite veikiančią Hyprland plytelių išdėstymo magiją:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Tada galite paspausti `Super + J`, kad sudėtumėte juos vieną ant kito, o ne vieną šalia kito:

 ![navigation-stacked](images/navigation-stacked.webp)

Dar kartą paspauskite `Super + J`, kad grąžintumėte juos į padėtis vieną šalia kito. Tada pabandykite `Super + Shift + Arrow Right`, būdami naršyklėje, kad sukeistumėte langus.

Dabar pabandykite `Super + Shift + T`, kad paleistumėte Activity monitor. Jis pasirodys kaip plaukiojantis langas su pavadinimo juosta, už kurios jį galima vilkti, ir mygtukais jam sumažinti, padidinti, paversti plytele ir uždaryti. Kiekvienas plaukiojantis langas tokią gauna, kad ir kur jis būtų. Galite paversti jį plytele naudodami jo plytelės mygtuką arba `Super + T` (ir paspausti tai dar kartą, kad jis vėl taptų plaukiojantis, nes plytelės langas pavadinimo juostos neturi). Dabar paspauskite `Super + Shift + F`, kad atvertumėte failų tvarkytuvę. Turėsite tvarkingą keturių langų išdėstymą:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Tarp langų, kurį norite padaryti aktyvų, judate su `Super + Arrow`. Tai perjungs įvesties židinį ir perkels žymeklį į naujos programos centrą. Ekrano krašte tai tęsiasi į toje pusėje esantį monitorių.

Jei paspausite `Super + Shift + 2`, perkelsite šiuo metu fokusuotą programą į antrąją darbo sritį. `Super + Shift + 1` perkelia ją atgal. (O `Super + Shift + Alt + 2` perkels šiuo metu fokusuotą programą į antrąją darbo sritį neperjungdamas į ją).

Turint daugiau nei vieną monitorių, kiekvienas monitorius turi savo darbo sritis nuo 1 iki 10. `Super + 2` pereina į monitoriaus, kuriame esate, antrąją darbo sritį, o kiekvieno monitoriaus viršutinė juosta rodo jo darbo sritis ir tą, kurią jis rodo. `Super + Tab` ciklais pereina per monitoriaus, kuriame esate, darbo sritis. `Super + Shift + Ctrl + Arrows` perkelia langą, kuriame esate, į monitorių ta kryptimi, į jo rodomą darbo sritį, o `Super + Shift + Alt + Arrows` perkelia darbo sritį, kurioje esate, į monitorių ta kryptimi, kur ji gauna tą patį numerį, jei jis laisvas. Monitorius išsaugo savo darbo sritis, kai jį atjungiate: jos prisijungia prie kito ekrano darbo sričių, sunumeruotos po tų, kurias jis jau turi, ir grįžta su savo senaisiais numeriais, kai monitorius sugrįžta.

Jei laikydami nuspaudę `Super` pele spustelėsite langą, galėsite pertvarkyti, kur jis yra. Jei laikote nuspaudę `Super` ir naudojate dešinįjį pelės mygtuką, galite laisvai keisti lango dydį.

Langą uždarote su `Super + W` arba `Super + Q` (o visus langus uždarote su `Ctrl + Alt + Delete`).

Taip pat galite pereiti į viso ekrano režimą su `Super + F` arba net tiesiog į viso pločio režimą (palikdami viršutinę juostą) su `Super + Alt + F`, arba į viso ekrano režimą lange su `Super + Ctrl + F` (puiku YouTube!).

### Dwindle prieš slenkantį išdėstymą

Numatytasis Omarchy išdėstymas vadinamas dwindle. Jis išlaiko visus langus, kuriuos atidarote vienoje darbo srityje, visą laiką matomus, net jei tenka juos sumažinti.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Tačiau taip pat galite pasirinkti darbo sritį paversti slenkančiu išdėstymu, kuriame langai išrikiuoti vienas šalia kito už matomo ekrano krašto. Arba galite padaryti ją plaukiojančią, kur langai laisvai persidengia ir jūs juos išdėstote patys.

Paspaudus `Super + L` viena darbo sritis paverčiama plaukiojančia, paspaudus dar kartą ji paverčiama slenkančia, o trečias paspaudimas grąžina ją į dwindle. `Super + Alt + L` pereina per juos priešinga kryptimi. Langas, kuris bet kuriuo atveju plaukioja — kurį iškėlėte su `Super + T`, arba programa, kuri visada atsidaro plaukiojanti — lieka plaukiojantis, kai darbo sritis grįžta į plytelių išdėstymą. Viršutinė juosta pažymi darbo sritį, kurioje esate, jos išdėstymu: kvadratas reiškia dwindle, trikampis — plaukiojantį, o apskritimas — slenkantį. Spustelėjus tą ženklą išdėstymas taip pat keičiamas ciklais, kaip ir paspaudus ekrano klavišą nešiojamuosiuose kompiuteriuose, kurie tokį turi.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Pasirinkimas taikomas kiekvienai darbo sričiai atskirai ir išlieka. Taigi galite laikyti 1 darbo sritį su dwindle naršymui, o 2 darbo sritį su slenkančiu išdėstymu kodui, ir jos tokios sugrįš po paleidimo iš naujo.

Jei norite naudoti slenkantį išdėstymą kaip numatytąjį, galite tai nustatyti faile `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plaukiojančios darbo sritys

Plaukiojanti darbo sritis veikia kaip tradicinis darbalaukis: langai persidengia, o jūs juos judinate ir keičiate jų dydį patys. Kiekvienas langas gauna jūsų temos spalvų pavadinimo juostą su mygtukais sumažinti, padidinti, paversti plytele ir uždaryti. `Super + M` taip pat sumažina fokusuotą langą. Sumažintas langas laukia doke; spustelėkite jo programą, kad jį grąžintumėte. Spustelėkite langą, kad iškeltumėte jį į priekį. Keiskite jo dydį iš bet kurio krašto ar kampo. Dukart spustelėkite pavadinimo juostą, kad padidintumėte langą, palikdami viršutinę juostą matomą, ir dar kartą, kad grąžintumėte jo senąjį dydį. Chrome ir kitos Chromium pagrindu veikiančios naršyklės gauna tą pačią pavadinimo juostą, nes Omarchy nustato joms naudoti sistemos pavadinimo juostą. Naršyklė, kurią perjungėte atgal į jos pačios rėmą, praleidžia pavadinimo juostą ir vietoj to naudoja savo antraštę; `Super + Alt + F` ją padidina, o `Super + M` ją sumažina.

Kiekviena darbo sritis turi doką su jūsų prisegtomis programomis, viskuo, kas veikia, ir visų programų tinkleliu už programų mygtuko, kurį taip pat atveria `Super + Alt + Space` ir _Apps_ Omarchy meniu. Dešiniuoju pelės mygtuku spustelėkite programą tinklelyje arba paspauskite `Delete`, kad ją pašalintumėte. Spustelėkite programą, kad ją atvertumėte arba iškeltumėte jos langą į priekį; spustelėkite dar kartą, kad ciklais pereitumėte per jos langus. Files grąžina tik langą iš darbo srities, kurioje esate, o kitu atveju atidaro naują, o Terminal ir Agent visada paleidžia dar vieną, nors sumažintas langas grįžta pirmas. Vidurinis spustelėjimas atidaro naują langą. Vilkite piktogramą išilgai doko, kad ją perkeltumėte; įvilkus veikiančią programą tarp kitų, ji ten pasilieka. Spustelėkite dešiniuoju pelės mygtuku, kad programą laikytumėte doke, ją išimtumėte arba užbaigtumėte. Dokas lieka iškeltas, kol darbo sritis tuščia, o kai darbo srityje atsiranda langas, jis slepiasi, kol žymeklis pasiekia jo kraštą. Viso ekrano langas jį paslepia visiškai. Vilkite programų mygtuką link kito ekrano krašto, kad doką perkeltumėte ten. Spustelėkite jį dešiniuoju pelės mygtuku, kad pasirinktumėte _Position_, norėdami pasirinkti kraštą, _Layout_, norėdami nustatyti numatytąjį išdėstymą, kaip tai daro _Appearance > Workspace Layout_, ir _Visibility_, norėdami doką visada laikyti įjungtą, leisti pirmajai programai jį paslėpti arba visada laikyti paslėptą. `omarchy dock visibility always` tai nustato iš terminalo. Piktogramos tuščioje darbo srityje stovi be pagrindo, o ant stiklinės lentynos, kuri sulieja tai, kas yra už jų, kai darbo srityje atsiranda langas; _Background_ tame pačiame meniu vietoj to laiko jas visada _Glassy_ arba _Clear_, kaip tai daro _Appearance > Dock > Dock Background_ ir `omarchy dock background glassy`. Padėtis taip pat yra skiltyje _Appearance > Dock > Dock Position_, o `omarchy dock position left` ją nustato iš terminalo. Programos, kurias laikote doke, yra pritemdytos, kol jos neveikia. Norėdami doką išjungti, naudokite _Appearance > Dock > Dock Visibility > Disable Dock_ arba `omarchy dock visibility off`.

Naujos darbo sritys ir bet kuri darbo sritis, kuriai nesuteikėte atskiro išdėstymo su `Super + L`, naudoja numatytąjį išdėstymą. Pakeitus numatytąjį išdėstymą, kiekviena darbo sritis be langų nustatoma į jį iš naujo, o ta, kurioje yra langų, išlaiko turimą išdėstymą. Į doką sumažintas langas vis tiek laikomas langu darbo srityje, kurią jis paliko. Pasirinkite jį skiltyje _Appearance > Workspace Layout_: Tiling, Floating arba Scrolling. `omarchy hyprland workspace layout default scrolling` tai nustato iš terminalo.

### Langų grupavimas

Langus galima grupuoti naudojant `Super + G`. Kai esate grupėje, kiekvienas langas, kurį paleidžiate tuo metu, kai ji aktyvi, priklausys grupei. Tarp šių sugrupuotų langų galite judėti naudodami `Super + Ctrl + Arrow Left/Right` arba `Super + Alt + 1/2/3/4`, kad pereitumėte tiesiai prie sugrupuotų langų eilės tvarka.

Galite perkelti langą iš grupės su `Super + Alt + G` arba išardyti visą grupę dar kartą paspausdami `Super + G`. Galiausiai galite perkelti langus iš už grupės ribų į ją su `Super + Alt + Arrows`.

### Langų iškėlimas

Galite iškelti langą iš jam paskirtos darbo srities su `Super + O`. Tai prisegs jį kaip plaukiojantį langą, kuris seka paskui jus, į kurią darbo sritį benueitumėte. Puiku vaizdo grotuvams ir panašiems dalykams.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad darbo sritis

Yra speciali viso dydžio scratchpad darbo sritis, kuri uždengia bet kurią darbo sritį, kurioje šiuo metu esate. Tai, kas joje yra, pasiekiate naudodami `Super + S`, o langus ten dedate naudodami `Super + Alt + S`.

Ji puikiai tinka valdikliams ar terminalui, su kuriuo norite greitai sąveikauti nepalikdami dabartinės darbo srities.

### Quake konsolė

Galiausiai yra pusės aukščio Quake konsolė, kuri nusileidžia ant bet kurios darbo srities, kurioje šiuo metu esate. Perjunkite ją su `Super + the key above Tab` (JAV išdėstymuose — grave), o langą ten padėkite naudodami `Super + Shift + the key above Tab`.

Pirmą kartą atsidariusi ji paleidžia jūsų numatytąjį agentą arba paprašo pasirinkti vieną, jei dar nesate jo pasirinkę. Kol konsolėje yra vienas langas, ji nusileidžia kaip centre išdėstytas skydelis, o ne apima visą ekraną. Padėkite į ją antrą programą ir ji grįš į visą plotį, kad abi turėtų vietos būti viena šalia kitos.

Norėdami perkelti langą iš scratchpad arba konsolės, nusiųskite jį tiesiai į kitą darbo sritį su kažkuo panašiu į `Super + Shift + 1`.

### Reikia šiek tiek priprasti!

Prireikia šiek tiek laiko priprasti taip naršyti savo darbalaukyje, bet kai priprasite, bus sunku grįžti prie tradicinės pele valdomos darbalaukio patirties!
