# Navigacija

Viskas Omarchy sistemoje vyksta klaviatūra — _VISKAS!_ Kai sistema paleidžiama pirmą kartą, vien su pele tiesiog nieko negalite padaryti. Bet galite paspausti `Super + Space`, kad atvertumėte Omarchy meniu, o iš čia galite padaryti beveik viską.

Bet Omarchy meniu net nėra skirtas būti pagrindiniu būdu valdyti sistemą didžiąją laiko dalį. Galime greičiau! Visos svarbiausios programos tiesiogiai susietos su atskirais sparčiaisiais klavišais. Terminalą paleidžiate su `Super + Return`, o naršyklę — su `Super + Shift + Return`. Pabandykite vieną po kito ir pamatysite Hyprland išklotinės magiją veikiant:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Tada galite paspausti `Super + J`, kad sudėtumėte juos vieną ant kito, o ne greta:

 ![navigation-stacked](images/navigation-stacked.webp)

Paspauskite `Super + J` dar kartą, kad grąžintumėte juos į padėtis greta. Tada, būdami naršyklėje, pabandykite `Super + Shift + Arrow Right`, kad sukeistumėte langus vietomis.

Dabar pabandykite `Super + Shift + T`, kad paleistumėte Activity monitorių. Jis pasirodys kaip slankusis langas su antraštės juosta, už kurios jį galima vilkti, ir mygtukais jam sumažinti, padidinti, paversti išklotine ir uždaryti. Tokią juostą gauna kiekvienas slankusis langas, kad ir kur jis būtų. Galite paversti jį išklotine naudodami jo išklotinės mygtuką arba `Super + T` (ir paspausti tai dar kartą, kad jis vėl taptų slankusis, nes išklotinės langas antraštės juostos neturi). Dabar paspauskite `Super + Shift + F`, kad atvertumėte failų tvarkyklę. Turėsite dailų keturių langų išdėstymą:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Tarp langų, kurie turi būti aktyvūs, judate su `Super + Arrow`. Tai perjungs židinį ir perkels žymeklį į naujos programos centrą. Ekrano krašte jis tęsiasi į monitorių toje pusėje.

Jei paspausite `Super + Shift + 2`, perkelsite šiuo metu sufokusuotą programą į antrą darbo sritį. `Super + Shift + 1` perkelia ją atgal. (O `Super + Shift + Alt + 2` perkels šiuo metu sufokusuotą programą į antrą darbo sritį neperjungdami į ją).

Turint daugiau nei vieną monitorių, kiekvienas monitorius turi savo darbo sritis nuo 1 iki 10. `Super + 2` pereina į monitoriaus, kuriame esate, antrą darbo sritį, o kiekvieno monitoriaus viršutinė juosta rodo jo paties darbo sritis ir tą, kurią jis rodo. `Super + Tab` ciklu pereina per monitoriaus, kuriame esate, darbo sritis. `Super + Shift + Ctrl + Arrows` perkelia langą, kuriame esate, į monitorių ta kryptimi, į jo rodomą darbo sritį, o `Super + Shift + Alt + Arrows` perkelia darbo sritį, kurioje esate, į monitorių ta kryptimi, kur ji gauna tą patį numerį, jei jis laisvas. Monitorius išlaiko savo darbo sritis, kai jį atjungiate: jos prisijungia prie kito ekrano, sunumeruotos po tų, kurias jis jau turi, ir grįžta su senais numeriais, kai monitorius sugrįžta.

Jei laikysite nuspaudę `Super` ir pele spustelėsite langą, galėsite pertvarkyti, kur jis yra. Jei laikysite `Super` ir naudosite dešinį pelės mygtuką, galėsite laisvai keisti lango dydį.

Langą uždarote su `Super + W` arba `Super + Q` (o visus langus uždarote su `Ctrl + Alt + Delete`).

Taip pat galite pereiti į viso ekrano režimą su `Super + F` ar net tiesiog į viso pločio (išlaikydami viršutinę juostą) su `Super + Alt + F`, arba į viso ekrano režimą lange su `Super + Ctrl + F` (tinka YouTube!).

### Dwindle ir slenkantis išdėstymas

Numatytasis Omarchy išdėstymas vadinamas dwindle. Jis visą laiką laiko visus langus, kuriuos atveriate vienoje darbo srityje, matomus, net jei turi juos sumažinti.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Bet taip pat galite pasirinkti paversti darbo sritį slenkančiu išdėstymu, kur langai išrikiuoti greta, už matomo ekrano krašto. Arba galite padaryti ją slankiąja, kur langai laisvai persidengia ir jūs patys juos išdėstote.

Paspaudus `Super + L`, viena darbo sritis tampa slankioji, paspaudus dar kartą ji tampa slenkanti, o trečias paspaudimas grąžina ją į dwindle. `Super + Alt + L` pereina per juos kita kryptimi. Langas, kuris ir taip yra slankusis — toks, kurį iškėlėte su `Super + T`, arba programa, kuri visada atsidaro kaip slankioji — lieka slankusis, kai darbo sritis grįžta prie išklotinės. Viršutinė juosta pažymi darbo sritį, kurioje esate, jos išdėstymu: kvadratas reiškia dwindle, trikampis — slankųjį, o apskritimas — slenkantį. Spustelėjus tą žymą, išdėstymas taip pat keičiasi ciklu, kaip ir paspaudus ekrano klavišą nešiojamuosiuose kompiuteriuose, kurie tokį turi.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Pasirinkimas yra kiekvienai darbo sričiai atskirai ir jis išlieka. Taigi galite laikyti 1 darbo sritį su dwindle naršymui, o 2 darbo sritį su slenkančiu išdėstymu kodui, ir jos taip sugrįš po paleidimo iš naujo.

Jei norite naudoti slenkantį išdėstymą kaip numatytąjį, galite tai nustatyti faile `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Slankiosios darbo sritys

Slankioji darbo sritis veikia kaip tradicinis darbalaukis: langai persidengia, o jūs patys juos judinate ir keičiate jų dydį. Kiekvienas langas gauna antraštės juostą jūsų temos spalvomis su mygtukais sumažinti, padidinti, paversti išklotine ir uždaryti. `Super + M` taip pat sumažina sufokusuotą langą. Sumažintas langas laukia doke; spustelėkite jo programą, kad jį sugrąžintumėte. Spustelėkite langą, kad iškeltumėte jį į priekį. Keiskite jo dydį nuo bet kurio krašto ar kampo. Dukart spustelėkite antraštės juostą, kad padidintumėte langą išlaikydami viršutinę juostą matomą, ir dar kartą, kad sugrąžintumėte seną jo dydį. Chrome ir kitos Chromium pagrindu veikiančios naršyklės, Disks ir Document Viewer praleidžia antraštės juostą ir vietoj jos naudoja savo antraštę; `Super + Alt + F` jas padidina, o `Super + M` jas sumažina.

Kiekviena darbo sritis turi doką su jūsų prisegtomis programomis, viskuo, kas veikia, ir visų programų tinkleliu už programų mygtuko, kurį taip pat atveria `Super + Alt + Space` ir _Programos_ Omarchy meniu. Dešiniuoju pelės mygtuku spustelėkite programą tinklelyje arba paspauskite `Delete`, kad ją pašalintumėte. Spustelėkite programą, kad ją atvertumėte arba iškeltumėte jos langą į priekį; spustelėkite dar kartą, kad pereitumėte per jos langus ciklu. Files sugrąžina langą tik iš darbo srities, kurioje esate, o kitu atveju atveria naują, o Terminal ir Agent visada paleidžia dar vieną, nors sumažintas langas sugrįžta pirmas. Vidurinis spustelėjimas atveria naują langą. Vilkite piktogramą išilgai doko, kad ją perkeltumėte; įvilkus veikiančią programą tarp kitų, ji ten pasilieka. Spustelėkite dešiniuoju pelės mygtuku, kad laikytumėte programą doke, ją išimtumėte arba ją uždarytumėte. Dokas lieka iškeltas, kol darbo sritis tuščia, o kai darbo srityje atsiranda langas, jis slepiasi, kol žymeklis pasiekia jo kraštą. Viso ekrano langas jį paslepia visiškai. Vilkite programų mygtuką link kito ekrano krašto, kad perkeltumėte doką ten. Spustelėkite jį dešiniuoju pelės mygtuku dėl _Padėtis_, kad pasirinktumėte kraštą, _Išdėstymas_, kad nustatytumėte numatytąjį išdėstymą, kaip tai daro _Išvaizda > Darbo srities išdėstymas_, ir _Matomumas_, kad dokas visada būtų įjungtas, kad pirmoji programa jį paslėptų arba kad jis visada būtų paslėptas. `omarchy dock visibility always` tai nustato iš terminalo. Piktogramos stovi plikos ant to, kas yra už jų; _Fonas_ tame pačiame meniu po jomis padeda sulietą lentyną, kaip tai daro _Išvaizda > Dokas > Doko fonas_ ir `omarchy dock backdrop on`. Padėtis taip pat yra skiltyje _Išvaizda > Dokas > Doko padėtis_, o `omarchy dock position left` ją nustato iš terminalo. Programos, kurias laikote doke, yra pritemdytos, kol jos neveikia. Norėdami išjungti doką, naudokite _Išvaizda > Dokas > Doko matomumas > Išjungti doką_ arba `omarchy dock visibility off`.

Naujos darbo sritys ir bet kuri, kuriai nesate suteikę savo išdėstymo su `Super + L`, naudoja numatytąjį išdėstymą. Pakeitus numatytąjį, kiekviena darbo sritis be langų nustatoma iš naujo į jį, o ta, kurioje yra langų, išlaiko turimą išdėstymą. Langas, sumažintas į doką, vis tiek laikomas langu darbo srityje, iš kurios jis išėjo. Pasirinkite jį skiltyje _Išvaizda > Darbo srities išdėstymas_: Išklotinė, Slankioji arba Slenkanti. `omarchy hyprland workspace layout default scrolling` tai nustato iš terminalo.

### Langų grupavimas

Langus galima grupuoti naudojant `Super + G`. Kai esate grupėje, kiekvienas langas, kurį paleidžiate, kol ji aktyvi, priklausys grupei. Tarp šių sugrupuotų langų galite judėti naudodami `Super + Ctrl + Arrow Left/Right` arba `Super + Alt + 1/2/3/4`, kad pereitumėte tiesiai prie sugrupuotų langų eilės tvarka.

Galite perkelti langą iš grupavimo su `Super + Alt + G` arba išardyti visą grupę dar kartą paspausdami `Super + G`. Galiausiai galite perkelti langus iš už grupės ribų į ją su `Super + Alt + Arrows`.

### Langų iškėlimas

Galite iškelti langą iš jo darbo srities priskyrimo su `Super + O`. Tai prisegs jį kaip slankųjį langą, kuris seka jus į bet kurią darbo sritį, į kurią pereinate. Puikiai tinka vaizdo leistuvėms ir panašiems dalykams.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad darbo sritis

Yra speciali viso dydžio scratchpad darbo sritis, kuri uždengia bet kurią darbo sritį, kurioje šiuo metu esate. Tai, kas joje yra, pasiekiate naudodami `Super + S`, o langus ten įdedate naudodami `Super + Alt + S`.

Ji gerai tinka valdikliams ar terminalui, su kuriuo norite greitai sąveikauti nepalikdami dabartinės darbo srities.

### Quake konsolė

Galiausiai yra pusės aukščio Quake konsolė, kuri nusileidžia virš bet kurios darbo srities, kurioje šiuo metu esate. Perjunkite ją su `Super + the key above Tab` (grave JAV išdėstymuose) ir įdėkite ten langą naudodami `Super + Shift + the key above Tab`.

Pirmą kartą ją atidarius, ji paleidžia jūsų numatytąjį agentą arba paprašo pasirinkti vieną, jei dar nesate pasirinkę. Kol konsolėje yra vienas langas, ji nusileidžia kaip centre esantis skydelis, o ne apima visą ekraną. Įdėkite į ją antrą programą ir ji grįžta į visą plotį, kad abi turėtų vietos būti greta.

Norėdami perkelti langą nuo scratchpad arba konsolės, siųskite jį tiesiai į kitą darbo sritį su kažkuo panašiu į `Super + Shift + 1`.

### Reikia šiek tiek priprasti!

Prireikia šiek tiek laiko priprasti taip naršyti darbalaukyje, bet kai priprasite, bus sunku grįžti prie tradicinės pele valdomo darbalaukio patirties!
