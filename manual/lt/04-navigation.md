# Navigacija

Viskas Omarchy sistemoje vyksta klaviatūra — _VISKAS!_ Kai sistema paleidžiama pirmą kartą, vien pele tiesiog nieko negali padaryti. Bet gali paspausti `Super + Space`, kad atvertum Omarchy meniu, o iš čia gali padaryti beveik viską.

Bet Omarchy meniu net nėra skirtas būti pagrindiniu sistemos valdymo būdu daugumą laiko. Galime greičiau! Visos svarbiausios programos tiesiogiai pririštos prie atskirų sparčiųjų klavišų. Terminalą paleidi su `Super + Return`, o naršyklę — su `Super + Shift + Return`. Pabandyk vieną po kito ir pamatysi Hyprland išklotinės magiją veikiant:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Tada gali paspausti `Super + J`, kad sudėtum juos vieną ant kito, o ne vieną šalia kito:

 ![navigation-stacked](images/navigation-stacked.webp)

Paspausk `Super + J` dar kartą, kad grąžintum juos į padėtis vieną šalia kito. Tada, būdamas naršyklėje, pabandyk `Super + Shift + Arrow Right`, kad sukeistum langus vietomis.

Dabar pabandyk `Super + Shift + T`, kad paleistum veiklos stebėjimo programą. Ji pasirodys kaip plaukiojantis langas su antraštės juosta, už kurios gali jį vilkti, ir mygtukais jam sumažinti, padidinti, iškloti ir uždaryti. Tokią gauna kiekvienas plaukiojantis langas, kad ir kur jis būtų. Gali jį iškloti jo išklojimo mygtuku arba `Super + T` (ir paspausti tai dar kartą, kad vėl padarytum jį plaukiojantį, nes išklotas langas antraštės juostos neturi). Dabar paspausk `Super + Shift + F`, kad atvertum failų tvarkytuvę. Turėsi tvarkingą keturių dalių išdėstymą:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Tarp langų, iš kurių nori, kad vienas būtų aktyvus, naršai su `Super + Arrow`. Tai perjungs židinį ir perkels žymeklį į naujos programos centrą. Ekrano krašte jis tęsiasi į monitorių toje pusėje.

Jei paspausi `Super + Shift + 2`, perkelsi šiuo metu sufokusuotą programą į antrą darbo sritį. `Super + Shift + 1` perkelia ją atgal. (O `Super + Shift + Alt + 2` perkels šiuo metu sufokusuotą programą į antrą darbo sritį neperjungdamas į ją).

Kai monitorių daugiau nei vienas, kiekvienas monitorius turi savo darbo sritis nuo 1 iki 10. `Super + 2` nueina į antrą monitoriaus, kuriame esi, darbo sritį, o kiekvieno monitoriaus viršutinė juosta rodo jo paties darbo sritis ir tą, kurią jis rodo. `Super + Tab` ciklu pereina per monitoriaus, kuriame esi, darbo sritis. `Super + Shift + Ctrl + Arrows` perkelia langą, kuriame esi, į monitorių ta kryptimi, į darbo sritį, kurią jis rodo, o `Super + Shift + Alt + Arrows` perkelia darbo sritį, kurioje esi, į monitorių ta kryptimi, kur ji gauna tą patį numerį, jei jis laisvas. Monitorius savo darbo sritis išlaiko, kai jį atjungi: jos prisijungia prie kito ekrano, sunumeruotos po tų, kurias jis jau turi, ir grįžta su senais numeriais, kai monitorius sugrįžta.

Jei laikysi nuspaudęs `Super` ir pele spustelėsi langą, galėsi pertvarkyti, kur jis yra. Jei laikysi `Super` ir naudosiesi dešiniuoju pelės mygtuku, galėsi laisvai keisti lango dydį.

Langą uždarai su `Super + W` arba `Super + Q` (o visus langus uždarai su `Ctrl + Alt + Delete`).

Taip pat gali pereiti į visą ekraną su `Super + F` arba net tiesiog į visą plotį (išlaikydamas viršutinę juostą) su `Super + Alt + F`, arba į visą ekraną lango viduje su `Super + Ctrl + F` (gerai tinka YouTube!).

### Dwindle ir slenkantis išdėstymas

Numatytasis Omarchy išdėstymas vadinamas dwindle. Jis visus langus, kuriuos atveri vienoje darbo srityje, visą laiką laiko matomus, net jei tenka juos sumažinti.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Bet taip pat gali pasirinkti darbo sritį paversti slenkančiu išdėstymu, kur langai išrikiuoti vienas šalia kito už matomo ekrano krašto. Arba gali padaryti ją plaukiojančią, kur langai laisvai persidengia ir juos dėlioji pats.

Paspaudus `Super + L` viena darbo sritis tampa plaukiojanti, paspaudus dar kartą ji tampa slenkanti, o trečias paspaudimas grąžina ją į dwindle. `Super + Alt + L` pereina juos priešinga kryptimi. Langas, kuris plaukioja bet kuriuo atveju — tas, kurį iškėlei su `Super + T`, arba programa, kuri visada atsidaro plaukiojanti — lieka plaukiojantis, kai darbo sritis grįžta į išklojimą. Viršutinė juosta pažymi darbo sritį, kurioje esi, jos išdėstymu: kvadratu dwindle, trikampiu plaukiojančiam ir apskritimu slenkančiam. Spustelėjus tą žymą, išdėstymas taip pat keičiasi ciklu, kaip ir ekrano klavišu nešiojamuosiuose kompiuteriuose, kurie jį turi.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Pasirinkimas yra kiekvienai darbo sričiai atskirai ir jis išlieka. Taigi darbo sritį 1 gali laikyti dwindle režime naršymui, o darbo sritį 2 — slenkančiame kodui, ir jos tokios sugrįš po paleidimo iš naujo.

Jei nori slenkantį išdėstymą naudoti kaip numatytąjį, gali tai nustatyti `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Plaukiojančios darbo sritys

Plaukiojanti darbo sritis veikia kaip tradicinis darbalaukis: langai persidengia, o tu juos pats judi ir keiti jų dydį. Kiekvienas langas gauna antraštės juostą tavo temos spalvomis, su mygtukais sumažinti, padidinti, iškloti ir uždaryti. `Super + M` taip pat sumažina sufokusuotą langą. Sumažintas langas laukia doke; spustelėk jo programą, kad jį sugrąžintum. Spustelėk langą, kad iškeltum jį į priekį. Keisk jo dydį nuo bet kurio krašto ar kampo. Dukart spustelėk antraštės juostą, kad padidintum langą, išlaikydamas viršutinę juostą matomą, ir dar kartą, kad atgautum seną jo dydį. Chrome ir kitos Chromium pagrindu veikiančios naršyklės, Disks ir Document Viewer antraštės juostą praleidžia ir vietoj jos naudoja savo pačių antraštę; `Super + Alt + F` jas padidina, o `Super + M` jas sumažina.

Kiekviena darbo sritis turi doką su tavo prisegtomis programomis, viskuo, kas veikia, ir visų programų tinkleliu už programų mygtuko, kurį taip pat atveria `Super + Alt + Space` ir _Apps_ Omarchy meniu. Dešiniuoju pelės mygtuku spustelėk programą tinklelyje arba paspausk `Delete`, kad ją pašalintum. Spustelėk programą, kad ją atvertum arba iškeltum jos langą į priekį; spustelėk dar kartą, kad ciklu pereitum per jos langus. Files sugrąžina tik langą iš darbo srities, kurioje esi, o kitais atvejais atveria naują, o Terminal ir Agent visada paleidžia dar vieną, nors sumažintas langas sugrįžta pirmas. Vidurinis spustelėjimas atveria naują langą. Vilk piktogramą išilgai doko, kad ją perkeltum; įvilkus veikiančią programą tarp kitų, ji ten pasilieka. Dešiniuoju pelės mygtuku spustelėk, kad programą doke išlaikytum, iš jo išimtum arba ją uždarytum. Dokas lieka iškeltas, kol darbo sritis tuščia, o kai darbo sritis turi langą, jis slepiasi, kol rodyklė pasiekia jo kraštą. Viso ekrano langas jį paslepia visiškai. Vilk programų mygtuką kito ekrano krašto link, kad ten perkeltum doką. Dešiniuoju pelės mygtuku jį spustelėk dėl _Position_, kad pasirinktum kraštą, _Layout_, kad nustatytum numatytąjį išdėstymą, kaip tai daro _Appearance > Workspace Layout_, ir _Visibility_, kad doką laikytum visada įjungtą, kad pirmoji programa jį paslėptų arba kad jis visada būtų paslėptas. `omarchy dock visibility always` tai nustato iš terminalo. Padėtis taip pat yra _Appearance > Dock > Dock Position_, o `omarchy dock position left` ją nustato iš terminalo. Programos, kurias laikai doke, yra blankios, kol neveikia. Kad doką išjungtum, naudok _Appearance > Dock > Dock Visibility > Disable Dock_ arba `omarchy dock visibility off`.

Naujos darbo sritys ir bet kuri, kuriai savo išdėstymo nesuteikei su `Super + L`, naudoja numatytąjį išdėstymą. Pakeitus numatytąjį, kiekviena darbo sritis be langų nustatoma į jį, o ta, kuri turi langų, išlaiko išdėstymą, kurį turi. Į doką sumažintas langas vis tiek laikomas langu darbo srityje, kurią jis paliko. Pasirink jį _Appearance > Workspace Layout_: Tiling, Floating arba Scrolling. `omarchy hyprland workspace layout default scrolling` tai nustato iš terminalo.

### Langų grupavimas

Langus galima grupuoti naudojant `Super + G`. Kai esi grupėje, kiekvienas langas, kurį paleidi, kol ji aktyvi, priklausys grupei. Tarp šių sugrupuotų langų gali judėti naudodamas `Super + Ctrl + Arrow Left/Right` arba `Super + Alt + 1/2/3/4`, kad eitum tiesiai prie sugrupuotų langų eilės tvarka.

Langą iš grupavimo gali iškelti su `Super + Alt + G` arba išardyti visą grupę dar kartą paspausdamas `Super + G`. Galiausiai langus, esančius už grupės ribų, į ją gali perkelti su `Super + Alt + Arrows`.

### Langų iškėlimas

Langą iš jo darbo srities paskyrimo gali iškelti su `Super + O`. Tai prisegs jį kaip plaukiojantį langą, kuris seka tave, į kurią darbo sritį benueitum. Puikiai tinka vaizdo leistuvams ir panašiems dalykams.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### „Scratchpad“ darbo sritis

Yra speciali viso dydžio „scratchpad“ darbo sritis, kuri uždengia bet kurią darbo sritį, kurioje šiuo metu esi. Tai, kas joje yra, pasieki naudodamas `Super + S`, o langus ten dedi naudodamas `Super + Alt + S`.

Ji gerai tinka valdikliams arba terminalui, su kuriuo nori greitai sąveikauti nepalikdamas dabartinės darbo srities.

### „Quake“ konsolė

Galiausiai yra pusės aukščio „Quake“ konsolė, kuri nusileidžia ant bet kurios darbo srities, kurioje šiuo metu esi. Ją perjungi su `Super + the key above Tab` (JAV išdėstymuose — kapo ženklas), o langą ten dedi naudodamas `Super + Shift + the key above Tab`.

Pirmą kartą atsidariusi ji paleidžia tavo numatytąjį agentą arba paprašo pasirinkti, jei dar nepasirinkai. Kol konsolėje yra vienas langas, ji nusileidžia kaip centre esantis skydelis, o ne apimanti visą ekraną. Įdėk į ją antrą programą ir ji grįš į visą plotį, kad abi turėtų vietos būti viena šalia kitos.

Kad langą perkeltum iš „scratchpad“ ar konsolės, nusiųsk jį tiesiai į kitą darbo sritį kuo nors panašiu į `Super + Shift + 1`.

### Prie to reikia šiek tiek priprasti!

Reikia šiek tiek laiko priprasti taip naršyti darbalaukyje, bet kai priprasi, bus sunku grįžti prie tradicinės pele valdomos darbalaukio patirties!
