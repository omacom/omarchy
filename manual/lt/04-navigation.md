# Navigacija

Viskas Omarchy sistemoje atliekama klaviatūra — _VISKAS!_ Kai sistema paleidžiama pirmą kartą, vien pele tiesiog nieko negalėsi padaryti. Bet gali paspausti `Super + Space`, kad atvertum Omarchy meniu, o iš čia gali padaryti beveik viską.

Bet Omarchy meniu net nėra skirtas būti pagrindiniu sistemos valdymo būdu didžiąją laiko dalį. Galime dar greičiau! Visos svarbiausios programos tiesiogiai pririštos prie atskirų sparčiųjų klavišų. Terminalą paleidi su `Super + Return`, o naršyklę — su `Super + Shift + Return`. Pabandyk atlikti vieną po kito ir pamatysi veikiančią Hyprland plytelių išdėstymo magiją:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Tada gali paspausti `Super + J`, kad sudėtum juos vieną ant kito, o ne vieną šalia kito:

 ![navigation-stacked](images/navigation-stacked.webp)

Paspausk `Super + J` dar kartą, kad grąžintum juos į padėtį vieną šalia kito. Tada naršyklėje pabandyk `Super + Shift + Arrow Right`, kad sukeistum langus vietomis.

Dabar pabandyk `Super + Shift + T`, kad paleistum Activity monitor. Jis pasirodys kaip plaukiojantis langas su pavadinimo juosta, už kurios jį gali vilkti, ir mygtukais jam sumažinti, padidinti, paversti plytele ir uždaryti. Tokią juostą gauna kiekvienas plaukiojantis langas, kad ir kur jis būtų. Gali jį paversti plytele jo plytelės mygtuku arba su `Super + T` (ir paspausti tai dar kartą, kad vėl padarytum jį plaukiojantį, nes plytelės langas pavadinimo juostos neturi). Dabar paspausk `Super + Shift + F`, kad atvertum failų tvarkyklę. Turėsi dailią keturių langų sąranką:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Tarp langų, iš kurių nori, kad aktyvus būtų kuris nors vienas, naršai su `Super + Arrow`. Tai perjungs židinį ir perkels žymeklį į naujos programos centrą. Ekrano krašte jis tęsiasi į monitorių, esantį toje pusėje.

Jei paspausi `Super + Shift + 2`, perkelsi šiuo metu sufokusuotą programą į antrąją darbo sritį. `Super + Shift + 1` perkelia ją atgal. (O `Super + Shift + Alt + 2` perkels šiuo metu sufokusuotą programą į antrąją darbo sritį neperjungdamas į ją).

Turint daugiau nei vieną monitorių, kiekvienas monitorius turi savo darbo sritis nuo 1 iki 10. `Super + 2` nueina į antrąją monitoriaus, kuriame esi, darbo sritį, o kiekvieno monitoriaus viršutinė juosta rodo jo paties darbo sritis ir tą, kurią jis rodo. `Super + Tab` ciklu pereina per monitoriaus, kuriame esi, darbo sritis. `Super + Shift + Ctrl + Arrows` perkelia langą, kuriame esi, į tos krypties monitorių, į darbo sritį, kurią jis rodo, o `Super + Shift + Alt + Arrows` perkelia darbo sritį, kurioje esi, į tos krypties monitorių, kur ji gauna tą patį numerį, jei jis laisvas. Monitorius išsaugo savo darbo sritis, kai jį atjungi: jos prisijungia prie kito ekrano darbo sričių, sunumeruotos po tų, kurias jis jau turi, ir grįžta su senaisiais numeriais, kai monitorius sugrįžta.

Jei laikysi nuspaudęs `Super` ir pele spustelėsi langą, galėsi pertvarkyti, kur jis yra. Jei laikysi `Super` ir naudosiesi dešiniuoju pelės mygtuku, galėsi laisvai keisti lango dydį.

Langą uždarai su `Super + W` arba `Super + Q` (o visus langus uždarai su `Ctrl + Alt + Delete`).

Taip pat gali pereiti į viso ekrano režimą su `Super + F` ar net tiesiog į viso pločio režimą (išlaikydamas viršutinę juostą) su `Super + Alt + F`, arba į viso ekrano režimą lange su `Super + Ctrl + F` (puikiai tinka YouTube!).

### Dwindle ir slenkamasis išdėstymas

Numatytasis Omarchy išdėstymas vadinamas dwindle. Jis visą laiką laiko visus langus, kuriuos atveri vienoje darbo srityje, matomus, net jei tenka juos sumažinti.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Bet taip pat gali pasirinkti paversti darbo sritį slenkamuoju išdėstymu, kuriame langai išrikiuoti vienas šalia kito už matomo ekrano krašto. Arba gali padaryti ją plaukiojančią, kur langai laisvai persidengia ir juos dėlioji pats.

Paspaudus `Super + L`, viena darbo sritis tampa plaukiojanti, paspaudus dar kartą ji tampa slenkamoji, o paspaudus trečią kartą grįžta į dwindle. `Super + Alt + L` pereina per juos kita kryptimi. Langas, kuris ir taip plaukioja — toks, kurį iškėlei su `Super + T`, arba programa, kuri visada atsidaro plaukiojanti — lieka plaukiojantis, kai darbo sritis grįžta į plytelių režimą. Viršutinė juosta pažymi darbo sritį, kurioje esi, jos išdėstymu: kvadratu dwindle, trikampiu plaukiojančiam ir apskritimu slenkamajam. Spustelėjus tą žymę išdėstymas taip pat keičiamas ciklu, ir tą patį daro ekrano klavišas nešiojamuosiuose kompiuteriuose, kurie tokį turi.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Pasirinkimas galioja kiekvienai darbo sričiai atskirai ir išlieka. Taigi gali darbo sritį 1 palikti dwindle režime naršymui, o darbo sritį 2 — slenkamajame režime kodui, ir po paleidimo iš naujo jos tokios ir sugrįš.

Jei nori naudoti slenkamąjį išdėstymą kaip numatytąjį, gali tai nustatyti faile `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plaukiojančios darbo sritys

Plaukiojanti darbo sritis veikia kaip įprastas darbalaukis: langai persidengia, o juos perkeliesi ir jų dydį keiti pats. Kiekvienas langas gauna pavadinimo juostą tavo temos spalvomis su mygtukais sumažinti, padidinti, paversti plytele ir uždaryti. `Super + M` taip pat sumažina sufokusuotą langą. Sumažintas langas laukia doke; spustelėk jo programą, kad jį susigrąžintum. Spustelėk langą, kad iškeltum jį į priekį. Keisk jo dydį nuo bet kurio krašto ar kampo. Dukart spustelėk pavadinimo juostą, kad padidintum langą išlaikydamas viršutinę juostą matomą, ir dar kartą, kad susigrąžintum jo senąjį dydį. Chrome ir kitos Chromium pagrindu veikiančios naršyklės, Disks ir Document Viewer praleidžia pavadinimo juostą ir vietoj jos naudoja savo antraštę; `Super + Alt + F` jas padidina, o `Super + M` jas sumažina.

Kiekviena darbo sritis turi doką su tavo prisegtomis programomis, viskuo, kas veikia, ir visų programų tinkleliu už programų mygtuko, kurį taip pat atveria `Super + Alt + Space` ir _Apps_ Omarchy meniu. Dešiniuoju pelės mygtuku spustelėk programą tinklelyje arba paspausk `Delete`, kad ją pašalintum. Spustelėk programą, kad ją atvertum arba iškeltum jos langą į priekį; spustelėk dar kartą, kad ciklu pereitum per jos langus. Files susigrąžina langą tik iš darbo srities, kurioje esi, o kitais atvejais atveria naują, o Terminal ir Agent visada paleidžia kitą, nors sumažintas langas sugrįžta pirmas. Viduriniu spustelėjimu atveriamas naujas langas. Vilk piktogramą išilgai doko, kad ją perkeltum; nutempus veikiančią programą tarp kitų ji ten ir lieka. Spustelėk dešiniuoju pelės mygtuku, kad programą paliktum doke, ją iš jo išimtum arba ją uždarytum. Dokas lieka iškeltas, kol darbo sritis tuščia, o kai darbo sritis turi langą, jis slepiasi, kol rodyklė pasiekia jo kraštą. Viso ekrano langas jį paslepia visiškai. Vilk programų mygtuką kito ekrano krašto link, kad perkeltum doką ten. Spustelėk jį dešiniuoju pelės mygtuku dėl _Position_, kad pasirinktum kraštą, _Layout_, kad nustatytum numatytąjį išdėstymą, kaip tai daro _Appearance > Workspace Layout_, ir _Visibility_, kad dokas visada būtų įjungtas, kad pirmoji programa jį paslėptų arba kad jis visada būtų paslėptas. `omarchy dock visibility always` tai nustato iš terminalo. Piktogramos stovi ant stiklinės lentynos, kuri sulieja viską, kas yra už jų; _Background > Clear_ tame pačiame meniu vietoj to palieka jas plikas, kaip tai daro _Appearance > Dock > Dock Background > Clear Dock_ ir `omarchy dock background none`. Padėtis taip pat yra skiltyje _Appearance > Dock > Dock Position_, o `omarchy dock position left` ją nustato iš terminalo. Programos, kurias laikai doke, yra pritemdytos, kol jos neveikia. Kad doką išjungtum, naudok _Appearance > Dock > Dock Visibility > Disable Dock_ arba `omarchy dock visibility off`.

Naujos darbo sritys ir bet kuri, kuriai nesuteikei nuosavo išdėstymo su `Super + L`, naudoja numatytąjį išdėstymą. Pakeitus numatytąjį, visos darbo sritys be langų į jį nustatytos iš naujo, o ta, kuri turi langų, išlaiko turimą išdėstymą. Į doką sumažintas langas vis tiek laikomas langu darbo srityje, kurią jis paliko. Pasirink jį skiltyje _Appearance > Workspace Layout_: Tiling, Floating arba Scrolling. `omarchy hyprland workspace layout default scrolling` tai nustato iš terminalo.

### Langų grupavimas

Langus galima grupuoti naudojant `Super + G`. Kai esi grupėje, kiekvienas langas, kurį paleidi, kol ji aktyvi, priklausys grupei. Tarp šių sugrupuotų langų gali judėti naudodamas `Super + Ctrl + Arrow Left/Right` arba `Super + Alt + 1/2/3/4`, kad eitum tiesiai prie sugrupuotų langų eilės tvarka.

Langą iš grupavimo gali iškelti su `Super + Alt + G` arba išardyti visą grupę dar kartą paspausdamas `Super + G`. Galiausiai gali langus, esančius už grupės ribų, perkelti į ją su `Super + Alt + Arrows`.

### Langų iškėlimas

Langą gali iškelti iš jam priskirtos darbo srities su `Super + O`. Tai jį prisegs kaip plaukiojantį langą, kuris seka paskui tave, į kurią darbo sritį benueitum. Puikiai tinka vaizdo leistuvėms ir panašiems dalykams.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad darbo sritis

Yra speciali viso dydžio scratchpad darbo sritis, kuri uždengia bet kurią darbo sritį, kurioje šiuo metu esi. Tai, kas joje yra, pasieki naudodamas `Super + S`, o langus ten dedi naudodamas `Super + Alt + S`.

Ji puikiai tinka valdikliams ar terminalui, su kuriuo nori greitai sąveikauti nepalikdamas dabartinės darbo srities.

### Quake konsolė

Galiausiai yra pusės aukščio Quake konsolė, kuri nusileidžia virš bet kurios darbo srities, kurioje šiuo metu esi. Ją perjungi su `Super + the key above Tab` (grave JAV išdėstymuose) ir langą ten dedi naudodamas `Super + Shift + the key above Tab`.

Pirmą kartą atsidariusi ji paleidžia tavo numatytąjį agentą arba paprašo pasirinkti vieną, jei dar nesi pasirinkęs. Kol konsolėje yra vienas langas, ji nusileidžia kaip centre išdėstytas skydelis, o ne apimanti visą ekraną. Įdėk į ją antrą programą ir ji grįš į visą plotį, kad abi turėtų vietos sėdėti viena šalia kitos.

Kad perkeltum langą iš scratchpad arba konsolės, nusiųsk jį tiesiai į kitą darbo sritį kuo nors panašiu į `Super + Shift + 1`.

### Priprasti prireiks laiko!

Priprasti prie tokio darbalaukio naršymo užtrunka šiek tiek laiko, bet kai priprasi, bus sunku grįžti prie įprastos pele valdomos darbalaukio patirties!
