# Navigacija

Viskas Omarchy sistemoje vyksta klaviatūra — _VISKAS!_ Kai sistema paleidžiama pirmą kartą, vien pele tiesiog nieko negalite padaryti. Bet galite paspausti `Super + Space`, kad atvertumėte Omarchy meniu, ir iš čia galite padaryti beveik viską.

Bet Omarchy meniu net nėra skirtas būti pagrindiniu sistemos valdymo būdu didžiąją laiko dalį. Galime dar greičiau! Visos svarbiausios programos tiesiogiai susietos su atskirais sparčiaisiais klavišais. Terminalą paleidžiate su `Super + Return`, o naršyklę — su `Super + Shift + Return`. Pabandykite padaryti vieną po kito ir pamatysite veikiančią Hyprland plytelių išdėstymo magiją:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Tada galite paspausti `Super + J`, kad sudėtumėte juos vieną ant kito, o ne vieną šalia kito:

 ![navigation-stacked](images/navigation-stacked.webp)

Dar kartą paspauskite `Super + J`, kad grąžintumėte juos į padėtis vieną šalia kito. Tada naršyklėje pabandykite `Super + Shift + Arrow Right`, kad sukeistumėte langus vietomis.

Dabar pabandykite `Super + Shift + T`, kad paleistumėte Activity monitorių. Jis pasirodys kaip slankusis langas su pavadinimo juosta, už kurios jį galima vilkti, ir mygtukais jam sumažinti, padidinti, išdėstyti plytelėmis ir uždaryti. Tokią juostą gauna kiekvienas slankusis langas, kad ir kur jis būtų. Galite jį išdėstyti plytelėmis naudodami jo plytelių mygtuką arba `Super + T` (ir paspauskite tai dar kartą, kad jis vėl taptų slankusis, nes plytelėmis išdėstytas langas pavadinimo juostos neturi). Dabar paspauskite `Super + Shift + F`, kad atvertumėte failų tvarkyklę. Turėsite tvarkingą keturių dalių išdėstymą:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Tarp langų, kurio norite aktyvaus, naršote su `Super + Arrow`. Tai perjungs fokusą ir perkels žymeklį į naujos programos centrą. Ekrano krašte jis tęs toliau į tos pusės monitorių.

Jei paspausite `Super + Shift + 2`, perkelsite dabartinę fokusuotą programą į antrąją darbo sritį. `Super + Shift + 1` perkelia ją atgal. (O `Super + Shift + Alt + 2` perkels dabartinę fokusuotą programą į antrąją darbo sritį neperjungdamas į ją).

Kai yra daugiau nei vienas monitorius, kiekvienas monitorius turi savo darbo sritis nuo 1 iki 10. `Super + 2` nuveda į antrąją monitoriaus, kuriame esate, darbo sritį, o kiekvieno monitoriaus viršutinė juosta rodo jo paties darbo sritis ir tą, kurią jis rodo. `Super + Tab` ciklu pereina per monitoriaus, kuriame esate, darbo sritis. `Super + Shift + Ctrl + Arrows` perkelia langą, kuriame esate, į tos krypties monitorių, į darbo sritį, kurią jis rodo, o `Super + Shift + Alt + Arrows` perkelia darbo sritį, kurioje esate, į tos krypties monitorių, kur ji gauna tą patį numerį, jei jis laisvas. Monitorius išsaugo savo darbo sritis, kai jį atjungiate: jos prisijungia prie kito ekrano, sunumeruotos po tų, kurias jis jau turi, ir grįžta su senaisiais numeriais, kai monitorius sugrįžta.

Jei laikysite nuspaustą `Super` ir pele spustelėsite langą, galėsite pertvarkyti, kur jis yra. Jei laikysite `Super` ir naudosite dešinįjį pelės mygtuką, galėsite laisvai keisti lango dydį.

Langą uždarote su `Super + W` arba `Super + Q` (o visus langus uždarote su `Ctrl + Alt + Delete`).

Taip pat galite pereiti į viso ekrano režimą su `Super + F` arba net tik į viso pločio režimą (palikdami viršutinę juostą) su `Super + Alt + F`, arba į viso ekrano režimą lange su `Super + Ctrl + F` (tinka YouTube!).

### Dwindle ir slenkamasis išdėstymas

Numatytasis Omarchy išdėstymas vadinamas dwindle. Jis visą laiką laiko visus vienoje darbo srityje atvertus langus matomus, net jei tenka juos sumažinti.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Bet taip pat galite pasirinkti darbo sritį paversti slenkamuoju išdėstymu, kuriame langai išrikiuoti vienas šalia kito už matomo ekrano krašto. Arba galite ją padaryti slankiąja, kurioje langai laisvai persidengia ir juos išdėstote patys.

Paspaudus `Super + L` viena darbo sritis tampa slankioji, paspaudus dar kartą ji tampa slenkamoji, o trečias paspaudimas grąžina ją į dwindle. `Super + Alt + L` pereina per juos priešinga kryptimi. Langas, kuris ir taip yra slankusis — tas, kurį iškėlėte su `Super + T`, arba programa, kuri visada atsidaro slankioji — lieka slankusis, kai darbo sritis grįžta į plytelių išdėstymą. Viršutinė juosta pažymi darbo sritį, kurioje esate, jos išdėstymu: kvadratas reiškia dwindle, trikampis — slankųjį, o apskritimas — slenkamąjį. Spustelėjus tą ženklą išdėstymas taip pat keičiasi ciklu, kaip ir paspaudus ekrano klavišą nešiojamuosiuose kompiuteriuose, kurie tokį turi.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Pasirinkimas taikomas kiekvienai darbo sričiai atskirai ir išlieka. Taigi galite palikti 1 darbo sritį su dwindle naršymui, o 2 darbo sritį su slenkamuoju išdėstymu kodui, ir po paleidimo iš naujo jos tokios ir grįš.

Jei norite naudoti slenkamąjį išdėstymą kaip numatytąjį, galite tai nustatyti faile `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Slankiosios darbo sritys

Slankioji darbo sritis veikia kaip tradicinė darbalaukio aplinka: langai persidengia, o jūs juos patys perkeliate ir keičiate jų dydį. Kiekvienas langas gauna jūsų temos spalvų pavadinimo juostą su mygtukais sumažinti, padidinti, išdėstyti plytelėmis ir uždaryti. `Super + M` taip pat sumažina fokusuotą langą. Sumažintas langas laukia doke; spustelėkite jo programą, kad jį sugrąžintumėte. Spustelėkite langą, kad iškeltumėte jį į priekį. Keiskite jo dydį nuo bet kurio krašto ar kampo. Dukart spustelėkite pavadinimo juostą, kad padidintumėte langą palikdami viršutinę juostą matomą, ir dar kartą, kad sugrąžintumėte senąjį jo dydį. Chrome ir kitos Chromium pagrindu veikiančios naršyklės, Disks ir Document Viewer praleidžia pavadinimo juostą ir vietoj jos naudoja savo antraštę; `Super + Alt + F` jas padidina, o `Super + M` jas sumažina.

Kiekviena darbo sritis turi doką su jūsų prisegtomis programomis, viskuo, kas veikia, ir kiekvienos programos tinkleliu už programų mygtuko, kurį taip pat atveria `Super + Alt + Space` ir Omarchy meniu punktas _Apps_. Dešiniuoju pelės mygtuku spustelėkite programą tinklelyje arba paspauskite `Delete`, kad ją pašalintumėte. Spustelėkite programą, kad ją atvertumėte arba iškeltumėte jos langą į priekį; spustelėkite dar kartą, kad ciklu pereitumėte per jos langus. Files sugrąžina tik langą iš darbo srities, kurioje esate, o kitu atveju atveria naują, o Terminal ir Agent visada paleidžia dar vieną, nors sumažintas langas sugrįžta pirmas. Vidurinis spustelėjimas atveria naują langą. Vilkite piktogramą išilgai doko, kad ją perkeltumėte; nutempus veikiančią programą tarp kitų, ji ten lieka. Dešiniuoju pelės mygtuku spustelėkite, kad programą paliktumėte doke, ją iš jo pašalintumėte arba ją uždarytumėte. Dokas lieka iškeltas, kol darbo sritis tuščia, o kai darbo srityje atsiranda langas, jis slepiasi, kol rodyklė pasiekia jo kraštą. Viso ekrano langas jį paslepia visiškai. Vilkite programų mygtuką kito ekrano krašto link, kad ten perkeltumėte doką. Dešiniuoju pelės mygtuku jį spustelėkite, kad pasirinktumėte _Position_ kraštui parinkti, _Layout_ numatytajam išdėstymui nustatyti, kaip tai daro _Appearance > Workspace Layout_, ir _Visibility_, kad dokas visada būtų įjungtas, kad pirma programa jį paslėptų arba kad jis visada būtų paslėptas. `omarchy dock visibility always` tai nustato iš terminalo. Piktogramos tuščioje darbo srityje stovi be pagrindo, o kai darbo srityje yra langas — ant stiklinės lentynos, kuri sulieja viską už jų; _Background_ tame pačiame meniu vietoj to jas visada laiko _Glassy_ arba _Clear_, kaip tai daro _Appearance > Dock > Dock Background_ ir `omarchy dock background glassy`. Padėtis taip pat yra skiltyje _Appearance > Dock > Dock Position_, o `omarchy dock position left` ją nustato iš terminalo. Programos, kurias laikote doke, yra pritemdytos, kol jos neveikia. Kad doką išjungtumėte, naudokite _Appearance > Dock > Dock Visibility > Disable Dock_ arba `omarchy dock visibility off`.

Naujos darbo sritys ir visos, kurioms nesuteikėte savo išdėstymo su `Super + L`, naudoja numatytąjį išdėstymą. Pakeitus numatytąjį, kiekviena darbo sritis be langų nustatoma į jį iš naujo, o ta, kurioje yra langų, išlaiko turimą išdėstymą. Į doką sumažintas langas vis tiek laikomas langu darbo srityje, kurią jis paliko. Pasirinkite jį skiltyje _Appearance > Workspace Layout_: Tiling, Floating arba Scrolling. `omarchy hyprland workspace layout default scrolling` tai nustato iš terminalo.

### Langų grupavimas

Langus galima grupuoti naudojant `Super + G`. Kai esate grupėje, kiekvienas langas, kurį paleidžiate, kol ji aktyvi, priklausys grupei. Tarp šių sugrupuotų langų galite judėti naudodami `Super + Ctrl + Arrow Left/Right` arba `Super + Alt + 1/2/3/4`, kad tiesiogiai pereitumėte prie sugrupuotų langų eilės tvarka.

Galite perkelti langą iš grupavimo su `Super + Alt + G` arba išardyti visą grupę dar kartą paspausdami `Super + G`. Galiausiai galite perkelti langus už grupės į ją su `Super + Alt + Arrows`.

### Langų iškėlimas

Galite iškelti langą iš jam priskirtos darbo srities su `Super + O`. Tai prisegs jį kaip slankųjį langą, kuris seka paskui jus, į kurią darbo sritį benueitumėte. Puikiai tinka vaizdo leistuvams ir panašiems dalykams.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### „Scratchpad“ darbo sritis

Yra speciali viso dydžio „scratchpad“ darbo sritis, kuri uždengia bet kurią darbo sritį, kurioje šiuo metu esate. Tai, kas joje yra, pasiekiate naudodami `Super + S`, o langus ten dedate naudodami `Super + Alt + S`.

Ji puikiai tinka valdikliams ar terminalui, su kuriuo norite greitai sąveikauti nepalikdami dabartinės darbo srities.

### „Quake“ konsolė

Galiausiai yra pusės aukščio „Quake“ konsolė, kuri nusileidžia virš bet kurios darbo srities, kurioje šiuo metu esate. Perjunkite ją su `Super + the key above Tab` (JAV išdėstymuose — grave), o langą ten padėkite naudodami `Super + Shift + the key above Tab`.

Pirmą kartą atsidariusi ji paleidžia jūsų numatytąjį agentą arba paprašo pasirinkti vieną, jei dar nė vieno nepasirinkote. Kol konsolėje yra vienas langas, ji nusileidžia kaip centre esantis skydelis, o ne kaip visą ekraną apimantis elementas. Padėkite joje antrą programą ir ji grįš į visą plotį, kad abi turėtų vietos būti viena šalia kitos.

Kad perkeltumėte langą iš „scratchpad“ ar konsolės, nusiųskite jį tiesiogiai į kitą darbo sritį, pavyzdžiui, su `Super + Shift + 1`.

### Priprasti reikia šiek tiek laiko!

Šiek tiek užtrunka priprasti taip naršyti darbalaukyje, bet kai priprasite, bus sunku grįžti prie tradicinės pele valdomos darbalaukio patirties!
