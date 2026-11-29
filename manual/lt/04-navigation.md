# Navigacija

Viskas Omarchy sistemoje vyksta klaviatūra — _VISKAS!_ Kai sistema paleidžiama pirmą kartą, tiesiogine prasme nieko negalite padaryti vien pele. Bet galite paspausti `Super + Space`, kad atvertumėte Omarchy meniu, o iš čia galite padaryti beveik viską.

Tačiau Omarchy meniu net nėra skirtas būti pagrindiniu sistemos valdymo būdu didžiąją laiko dalį. Galime greičiau! Visos svarbiausios programos tiesiogiai susietos su atskirais sparčiaisiais klavišais. Terminalą paleidžiate su `Super + Return`, o naršyklę — su `Super + Shift + Return`. Pabandykite vieną po kito ir pamatysite veikiančią Hyprland išklotinės magiją:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Tada galite paspausti `Super + J`, kad sudėtumėte juos vieną ant kito, o ne greta:

 ![navigation-stacked](images/navigation-stacked.webp)

Paspauskite `Super + J` dar kartą, kad grąžintumėte juos į greta esančias padėtis. Tada pabandykite `Super + Shift + Arrow Right`, būdami naršyklėje, kad sukeistumėte langus vietomis.

Dabar pabandykite `Super + Shift + T`, kad paleistumėte Activity monitor. Jis pasirodys kaip slankiojantis langas su pavadinimo juosta, už kurios jį galima vilkti, ir mygtukais jam sumažinti, padidinti, iškloti ir uždaryti. Kiekvienas slankiojantis langas tokią gauna, kad ir kur jis būtų. Galite jį iškloti naudodami jo išklojimo mygtuką arba `Super + T` (ir paspausti tai dar kartą, kad jis vėl taptų slankiojantis, nes išklotinėje esantis langas pavadinimo juostos neturi). Dabar paspauskite `Super + Shift + F`, kad atvertumėte failų tvarkytuvę. Turėsite dailų keturių dalių išdėstymą:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Tarp langų naršote ir norimą aktyvų langą pasirenkate su `Super + Arrow`. Tai perjungs fokusą ir perkels žymeklį į naujos programos centrą. Ekrano krašte jis tęsiasi į toje pusėje esantį monitorių.

Jei paspausite `Super + Shift + 2`, perkelsite šiuo metu fokusuotą programą į antrąją darbo sritį. `Super + Shift + 1` perkelia ją atgal. (O `Super + Shift + Alt + 2` perkels šiuo metu fokusuotą programą į antrąją darbo sritį, bet į ją nepersijungs).

Turint daugiau nei vieną monitorių, kiekvienas monitorius turi savo darbo sritis nuo 1 iki 10. `Super + 2` nukelia į antrają monitoriaus, kuriame esate, darbo sritį, o kiekvieno monitoriaus viršutinė juosta rodo jo paties darbo sritis ir tą, kurią jis šiuo metu rodo. `Super + Tab` ciklu pereina per monitoriaus, kuriame esate, darbo sritis. `Super + Shift + Ctrl + Arrows` perkelia langą, kuriame esate, į monitorių ta kryptimi, į jo rodomą darbo sritį, o `Super + Shift + Alt + Arrows` perkelia darbo sritį, kurioje esate, į monitorių ta kryptimi, kur ji gauna tą patį numerį, jei jis laisvas. Monitorius išlaiko savo darbo sritis, kai jį atjungiate: jos prisijungia prie kito ekrano, sunumeruotos po tų, kurias jis jau turi, ir grįžta su senaisiais numeriais, kai monitorius sugrįžta.

Jei laikysite nuspaustą `Super` ir pele spustelėsite langą, galėsite pertvarkyti, kur jis yra. Jei laikysite `Super` ir naudosite dešinįjį pelės mygtuką, galėsite laisvai keisti lango dydį.

Langą uždarote su `Super + W` arba `Super + Q` (o visus langus uždarote su `Ctrl + Alt + Delete`).

Taip pat galite pereiti į viso ekrano režimą su `Super + F` arba tiesiog į viso pločio režimą (palikdami viršutinę juostą) su `Super + Alt + F`, arba į viso ekrano režimą lango viduje su `Super + Ctrl + F` (puikiai tinka YouTube!).

### Dwindle ir slenkantis išdėstymas

Numatytasis Omarchy išdėstymas vadinamas dwindle. Jis visą laiką laiko visus langus, kuriuos atveriate vienoje darbo srityje, matomus, net jei tenka juos sumažinti.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Bet taip pat galite pasirinkti paversti darbo sritį slenkančiu išdėstymu, kur langai išrikiuoti greta vienas kito, už matomo ekrano krašto. Arba galite ją padaryti slankiojančią, kur langai laisvai persidengia ir juos išdėstote patys.

`Super + L` paspaudimas vieną darbo sritį paverčia slankiojančia, paspaudus dar kartą — slenkančia, o trečias paspaudimas grąžina ją į dwindle. `Super + Alt + L` pereina per juos priešinga kryptimi. Langas, kuris ir taip yra slankiojantis — toks, kurį iškėlėte su `Super + T`, arba programa, kuri visada atsidaro slankiojanti — lieka slankiojantis, kai darbo sritis grįžta į išklotinę. Viršutinė juosta pažymi darbo sritį, kurioje esate, jos išdėstymu: kvadratas reiškia dwindle, trikampis — slankiojantį, o apskritimas — slenkantį. Spustelėjus tą žymą, išdėstymas taip pat keičiamas ciklu, tą patį daro ir ekrano klavišas nešiojamuosiuose kompiuteriuose, kurie tokį turi.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Pasirinkimas galioja kiekvienai darbo sričiai atskirai ir išlieka. Taigi galite palikti 1 darbo sritį dwindle režime naršymui, o 2 darbo sritį slenkančiame režime kodui, ir jos tokios sugrįš po paleidimo iš naujo.

Jei norite slenkantį išdėstymą naudoti kaip numatytąjį, galite tai nustatyti faile `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Slankiojančios darbo sritys

Slankiojanti darbo sritis veikia kaip įprastas darbalaukis: langai persidengia, o jūs juos perkeliate ir keičiate jų dydį patys. Kiekvienas langas gauna jūsų temos spalvų pavadinimo juostą su mygtukais sumažinti, padidinti, iškloti ir uždaryti. `Super + M` taip pat sumažina fokusuotą langą. Sumažintas langas laukia doke; spustelėkite jo programą, kad jį grąžintumėte. Spustelėkite langą, kad iškeltumėte jį į priekį. Keiskite jo dydį nuo bet kurio krašto ar kampo. Dukart spustelėkite pavadinimo juostą, kad padidintumėte langą, palikdami viršutinę juostą matomą, ir dar kartą, kad grąžintumėte senąjį jo dydį. Chrome ir kitos Chromium pagrindu veikiančios naršyklės, Disks ir Document Viewer praleidžia pavadinimo juostą ir vietoj jos naudoja savo antraštę; `Super + Alt + F` jas padidina, o `Super + M` jas sumažina.

Kiekviena darbo sritis turi doką su jūsų prisegtomis programomis, viskuo, kas šiuo metu veikia, ir visų programų tinkleliu už programų mygtuko, kurį taip pat atveria `Super + Alt + Space` ir Omarchy meniu esantis _Apps_. Dešiniuoju pelės mygtuku spustelėkite programą tinklelyje arba paspauskite `Delete`, kad ją pašalintumėte. Spustelėkite programą, kad ją atvertumėte arba iškeltumėte jos langą į priekį; spustelėkite dar kartą, kad ciklu pereitumėte per jos langus. Files grąžina langą tik iš darbo srities, kurioje esate, o kitu atveju atveria naują, o Terminal ir Agent visada paleidžia dar vieną, nors sumažintas langas sugrįžta pirmas. Vidurinis spustelėjimas atveria naują langą. Vilkite piktogramą išilgai doko, kad ją perkeltumėte; nutempus veikiančią programą tarp kitų, ji ten lieka. Dešiniuoju pelės mygtuku spustelėkite, kad programą paliktumėte doke, ją iš ten pašalintumėte arba ją uždarytumėte. Dokas lieka iškeltas, kol darbo sritis tuščia, o kai darbo srityje atsiranda langas, jis slepiasi, kol rodyklė pasiekia jo kraštą. Viso ekrano langas jį paslepia visiškai. Vilkite programų mygtuką link kito ekrano krašto, kad doką perkeltumėte ten. Spustelėkite jį dešiniuoju pelės mygtuku _Position_, kad pasirinktumėte kraštą, _Layout_, kad nustatytumėte numatytąjį išdėstymą, kaip tai daro _Appearance > Workspace Layout_, ir _Visibility_, kad dokas visada būtų įjungtas, kad pirmoji programa jį paslėptų arba kad jis visada liktų paslėptas. `omarchy dock visibility always` tai nustato iš terminalo. Padėtis taip pat yra _Appearance > Dock > Dock Position_, o `omarchy dock position left` ją nustato iš terminalo. Programos, kurias laikote doke, yra pritemdytos, kol jos neveikia. Kad dokas būtų rodomas tik slankiojančiose darbo srityse, naudokite _Appearance > Dock > Dock Only on Floating_ arba `omarchy dock tiling off`.

Naujos darbo sritys ir visos, kurioms nesuteikėte savo išdėstymo su `Super + L`, naudoja numatytąjį išdėstymą. Pakeitus numatytąjį, kiekviena darbo sritis be langų nustatoma į jį iš naujo, o ta, kurioje yra langų, išlaiko turimą išdėstymą. Į doką sumažintas langas vis tiek laikomas langu darbo srityje, kurią jis paliko. Pasirinkite jį skiltyje _Appearance > Workspace Layout_: Tiling, Floating arba Scrolling. `omarchy hyprland workspace layout default scrolling` tai nustato iš terminalo.

### Langų grupavimas

Langus galima grupuoti naudojant `Super + G`. Kai esate grupėje, kiekvienas langas, kurį paleidžiate, kol ji aktyvi, priklausys grupei. Tarp šių sugrupuotų langų galite judėti naudodami `Super + Ctrl + Arrow Left/Right` arba `Super + Alt + 1/2/3/4`, kad tiesiogiai pereitumėte prie sugrupuotų langų eilės tvarka.

Galite perkelti langą iš grupavimo su `Super + Alt + G` arba išardyti visą grupę dar kartą paspausdami `Super + G`. Galiausiai galite perkelti langus, esančius už grupės ribų, į ją su `Super + Alt + Arrows`.

### Langų iškėlimas

Galite iškelti langą iš jam priskirtos darbo srities su `Super + O`. Tai prisegs jį kaip slankiojantį langą, kuris seka paskui jus, į kurią darbo sritį beeitumėte. Puikiai tinka vaizdo grotuvams ir panašiems dalykams.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad darbo sritis

Yra speciali viso dydžio scratchpad darbo sritis, kuri uždengia bet kurią darbo sritį, kurioje šiuo metu esate. Tai, kas joje yra, pasiekiate naudodami `Super + S`, o langus ten dedate naudodami `Super + Alt + S`.

Ji puikiai tinka valdikliams ar terminalui, su kuriuo norite greitai sąveikauti nepalikdami dabartinės darbo srities.

### Quake konsolė

Galiausiai yra pusės aukščio Quake konsolė, kuri nusileidžia virš bet kurios darbo srities, kurioje šiuo metu esate. Perjunkite ją su `Super + the key above Tab` (JAV išdėstymuose — grave), o langą ten padėkite naudodami `Super + Shift + the key above Tab`.

Pirmą kartą atsidariusi ji paleidžia jūsų numatytąjį agentą arba paprašo pasirinkti vieną, jei dar nesate pasirinkę. Kol konsolėje yra vienintelis langas, ji nusileidžia kaip centre esantis skydelis, o ne apima visą ekraną. Padėkite joje antrą programą ir ji grįš į visą plotį, kad abi turėtų vietos būti greta.

Kad perkeltumėte langą iš scratchpad arba konsolės, nusiųskite jį tiesiogiai į kitą darbo sritį, pavyzdžiui, su `Super + Shift + 1`.

### Reikia šiek tiek priprasti!

Reikia šiek tiek laiko priprasti taip naršyti darbalaukyje, bet kai priprasite, bus sunku grįžti prie tradicinės pele valdomos darbalaukio patirties!
