# Navigasjon

Alt i Omarchy skjer via tastaturet — _ALT!_ Når systemet starter for første gang, kan du bokstavelig talt ikke gjøre noen ting med bare musen. Men du kan trykke `Super + Space` for å vise Omarchy-menyen, og herfra kan du gjøre så godt som alt.

Men Omarchy-menyen er ikke engang ment å være den viktigste måten å bruke systemet på mesteparten av tiden. Vi kan gjøre det raskere enn som så! Alle de viktigste applikasjonene er bundet direkte til egne hurtigtaster. Du starter terminalen med `Super + Return` og en nettleser med `Super + Shift + Return`. Prøv å gjøre det ene etter det andre, så ser du magien med Hyprland sin flislegging i aksjon:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Deretter kan du trykke `Super + J` for å stable dem oppå hverandre i stedet for side ved side:

 ![navigation-stacked](images/navigation-stacked.webp)

Trykk `Super + J` igjen for å sette dem tilbake side ved side. Prøv deretter `Super + Shift + Arrow Right` mens du er i nettleseren for å bytte om på vinduene.

Prøv nå `Super + Shift + T` for å starte Aktivitetsmonitoren. Den vises som et flytende vindu, med en tittellinje du kan dra den etter og knapper for å minimere, maksimere, flislegge og lukke den. Hvert flytende vindu får en slik, uansett hvor det er. Du kan flislegge det med flisleggingsknappen eller `Super + T` (og trykke det igjen for å gjøre det flytende igjen, siden et flislagt vindu ikke har noen tittellinje). Trykk nå `Super + Shift + F` for å åpne filbehandleren. Da får du et pent firveis oppsett:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Du navigerer mellom vinduet du vil ha aktivt med `Super + Arrow`. Da byttes fokus, og markøren flyttes til midten av den nye applikasjonen. Ved kanten av en skjerm fortsetter den til skjermen på den siden.

Hvis du trykker `Super + Shift + 2`, flytter du den gjeldende fokuserte applikasjonen til det andre arbeidsområdet. `Super + Shift + 1` flytter den tilbake. (Og `Super + Shift + Alt + 2` flytter den gjeldende fokuserte applikasjonen til det andre arbeidsområdet uten å bytte til det).

Med mer enn én skjerm har hver skjerm sine egne arbeidsområder 1 til 10. `Super + 2` går til det andre arbeidsområdet på skjermen du er på, og topplinjen på hver skjerm viser sine egne arbeidsområder og det den viser. `Super + Tab` blar gjennom arbeidsområdene på skjermen du er på. `Super + Shift + Ctrl + Arrows` flytter vinduet du er på til skjermen i den retningen, til arbeidsområdet den viser, og `Super + Shift + Alt + Arrows` flytter arbeidsområdet du er på over til skjermen i den retningen, der det får samme nummer hvis det er ledig. En skjerm beholder arbeidsområdene sine når du kobler den fra: de slutter seg til arbeidsområdene på en annen skjerm, nummerert etter dem den allerede har, og går tilbake til de gamle numrene sine når skjermen kommer tilbake.

Hvis du holder nede `Super` og bruker musen til å klikke på et vindu, kan du endre hvor det plasseres. Hvis du holder `Super` og bruker høyre museknapp, kan du fritt endre størrelsen på vinduet.

Du lukker et vindu med `Super + W` eller `Super + Q` (og lukker alle vinduer med `Ctrl + Alt + Delete`).

Du kan også gå i fullskjerm med `Super + F`, eller bare i full bredde (og beholde topplinjen) med `Super + Alt + F`, eller i fullskjerm inne i et vindu med `Super + Ctrl + F` (supert for YouTube!).

### Dwindle vs scrolling-layout

Standardlayouten i Omarchy heter dwindle. Den holder alle vinduene du åpner på ett enkelt arbeidsområde synlige til enhver tid, selv om den må krympe dem.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Men du kan også velge å gjøre et arbeidsområde til scrolling-layout, der vinduer stilles opp side ved side utover den synlige kanten av skjermen. Eller du kan gjøre det flytende, der vinduer overlapper fritt og du plasserer dem selv.

Å trykke `Super + L` gjør ett enkelt arbeidsområde flytende, å trykke det igjen gjør det til scrolling, og et tredje trykk fører det tilbake til dwindle. `Super + Alt + L` går gjennom dem den andre veien. Et vindu som flyter uansett — ett du har løftet ut med `Super + T`, eller en app som alltid åpnes flytende — fortsetter å flyte når arbeidsområdet går tilbake til flislegging. Topplinjen markerer arbeidsområdet du er på med layouten dens: en firkant for dwindle, en trekant for floating og en sirkel for scrolling. Å klikke på det merket blar også gjennom layoutene, og det gjør skjermtasten på bærbare som har en slik også.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valget gjelder per arbeidsområde, og det blir værende. Så du kan beholde arbeidsområde 1 på dwindle til surfing og arbeidsområde 2 på scrolling til kode, og de kommer tilbake slik etter en omstart.

Hvis du ønsker å bruke scrolling-layout som standard, kan du sette det i `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Flytende arbeidsområder

Et flytende arbeidsområde fungerer som et tradisjonelt skrivebord: vinduer overlapper, og du flytter og tilpasser størrelsen på dem selv. Hvert vindu får en tittellinje i fargene til temaet ditt, med knapper for å minimere, maksimere, flislegge og lukke. `Super + M` minimerer også det fokuserte vinduet. Et minimert vindu venter i dokken; klikk på appen dens for å hente det tilbake. Klikk på et vindu for å bringe det frem. Endre størrelsen fra en hvilken som helst kant eller et hvilket som helst hjørne. Dobbeltklikk på en tittellinje for å maksimere vinduet mens topplinjen forblir synlig, og igjen for å få den gamle størrelsen tilbake. Chrome og andre Chromium-baserte nettlesere, Disks og Document Viewer hopper over tittellinjen og bruker sin egen overskrift i stedet; `Super + Alt + F` maksimerer dem, og `Super + M` minimerer dem.

Hvert arbeidsområde har en dokk, med de festede appene dine, alt som kjører, og et rutenett med alle apper bak appknappen, som `Super + Alt + Space` og _Apps_ i Omarchy-menyen også åpner. Høyreklikk på en app på rutenettet, eller trykk `Delete`, for å avinstallere den. Klikk på en app for å åpne den, eller for å bringe vinduet dens frem; klikk igjen for å bla gjennom vinduene dens. Files henter bare tilbake et vindu fra arbeidsområdet du er på og åpner ellers et nytt, og Terminal og Agent starter alltid et nytt, selv om et minimert vindu kommer tilbake først. Midtklikk åpner et nytt vindu. Dra et ikon langs dokken for å flytte det; å dra en kjørende app inn blant de andre beholder den der. Høyreklikk for å beholde en app i dokken, ta den ut, eller avslutte den. Dokken forblir ute mens et arbeidsområde er tomt, og når arbeidsområdet har et vindu, skjuler den seg til pekeren når kanten dens. Et fullskjermsvindu skjuler den helt. Dra appknappen mot en annen kant av skjermen for å flytte dokken dit. Høyreklikk på den for _Position_, for å velge en kant, _Layout_, for å sette standardlayouten slik _Appearance > Workspace Layout_ gjør, og _Visibility_, for å holde dokken alltid på, la den første appen skjule den, eller holde den alltid skjult. `omarchy dock visibility always` setter det fra en terminal. Ikonene står på en glassaktig hylle som gjør det som er bak dem, uskarpt; _Background > Clear_ i samme meny lar dem i stedet stå bare, slik _Appearance > Dock > Dock Background > Clear Dock_ og `omarchy dock background none` gjør. Posisjonen er også under _Appearance > Dock > Dock Position_, og `omarchy dock position left` setter den fra en terminal. Apper du beholder i dokken, er nedtonet mens de ikke kjører. For å slå dokken av bruker du _Appearance > Dock > Dock Visibility > Disable Dock_ eller `omarchy dock visibility off`.

Nye arbeidsområder, og alle du ikke har gitt en egen layout med `Super + L`, bruker standardlayouten. Å endre standarden tilbakestiller alle arbeidsområder uten vinduer til den, mens et med vinduer på beholder layouten det har. Et vindu minimert til dokken teller fortsatt som et vindu på arbeidsområdet det forlot. Velg den under _Appearance > Workspace Layout_: Tiling, Floating eller Scrolling. `omarchy hyprland workspace layout default scrolling` setter den fra en terminal.

### Gruppering av vinduer

Vinduer kan grupperes med `Super + G`. Når du er i en gruppe, tilhører alle vinduer du starter mens den er aktiv, gruppen. Du kan flytte mellom disse grupperte vinduene med `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` for å gå direkte til de grupperte vinduene i rekkefølge.

Du kan flytte et vindu ut av grupperingen med `Super + Alt + G` eller demontere hele gruppen ved å trykke `Super + G` igjen. Til slutt kan du flytte vinduer utenfor gruppen inn i den med `Super + Alt + Arrows`.

### Å løfte ut vinduer

Du kan løfte et vindu ut av arbeidsområdeplasseringen dets med `Super + O`. Da festes det som et flytende vindu som følger deg til det arbeidsområdet du går til. Supert for videospillere og lignende.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-arbeidsområde

Det finnes et eget scratchpad-arbeidsområde i full størrelse som legger seg over det arbeidsområdet du er på. Du får tilgang til det som er på det med `Super + S`, og du plasserer vinduer der med `Super + Alt + S`.

Det fungerer godt for kontroller eller en terminal du vil samhandle raskt med uten å forlate det gjeldende arbeidsområdet.

### Quake-konsoll

Til slutt finnes det en Quake-konsoll i halv høyde som faller ned over det arbeidsområdet du er på. Du veksler den med `Super + the key above Tab` (grave på amerikanske oppsett), og plasserer et vindu der med `Super + Shift + the key above Tab`.

Første gang den åpnes, starter den standardagenten din, eller ber deg velge en hvis du ikke har valgt en ennå. Mens konsollen inneholder ett enkelt vindu, faller den ned som et midtstilt panel i stedet for å spenne over skjermen. Setter du en annen app på den, går den tilbake til full bredde, slik at de to har plass til å sitte side ved side.

For å flytte et vindu bort fra enten scratchpaden eller konsollen sender du det direkte til et annet arbeidsområde med noe slikt som `Super + Shift + 1`.

### Det krever litt tilvenning!

Det tar litt tid å bli vant til å navigere på skrivebordet på denne måten, men når du har gjort det, blir det vanskelig å gå tilbake til en tradisjonell musdrevet skrivebordsopplevelse!
