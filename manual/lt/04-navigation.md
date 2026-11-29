# Navigacija

Viskas Omarchy sistemoje vyksta klaviatūra — _VISKAS!_ Kai sistema paleidžiama pirmą kartą, tiesiogine prasme nieko negalite padaryti vien pele. Bet galite paspausti `Super + Space`, kad atvertumėte Omarchy meniu, o iš čia galite padaryti beveik viską.

Bet Omarchy meniu net nėra skirtas būti pagrindiniu būdu valdyti sistemą didžiąją laiko dalį. Galime greičiau! Visos svarbiausios programos tiesiogiai susietos su atskirais sparčiaisiais klavišais. Terminalą paleidžiate su `Super + Return`, o naršyklę — su `Super + Shift + Return`. Pabandykite padaryti vieną po kito ir pamatysite Hyprland plytelių išdėstymo magiją veikiant:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Tada galite paspausti `Super + J`, kad sudėtumėte juos vieną ant kito, o ne vieną šalia kito:

 ![navigation-stacked](images/navigation-stacked.webp)

Paspauskite `Super + J` dar kartą, kad grąžintumėte juos į padėtį vieną šalia kito. Tada, būdami naršyklėje, pabandykite `Super + Shift + Arrow Right`, kad sukeistumėte langus vietomis.

Dabar pabandykite `Super + Shift + T`, kad paleistumėte Veiklos monitorių. Jis pasirodys kaip plaukiojantis langas su antraštės juosta, už kurios galite jį vilkti, ir mygtukais jam sumažinti, padidinti ir uždaryti. Kiekvienas plaukiojantis langas tokią gauna, kad ir kur jis būtų. Galite jį paversti plytele naudodami `Super + T` (ir paspausti tai dar kartą, kad vėl taptų plaukiojantis). Dabar paspauskite `Super + Shift + F`, kad atvertumėte failų tvarkyklę. Turėsite tvarkingą keturių dalių išdėstymą:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Tarp langų, kurį norite padaryti aktyvų, judate su `Super + Arrow`. Tai perjungs židinį ir perkels žymeklį į naujos programos centrą. Ekrano krašte jis tęsiasi į monitorių toje pusėje.

Jei paspausite `Super + Shift + 2`, perkelsite šiuo metu sufokusuotą programą į antrą darbo sritį. `Super + Shift + 1` perkelia ją atgal. (O `Super + Shift + Alt + 2` perkels šiuo metu sufokusuotą programą į antrą darbo sritį nepersijungdami į ją).

Kai turite daugiau nei vieną monitorių, kiekvienas monitorius turi savo darbo sritis nuo 1 iki 10. `Super + 2` pereina į antrą monitoriaus, kuriame esate, darbo sritį, o kiekvieno monitoriaus viršutinė juosta rodo jo paties darbo sritis ir tą, kurią jis rodo. `Super + Tab` pereina per monitoriaus, kuriame esate, darbo sritis paeiliui. `Super + Shift + Ctrl + Arrows` perkelia langą, kuriame esate, į monitorių ta kryptimi, į darbo sritį, kurią jis rodo, o `Super + Shift + Alt + Arrows` perkelia darbo sritį, kurioje esate, į monitorių ta kryptimi, kur ji gauna tą patį numerį, jei jis laisvas. Monitorius išsaugo savo darbo sritis, kai jį atjungiate: jos prisijungia prie kito ekrano, sunumeruotos po tų, kurias jis jau turi, ir grįžta su senais numeriais, kai monitorius sugrįžta.

Jei laikysite nuspaudę `Super` ir pele spustelėsite langą, galėsite pertvarkyti, kur jis yra. Jei laikysite `Super` ir naudosite dešinįjį pelės mygtuką, galėsite laisvai keisti lango dydį.

Langą uždarote su `Super + W` arba `Super + Q` (o visus langus uždarote su `Ctrl + Alt + Delete`).

Taip pat galite pereiti į viso ekrano režimą su `Super + F` arba net tiesiog į viso pločio režimą (pasilikdami viršutinę juostą) su `Super + Alt + F`, arba į viso ekrano režimą lange su `Super + Ctrl + F` (tinka YouTube!).

### Dwindle ir slenkantis išdėstymas

Omarchy numatytasis išdėstymas vadinamas dwindle. Jis visus langus, kuriuos atveriate vienoje darbo srityje, visą laiką laiko matomus, net jei turi juos sumažinti.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Bet taip pat galite pasirinkti darbo sritį paversti slenkančiu išdėstymu, kur langai išrikiuoti vienas šalia kito už matomo ekrano krašto. Arba galite padaryti ją plaukiojančią, kur langai laisvai persidengia ir jūs patys juos išdėstote.

Paspaudus `Super + L`, viena darbo sritis tampa plaukiojanti, paspaudus dar kartą ji tampa slenkanti, o trečias paspaudimas grąžina ją į dwindle. `Super + Alt + L` pereina per juos kita kryptimi. Langas, kuris bet kokiu atveju plaukioja — kurį iškėlėte su `Super + T` arba programa, kuri visada atsidaro plaukiojanti — lieka plaukiojantis, kai darbo sritis grįžta į plytelių režimą. Viršutinė juosta pažymi darbo sritį, kurioje esate, pagal jos išdėstymą: kvadratu dwindle, trikampiu plaukiojančiam ir apskritimu slenkančiam. Spustelėjus tą žymę, išdėstymas taip pat keičiasi paeiliui, taip pat tai daro ekrano klavišas nešiojamuosiuose kompiuteriuose, kurie tokį turi.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Pasirinkimas yra kiekvienai darbo sričiai atskirai ir jis išlieka. Taigi darbo sritį 1 galite laikyti dwindle naršymui, o darbo sritį 2 — slenkančią kodui, ir jos taip sugrįš po paleidimo iš naujo.

Jei norite slenkantį išdėstymą naudoti kaip numatytąjį, galite tai nustatyti faile `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plaukiojančios darbo sritys

Plaukiojanti darbo sritis veikia kaip tradicinis darbalaukis: langai persidengia, o jūs patys juos judinate ir keičiate jų dydį. Kiekvienas langas gauna antraštės juostą jūsų temos spalvomis su mygtukais sumažinti, padidinti ir uždaryti. `Super + M` taip pat sumažina sufokusuotą langą. Sumažintas langas laukia doke; spustelėkite jo programą, kad jį sugrąžintumėte. Spustelėkite langą, kad iškeltumėte jį į priekį. Keiskite jo dydį nuo bet kurio krašto ar kampo. Dukart spustelėkite antraštės juostą, kad padidintumėte langą, palikdami viršutinę juostą matomą, ir dar kartą, kad susigrąžintumėte seną jo dydį. Chrome ir kitos Chromium pagrindu veikiančios naršyklės, Disks ir Document Viewer praleidžia antraštės juostą ir vietoj jos naudoja savo antraštę; `Super + Alt + F` jas padidina, o `Super + M` jas sumažina.

Kiekviena darbo sritis turi doką su jūsų prisegtomis programomis, viskuo, kas veikia, ir visų programų tinkleliu už programų mygtuko, kurį taip pat atveria `Super + Alt + Space` ir _Programos_ Omarchy meniu. Dešiniuoju pelės mygtuku spustelėkite programą tinklelyje arba paspauskite `Delete`, kad ją pašalintumėte. Spustelėkite programą, kad ją atvertumėte arba iškeltumėte jos langą į priekį; spustelėkite dar kartą, kad pereitumėte per jos langus paeiliui. Files sugrąžina tik langą iš darbo srities, kurioje esate, ir priešingu atveju atveria naują, o Terminal ir Agent visada paleidžia dar vieną, nors sumažintas langas sugrįžta pirmas. Vidurinis spustelėjimas atveria naują langą. Vilkite piktogramą išilgai doko, kad ją perkeltumėte; įvilkus veikiančią programą tarp kitų, ji ten lieka. Spustelėkite dešiniuoju pelės mygtuku, kad programą laikytumėte doke, išimtumėte ją arba uždarytumėte. Dokas lieka matomas, kol darbo sritis tuščia, o kai darbo srityje atsiranda langas, jis slepiasi, kol rodyklė pasiekia jo kraštą. Viso ekrano langas jį paslepia visiškai. Vilkite programų mygtuką link kito ekrano krašto, kad ten perkeltumėte doką. Spustelėkite jį dešiniuoju pelės mygtuku dėl _Padėtis_, kad pasirinktumėte kraštą, _Išdėstymas_, kad nustatytumėte numatytąjį išdėstymą, kaip tai daro _Išvaizda > Darbo srities išdėstymas_, ir _Matomumas_, kad doką visada laikytumėte įjungtą, pirmoji programa jį paslėptų arba jis visada liktų paslėptas. `omarchy dock visibility always` tai nustato iš terminalo. Padėtis taip pat yra skiltyje _Išvaizda > Dokas > Doko padėtis_, o `omarchy dock position left` tai nustato iš terminalo. Programos, kurias laikote doke, yra pritemdytos, kol jos neveikia. Kad dokas būtų skirtas tik plaukiojančioms darbo sritims, naudokite _Išvaizda > Dokas > Dokas tik plaukiojančiose_ arba `omarchy dock tiling off`.

Naujos darbo sritys ir bet kuri, kuriai nesuteikėte savo išdėstymo su `Super + L`, naudoja numatytąjį išdėstymą. Pakeitus numatytąjį, kiekviena darbo sritis be langų nustatoma į jį iš naujo, o ta, kurioje yra langų, išlaiko turimą išdėstymą. Į doką sumažintas langas vis tiek laikomas langu darbo srityje, kurią jis paliko. Pasirinkite jį skiltyje _Išvaizda > Darbo srities išdėstymas_: Plytelių, Plaukiojantis arba Slenkantis. `omarchy hyprland workspace layout default scrolling` tai nustato iš terminalo.

### Langų grupavimas

Langus galima grupuoti naudojant `Super + G`. Kai esate grupėje, kiekvienas langas, kurį paleidžiate, kol ji aktyvi, priklausys grupei. Tarp šių sugrupuotų langų galite judėti naudodami `Super + Ctrl + Arrow Left/Right` arba `Super + Alt + 1/2/3/4`, kad pereitumėte tiesiai prie sugrupuotų langų eilės tvarka.

Galite perkelti langą iš grupavimo su `Super + Alt + G` arba išardyti visą grupę dar kartą paspausdami `Super + G`. Galiausiai langus, esančius už grupės ribų, galite perkelti į ją su `Super + Alt + Arrows`.

### Langų iškėlimas

Galite iškelti langą iš jo darbo srities paskyrimo su `Super + O`. Tai jį prisegs kaip plaukiojantį langą, kuris seka jus į bet kurią darbo sritį, į kurią einate. Puikiai tinka vaizdo grotuvams ir panašiems dalykams.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad darbo sritis

Yra speciali viso dydžio Scratchpad darbo sritis, kuri uždengia bet kurią darbo sritį, kurioje šiuo metu esate. Tai, kas joje yra, pasiekiate naudodami `Super + S`, o langus ten dedate naudodami `Super + Alt + S`.

Ji gerai tinka valdikliams arba terminalui, su kuriuo norite greitai sąveikauti nepalikdami dabartinės darbo srities.

### Quake konsolė

Galiausiai yra pusės aukščio Quake konsolė, kuri nusileidžia virš bet kurios darbo srities, kurioje šiuo metu esate. Perjunkite ją su `Super + the key above Tab` (grave JAV išdėstymuose) ir padėkite langą ten naudodami `Super + Shift + the key above Tab`.

Pirmą kartą atsidarius, ji paleidžia jūsų numatytąjį agentą arba paprašo pasirinkti vieną, jei dar nepasirinkote. Kol konsolėje yra vienas langas, ji nusileidžia kaip centre esantis skydelis, o ne apima visą ekraną. Padėkite joje antrą programą ir ji grįš į visą plotį, kad abi turėtų vietos būti viena šalia kitos.

Kad perkeltumėte langą iš Scratchpad arba konsolės, nusiųskite jį tiesiai į kitą darbo sritį naudodami kažką panašaus į `Super + Shift + 1`.

### Prie to reikia priprasti!

Reikia šiek tiek laiko priprasti taip naršyti darbalaukyje, bet kai priprasite, bus sunku grįžti prie tradicinės pele valdomos darbalaukio patirties!
