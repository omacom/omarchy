# Navigasjon

Alt i Omarchy skjer via tastaturet — _ALT!_ Når systemet starter for første gang, kan du bokstavelig talt ikke gjøre en eneste ting med bare musen. Men du kan trykke på `Super + Space` for å få fram Omarchy-menyen, og herfra kan du gjøre omtrent alt.

Men Omarchy-menyen er ikke engang ment å være hovedmåten å betjene systemet på mesteparten av tiden. Vi kan gjøre det raskere enn det! Alle de viktigste applikasjonene er bundet direkte til egne hurtigtaster. Du starter terminalen med `Super + Return` og en nettleser med `Super + Shift + Return`. Prøv å gjøre det ene etter det andre, så ser du magien i Hyprlands flislegging i aksjon:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Deretter kan du trykke på `Super + J` for å stable dem oppå hverandre i stedet for side ved side:

 ![navigation-stacked](images/navigation-stacked.webp)

Trykk på `Super + J` igjen for å få dem tilbake til side ved side-posisjonene sine. Prøv deretter `Super + Shift + Arrow Right` mens du er i nettleseren, for å bytte om på vinduene.

Prøv nå `Super + Shift + T` for å starte aktivitetsmonitoren. Den dukker opp som et flytende vindu, med en tittellinje du kan dra den etter, og knapper for å minimere, maksimere, flislegge og lukke den. Hvert flytende vindu får en slik, uansett hvor det er. Du kan flislegge det med flisleggingsknappen dens eller `Super + T` (og trykke på den igjen for å gjøre det flytende igjen, siden et flislagt vindu ikke har noen tittellinje). Trykk nå på `Super + Shift + F` for å åpne filbehandleren. Da får du et ryddig fireveisoppsett:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Du navigerer mellom vinduene og velger hvilket som skal være aktivt, med `Super + Arrow`. Det bytter fokus og flytter markøren til midten av den nye applikasjonen. Ved kanten av en skjerm fortsetter den til skjermen på den siden.

Hvis du trykker på `Super + Shift + 2`, flytter du applikasjonen som har fokus, til det andre arbeidsområdet. `Super + Shift + 1` flytter den tilbake. (Og `Super + Shift + Alt + 2` flytter applikasjonen som har fokus, til det andre arbeidsområdet uten å bytte til det).

Med mer enn én skjerm har hver skjerm sine egne arbeidsområder 1 til 10. `Super + 2` går til det andre arbeidsområdet på skjermen du er på, og topplinjen på hver skjerm viser dens egne arbeidsområder og det den viser. `Super + Tab` blar gjennom arbeidsområdene på skjermen du er på. `Super + Shift + Ctrl + Arrows` flytter vinduet du er på, til skjermen i den retningen, til arbeidsområdet den viser, og `Super + Shift + Alt + Arrows` flytter arbeidsområdet du er på, over til skjermen i den retningen, der det får samme nummer hvis det er ledig. En skjerm beholder arbeidsområdene sine når du kobler den fra: De slutter seg til arbeidsområdene på en annen skjerm, nummerert etter dem den allerede har, og går tilbake under de gamle numrene sine når skjermen kommer tilbake.

Hvis du holder nede `Super` og bruker musen til å klikke på et vindu, kan du flytte om på hvor det ligger. Hvis du holder nede `Super` og bruker høyre museknapp, kan du fritt endre størrelsen på vinduet.

Du lukker et vindu med `Super + W` eller `Super + Q` (og lukker alle vinduer med `Ctrl + Alt + Delete`).

Du kan også gå i fullskjerm med `Super + F`, eller bare i full bredde (og beholde topplinjen) med `Super + Alt + F`, eller i fullskjerm inne i et vindu med `Super + Ctrl + F` (perfekt til YouTube!).

### Dwindle vs. rullende layout

Standardlayouten i Omarchy heter dwindle. Den holder alle vinduene du åpner på et enkelt arbeidsområde, synlige til enhver tid, selv om den må krympe dem.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Men du kan også velge å gjøre et arbeidsområde til rullende layout, der vinduene står side ved side i en rad, forbi den synlige kanten av skjermen. Eller du kan gjøre det flytende, der vinduene overlapper fritt og du plasserer dem selv.

Når du trykker på `Super + L`, blir et enkelt arbeidsområde flytende, når du trykker igjen, blir det rullende, og et tredje trykk tar det tilbake til dwindle. `Super + Alt + L` går gjennom dem den andre veien. Et vindu som flyter uansett — ett du har poppet ut med `Super + T`, eller en app som alltid åpner flytende — fortsetter å flyte når arbeidsområdet går tilbake til flislegging. Topplinjen markerer arbeidsområdet du er på, med layouten dets: en firkant for dwindle, en trekant for flytende og en sirkel for rullende. Å klikke på det merket blar også gjennom layoutene, og det samme gjør skjermtasten på bærbare som har en slik.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valget gjelder per arbeidsområde, og det blir værende. Så du kan beholde arbeidsområde 1 på dwindle til surfing og arbeidsområde 2 på rullende til kode, og de kommer tilbake slik etter en omstart.

Hvis du vil bruke rullende layout som standard, kan du sette det i `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Flytende arbeidsområder

Et flytende arbeidsområde fungerer som et tradisjonelt skrivebord: Vinduene overlapper, og du flytter og tilpasser størrelsen på dem selv. Hvert vindu får en tittellinje i fargene til temaet ditt, med knapper for å minimere, maksimere, flislegge og lukke. `Super + M` minimerer også vinduet som har fokus. Et minimert vindu venter i dokken; klikk på appen dets for å hente det tilbake. Klikk på et vindu for å bringe det fremst. Endre størrelsen fra en hvilken som helst kant eller et hvilket som helst hjørne. Dobbeltklikk på en tittellinje for å maksimere vinduet mens topplinjen fortsatt er synlig, og igjen for å få den gamle størrelsen tilbake. Chrome og andre Chromium-baserte nettlesere, Disks og Document Viewer hopper over tittellinjen og bruker sin egen topptekst i stedet; `Super + Alt + F` maksimerer dem, og `Super + M` minimerer dem.

Hvert arbeidsområde har en dokk, med appene du har festet, alt som kjører, og et rutenett med alle apper bak apper-knappen, som `Super + Alt + Space` og _Apper_ i Omarchy-menyen også åpner. Høyreklikk på en app på rutenettet, eller trykk på `Delete`, for å avinstallere den. Klikk på en app for å åpne den, eller for å bringe vinduet dens fremst; klikk igjen for å bla gjennom vinduene dens. Files henter bare tilbake et vindu fra arbeidsområdet du er på, og åpner ellers et nytt, og Terminal og Agent starter alltid et nytt til, selv om et minimert vindu kommer tilbake først. Midtklikk åpner et nytt vindu. Dra et ikon langs dokken for å flytte det; å dra en app som kjører, inn blant de andre beholder den der. Høyreklikk for å beholde en app i dokken, ta den ut, eller avslutte den. Dokken blir stående ute mens et arbeidsområde er tomt, og så snart arbeidsområdet har et vindu, skjuler den seg til pekeren når kanten dens. Et fullskjermsvindu skjuler den helt. Dra apper-knappen mot en annen kant av skjermen for å flytte dokken dit. Høyreklikk på den for _Posisjon_, for å velge en kant, _Layout_, for å sette standardlayouten slik _Utseende > Arbeidsområdelayout_ gjør, og _Synlighet_, for å holde dokken alltid på, la den første appen skjule den, eller holde den alltid skjult. `omarchy dock visibility always` setter det fra en terminal. Posisjonen finnes også under _Utseende > Dokk > Dokkposisjon_, og `omarchy dock position left` setter det fra en terminal. Apper du beholder i dokken, er nedtonet mens de ikke kjører. For å slå av dokken bruker du _Utseende > Dokk > Dokksynlighet > Deaktiver dokk_ eller `omarchy dock visibility off`.

Nye arbeidsområder, og alle du ikke har gitt en egen layout med `Super + L`, bruker standardlayouten. Å endre standarden tilbakestiller alle arbeidsområder uten vinduer til den, mens et med vinduer på beholder layouten det har. Et vindu som er minimert til dokken, teller fortsatt som et vindu på arbeidsområdet det forlot. Velg den under _Utseende > Arbeidsområdelayout_: Flislegging, Flytende eller Rullende. `omarchy hyprland workspace layout default scrolling` setter det fra en terminal.

### Gruppering av vinduer

Vinduer kan grupperes med `Super + G`. Når du er i en gruppe, vil alle vinduer du starter mens den er aktiv, tilhøre gruppen. Du kan flytte mellom disse grupperte vinduene med `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` for å gå direkte til grupperte vinduer i rekkefølge.

Du kan flytte et vindu ut av grupperingen med `Super + Alt + G`, eller demontere hele gruppen ved å trykke på `Super + G` igjen. Til slutt kan du flytte vinduer utenfor gruppen inn i den med `Super + Alt + Arrows`.

### Å poppe ut vinduer

Du kan poppe et vindu ut av arbeidsområdeplassen dets med `Super + O`. Da festes det som et flytende vindu som følger deg til det arbeidsområdet du går til. Flott til videospillere og slikt.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-arbeidsområde

Det finnes et eget scratchpad-arbeidsområde i full størrelse som legger seg over det arbeidsområdet du er på. Du får tilgang til det som er på det, med `Super + S`, og du plasserer vinduer der med `Super + Alt + S`.

Det fungerer godt til kontroller eller en terminal du vil samhandle raskt med uten å forlate det nåværende arbeidsområdet.

### Quake-konsoll

Til slutt finnes det en Quake-konsoll i halv høyde som faller ned over det arbeidsområdet du er på. Slå den av og på med `Super + the key above Tab` (grave på amerikanske oppsett), og plasser et vindu der med `Super + Shift + the key above Tab`.

Første gang den åpner seg, starter den standardagenten din, eller ber deg velge en hvis du ikke har valgt en ennå. Mens konsollen bare har ett vindu, faller den ned som et sentrert panel i stedet for å spenne over hele skjermen. Sett en annen app på den, og den går tilbake til full bredde, så de to har plass til å ligge side ved side.

For å flytte et vindu bort fra enten scratchpad-arbeidsområdet eller konsollen sender du det direkte til et annet arbeidsområde med noe som `Super + Shift + 1`.

### Det tar litt tid å venne seg til!

Det tar litt tid å venne seg til å navigere skrivebordet på denne måten, men når du først gjør det, blir det vanskelig å gå tilbake til en tradisjonell musdrevet skrivebordsopplevelse!
