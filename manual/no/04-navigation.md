# Navigasjon

Alt i Omarchy skjer via tastaturet — _ALT SAMMEN!_ Når systemet starter første gang, kan du bokstavelig talt ikke gjøre noe som helst med bare musa. Men du kan trykke `Super + Space` for å vise Omarchy-menyen, og herfra kan du gjøre nesten alt.

Men Omarchy-menyen er ikke engang ment å være hovedmåten å betjene systemet på mesteparten av tiden. Vi kan gjøre det raskere enn det! Alle de viktigste applikasjonene er bundet direkte til egne hurtigtaster. Du starter terminalen med `Super + Return` og en nettleser med `Super + Shift + Return`. Prøv å gjøre det ene etter det andre, så ser du magien i Hyprlands tiling i aksjon:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Deretter kan du trykke `Super + J` for å stable dem oppå hverandre i stedet for side ved side:

 ![navigation-stacked](images/navigation-stacked.webp)

Trykk `Super + J` igjen for å få dem tilbake til plassene side ved side. Prøv deretter `Super + Shift + Arrow Right` mens du er i nettleseren for å bytte om på vinduene.

Prøv nå `Super + Shift + T` for å starte Aktivitetsmonitoren. Den vises som et flytende vindu, med en tittellinje du kan dra den etter og knapper for å minimere, maksimere og lukke den. Hvert flytende vindu får en, uansett hvor det er. Du kan legge det i fliser med `Super + T` (og trykke det igjen for å gjøre det flytende igjen). Trykk nå `Super + Shift + F` for å åpne filbehandleren. Da får du et pent firveis oppsett:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Du navigerer til vinduet du vil ha aktivt med `Super + Arrow`. Dette bytter fokus og flytter markøren til midten av den nye applikasjonen. Ved kanten av en skjerm fortsetter den til skjermen på den siden.

Hvis du trykker `Super + Shift + 2`, flytter du applikasjonen som har fokus, til det andre arbeidsområdet. `Super + Shift + 1` flytter den tilbake. (Og `Super + Shift + Alt + 2` flytter applikasjonen som har fokus, til det andre arbeidsområdet uten å bytte til det).

Med mer enn én skjerm har hver skjerm sine egne arbeidsområder 1 til 10. `Super + 2` går til det andre arbeidsområdet på skjermen du er på, og den øverste linjen på hver skjerm viser sine egne arbeidsområder og det den viser. `Super + Tab` blar gjennom arbeidsområdene på skjermen du er på. `Super + Shift + Ctrl + Arrows` flytter vinduet du er på til skjermen i den retningen, til arbeidsområdet den viser, og `Super + Shift + Alt + Arrows` flytter arbeidsområdet du er på over til skjermen i den retningen, der det får samme nummer hvis det er ledig. En skjerm beholder arbeidsområdene sine når du kobler den fra: de slår seg sammen med en annen skjerms, nummerert etter de den allerede har, og går tilbake til de gamle numrene sine når skjermen kommer tilbake.

Hvis du holder nede `Super` og bruker musa til å klikke på et vindu, kan du endre hvor det ligger. Hvis du holder nede `Super` og bruker høyre museknapp, kan du fritt endre størrelsen på vinduet.

Du lukker et vindu med `Super + W` eller `Super + Q` (og lukker alle vinduer med `Ctrl + Alt + Delete`).

Du kan også gå til fullskjerm med `Super + F`, eller bare til full bredde (og beholde den øverste linjen) med `Super + Alt + F`, eller til fullskjerm inne i et vindu med `Super + Ctrl + F` (perfekt for YouTube!).

### Dwindle mot scrolling-layout

Standardlayouten i Omarchy heter dwindle. Den holder alle vinduene du åpner på ett enkelt arbeidsområde synlige til enhver tid, selv om den må krympe dem.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Men du kan også velge å gjøre et arbeidsområde til scrolling-layouten, der vinduer stilles opp side ved side, forbi den synlige kanten av skjermen. Eller du kan gjøre det flytende, der vinduer overlapper fritt og du plasserer dem selv.

Å trykke `Super + L` gjør ett enkelt arbeidsområde flytende, å trykke det igjen gjør det til scrolling, og et tredje trykk tar det tilbake til dwindle. `Super + Alt + L` går gjennom dem den andre veien. Et vindu som uansett flyter — ett du poppet ut med `Super + T`, eller en app som alltid åpnes flytende — fortsetter å flyte når arbeidsområdet går tilbake til tiling. Den øverste linjen markerer arbeidsområdet du er på med layouten dets: en firkant for dwindle, en trekant for flytende og en sirkel for scrolling. Å klikke på det merket blar også gjennom layoutene, og det gjør skjermtasten på bærbare som har en slik også.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valget gjelder per arbeidsområde, og det blir værende. Så du kan beholde arbeidsområde 1 på dwindle til surfing og arbeidsområde 2 på scrolling til kode, og de kommer tilbake slik etter en omstart.

Hvis du vil bruke scrolling-layouten som standard, kan du sette det i `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Flytende arbeidsområder

Et flytende arbeidsområde fungerer som et tradisjonelt skrivebord: vinduer overlapper, og du flytter og endrer størrelsen på dem selv. Hvert vindu får en tittellinje i fargene til temaet ditt, med knapper for å minimere, maksimere og lukke. `Super + M` minimerer også vinduet som har fokus. Et minimert vindu venter i dokken; klikk på appen dets for å hente det tilbake. Klikk på et vindu for å bringe det fremst. Endre størrelsen fra en hvilken som helst kant eller et hvilket som helst hjørne. Dobbeltklikk på en tittellinje for å maksimere vinduet mens den øverste linjen fortsatt er i syne, og igjen for å få den gamle størrelsen tilbake. Chrome og andre Chromium-baserte nettlesere, Disks og Document Viewer hopper over tittellinjen og bruker sin egen overskrift i stedet; `Super + Alt + F` maksimerer dem, og `Super + M` minimerer dem.

Hvert arbeidsområde har en dokk, med de festede appene dine, alt som kjører, og et rutenett med alle appene bak app-knappen, som `Super + Alt + Space` og _Apps_ i Omarchy-menyen også åpner. Høyreklikk på en app i rutenettet, eller trykk `Delete`, for å avinstallere den. Klikk på en app for å åpne den, eller for å bringe vinduet dens fremst; klikk igjen for å bla gjennom vinduene dens. Files henter bare tilbake et vindu fra arbeidsområdet du er på og åpner ellers et nytt, og Terminal og Agent starter alltid et nytt, selv om et minimert vindu kommer tilbake først. Midtklikk åpner et nytt vindu. Dra et ikon langs dokken for å flytte det; å dra en kjørende app inn blant de andre beholder den der. Høyreklikk for å beholde en app i dokken, ta den ut, eller avslutte den. Dokken blir værende ute mens et arbeidsområde er tomt, og når arbeidsområdet har et vindu, skjuler den seg til pekeren når kanten dens. Et fullskjermvindu skjuler den helt. Dra app-knappen mot en annen kant av skjermen for å flytte dokken dit. Høyreklikk på den for _Position_, for å velge en kant, _Layout_, for å sette standardlayouten slik _Appearance > Workspace Layout_ gjør, og _Visibility_, for å holde dokken alltid på, la den første appen skjule den, eller holde den alltid skjult. `omarchy dock visibility always` setter det fra en terminal. Posisjonen er også under _Appearance > Dock > Dock Position_, og `omarchy dock position left` setter den fra en terminal. Apper du beholder i dokken, er falmet mens de ikke kjører. For å holde dokken til flytende arbeidsområder bruker du _Appearance > Dock > Dock Only on Floating_ eller `omarchy dock tiling off`.

Nye arbeidsområder, og alle du ikke har gitt en egen layout med `Super + L`, bruker standardlayouten. Å endre standarden tilbakestiller hvert arbeidsområde uten vinduer til den, mens et med vinduer på beholder layouten det har. Et vindu som er minimert til dokken, teller fortsatt som et vindu på arbeidsområdet det forlot. Velg den under _Appearance > Workspace Layout_: Tiling, Floating eller Scrolling. `omarchy hyprland workspace layout default scrolling` setter den fra en terminal.

### Gruppering av vinduer

Vinduer kan grupperes med `Super + G`. Når du er i en gruppe, vil hvert vindu du starter mens den er aktiv, tilhøre gruppen. Du kan flytte mellom disse grupperte vinduene med `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` for å gå direkte til grupperte vinduer i rekkefølge.

Du kan flytte et vindu ut av grupperingen med `Super + Alt + G` eller demontere hele gruppen ved å trykke `Super + G` igjen. Til slutt kan du flytte vinduer utenfor gruppen inn i den med `Super + Alt + Arrows`.

### Vinduer som poppes ut

Du kan poppe et vindu ut av arbeidsområdet det hører til med `Super + O`. Det fester det som et flytende vindu som følger deg til uansett hvilket arbeidsområde du går til. Perfekt for videospillere og lignende.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-arbeidsområde

Det finnes et spesielt scratchpad-arbeidsområde i full størrelse som legger seg over arbeidsområdet du er på. Du får tilgang til det som er på det med `Super + S`, og du plasserer vinduer der med `Super + Alt + S`.

Det fungerer godt for kontroller eller en terminal du vil samhandle raskt med uten å forlate det gjeldende arbeidsområdet.

### Quake-konsoll

Til slutt finnes det en Quake-konsoll i halv høyde som faller ned over arbeidsområdet du er på. Slå den av og på med `Super + the key above Tab` (grave på amerikanske oppsett), og plasser et vindu der med `Super + Shift + the key above Tab`.

Første gang den åpnes, starter den standardagenten din, eller ber deg velge en hvis du ikke har valgt en ennå. Mens konsollen inneholder ett enkelt vindu, faller den ned som et sentrert panel i stedet for å strekke seg over hele skjermen. Sett en annen app på den, og den går tilbake til full bredde, slik at de to har plass til å ligge side ved side.

For å flytte et vindu bort fra enten scratchpad-en eller konsollen sender du det direkte til et annet arbeidsområde med noe som `Super + Shift + 1`.

### Det krever litt tilvenning!

Det tar litt tid å venne seg til å navigere på skrivebordet slik, men når du først har gjort det, blir det vanskelig å gå tilbake til en tradisjonell musestyrt skrivebordsopplevelse!
