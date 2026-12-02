# Navigasjon

Alt i Omarchy skjer via tastaturet — _ALT!_ Når systemet starter for første gang, kan du bokstavelig talt ikke gjøre en eneste ting med bare musa. Men du kan trykke på `Super + Space` for å få fram Omarchy-menyen, og herfra kan du gjøre så godt som alt.

Men Omarchy-menyen er ikke engang ment å være hovedmåten å betjene systemet på mesteparten av tiden. Vi kan gjøre det raskere enn det! Alle de viktigste applikasjonene er bundet direkte til egne hurtigtaster. Du starter terminalen med `Super + Return` og en nettleser med `Super + Shift + Return`. Prøv å gjøre det ene etter det andre, så ser du magien med Hyprlands flislegging i aksjon:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Du kan deretter trykke på `Super + J` for å stable dem oppå hverandre i stedet for side ved side:

 ![navigation-stacked](images/navigation-stacked.webp)

Trykk på `Super + J` igjen for å få dem tilbake til side-ved-side-posisjonene sine. Prøv deretter `Super + Shift + Arrow Right` mens du er i nettleseren, for å bytte om på vinduene.

Prøv nå `Super + Shift + T` for å starte aktivitetsmonitoren. Den vises som et flytende vindu, med en tittellinje du kan dra den etter, og knapper for å minimere, maksimere, flislegge og lukke det. Hvert flytende vindu får en slik, uansett hvor det er. Du kan flislegge det med flisleggingsknappen eller `Super + T` (og trykke på den igjen for å gjøre det flytende igjen, siden et flislagt vindu ikke har noen tittellinje). Trykk nå på `Super + Shift + F` for å åpne filbehandleren. Da får du et pent firveis oppsett:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Du navigerer mellom vinduet du vil ha aktivt, med `Super + Arrow`. Det bytter fokus og flytter markøren til midten av den nye applikasjonen. Ved kanten av en skjerm fortsetter den til skjermen på den siden.

Hvis du trykker på `Super + Shift + 2`, flytter du den gjeldende fokuserte applikasjonen til det andre arbeidsområdet. `Super + Shift + 1` flytter den tilbake. (Og `Super + Shift + Alt + 2` flytter den gjeldende fokuserte applikasjonen til det andre arbeidsområdet uten å bytte til det).

Med mer enn én skjerm har hver skjerm sine egne arbeidsområder 1 til 10. `Super + 2` går til det andre arbeidsområdet på skjermen du er på, og den øverste linjen på hver skjerm viser sine egne arbeidsområder og det den viser. `Super + Tab` går i syklus gjennom arbeidsområdene på skjermen du er på. `Super + Shift + Ctrl + Arrows` flytter vinduet du er på, til skjermen i den retningen, til arbeidsområdet den viser, og `Super + Shift + Alt + Arrows` flytter arbeidsområdet du er på, over til skjermen i den retningen, der det får samme nummer hvis det er ledig. En skjerm beholder arbeidsområdene sine når du kobler den fra: de slutter seg til en annen skjerms, nummerert etter dem den allerede har, og går tilbake til de gamle numrene sine når skjermen kommer tilbake.

Hvis du holder nede `Super` og bruker musa til å klikke på et vindu, kan du omorganisere hvor det sitter. Hvis du holder nede `Super` og bruker høyre museknapp, kan du fritt endre størrelsen på vinduet.

Du lukker et vindu med `Super + W` eller `Super + Q` (og lukker alle vinduer med `Ctrl + Alt + Delete`).

Du kan også gå til fullskjerm med `Super + F` eller til og med bare full bredde (og beholde den øverste linjen) med `Super + Alt + F` eller fullskjerm inne i et vindu med `Super + Ctrl + F` (bra for YouTube!).

### Dwindle vs. rullende layout

Standardlayouten i Omarchy heter dwindle. Den holder alle vinduene du åpner på ett enkelt arbeidsområde, synlige til enhver tid, selv om den må krympe dem.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Men du kan også velge å gjøre et arbeidsområde om til den rullende layouten der vinduer stilles opp side ved side, bortenfor den synlige kanten av skjermen. Eller du kan gjøre det flytende, der vinduer overlapper fritt og du plasserer dem selv.

Å trykke på `Super + L` gjør ett enkelt arbeidsområde flytende, å trykke på den igjen gjør det rullende, og et tredje trykk fører det tilbake til dwindle. `Super + Alt + L` går gjennom dem den andre veien. Et vindu som flyter uansett — ett du har spratt ut med `Super + T`, eller en app som alltid åpnes flytende — fortsetter å flyte når arbeidsområdet går tilbake til flislegging. Den øverste linjen markerer arbeidsområdet du er på, med layouten dets: en firkant for dwindle, en trekant for flytende og en sirkel for rullende. Å klikke på det merket går også i syklus gjennom layouten, og det gjør også skjermtasten på bærbare som har en slik.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valget gjelder per arbeidsområde, og det blir værende. Så du kan beholde arbeidsområde 1 på dwindle til surfing og arbeidsområde 2 på rullende til kode, og de kommer tilbake på den måten etter en omstart.

Hvis du ønsker å bruke den rullende layouten som standard, kan du stille det inn i `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Flytende arbeidsområder

Et flytende arbeidsområde fungerer som et tradisjonelt skrivebord: vinduer overlapper, og du flytter og endrer størrelsen på dem selv. Hvert vindu får en tittellinje i temaets farger, med knapper for å minimere, maksimere, flislegge og lukke. `Super + M` minimerer også det fokuserte vinduet. Et minimert vindu venter i dokken; klikk på appen dens for å hente det tilbake. Klikk på et vindu for å hente det fram. Endre størrelsen på det fra en hvilken som helst kant eller et hvilket som helst hjørne. Dobbeltklikk på en tittellinje for å maksimere vinduet samtidig som den øverste linjen forblir synlig, og igjen for å få den gamle størrelsen tilbake. Chrome og andre Chromium-baserte nettlesere, Disks og Document Viewer hopper over tittellinjen og bruker sin egen topptekst i stedet; `Super + Alt + F` maksimerer dem, og `Super + M` minimerer dem.

Hvert arbeidsområde har en dokk, med de festede appene dine, alt som kjører, og et rutenett med alle apper bak apper-knappen, som `Super + Alt + Space` og _Apper_ i Omarchy-menyen også åpner. Høyreklikk på en app på rutenettet, eller trykk på `Delete`, for å avinstallere den. Klikk på en app for å åpne den, eller for å hente vinduet dens fram; klikk igjen for å gå i syklus gjennom vinduene dens. Files henter bare tilbake et vindu fra arbeidsområdet du er på og åpner ellers et nytt, og Terminal og Agent starter alltid et nytt, selv om et minimert vindu kommer tilbake først. Midtklikk åpner et nytt vindu. Dra et ikon langs dokken for å flytte det; å dra en kjørende app inn blant de andre beholder den der. Høyreklikk for å beholde en app i dokken, ta den ut eller avslutte den. Dokken blir værende ute mens et arbeidsområde er tomt, og når arbeidsområdet har et vindu, skjuler den seg til pekeren når kanten dens. Et fullskjermvindu skjuler den helt. Dra apper-knappen mot en annen kant av skjermen for å flytte dokken dit. Høyreklikk på den for _Posisjon_, for å velge en kant, _Layout_, for å stille inn standardlayouten slik _Utseende > Arbeidsområdelayout_ gjør, og _Synlighet_, for å beholde dokken alltid på, la den første appen skjule den eller beholde den alltid skjult. `omarchy dock visibility always` stiller det inn fra en terminal. Ikonene står nakne på et tomt arbeidsområde, og på en glassaktig hylle som gjør det som er bak dem, uskarpt, når arbeidsområdet har et vindu; _Bakgrunn_ i samme meny beholder dem _Glassaktig_ eller _Klar_ alltid i stedet, slik _Utseende > Dokk > Dokkbakgrunn_ og `omarchy dock background glassy` gjør. Posisjonen er også under _Utseende > Dokk > Dokkposisjon_, og `omarchy dock position left` stiller den inn fra en terminal. Apper du beholder i dokken, er falmet mens de ikke kjører. For å slå av dokken bruker du _Utseende > Dokk > Dokksynlighet > Deaktiver dokk_ eller `omarchy dock visibility off`.

Nye arbeidsområder, og alle du ikke har gitt en egen layout med `Super + L`, bruker standardlayouten. Å endre standarden tilbakestiller alle arbeidsområder uten vinduer til den, mens ett med vinduer på seg beholder layouten det har. Et vindu som er minimert til dokken, teller fortsatt som et vindu på arbeidsområdet det forlot. Velg den under _Utseende > Arbeidsområdelayout_: Flislegging, Flytende eller Rullende. `omarchy hyprland workspace layout default scrolling` stiller den inn fra en terminal.

### Gruppering av vinduer

Vinduer kan grupperes med `Super + G`. Når du er i en gruppe, vil alle vinduer du starter mens den er aktiv, tilhøre gruppen. Du kan flytte mellom disse grupperte vinduene med `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` for å gå direkte til grupperte vinduer i rekkefølge.

Du kan flytte et vindu ut av grupperingen med `Super + Alt + G` eller demontere hele gruppen ved å trykke på `Super + G` igjen. Til slutt kan du flytte vinduer utenfor gruppen inn i den med `Super + Alt + Arrows`.

### Vinduer som sprettes ut

Du kan sprette et vindu ut av arbeidsområdeallokeringen sin med `Super + O`. Det fester det som et flytende vindu som følger deg på det arbeidsområdet du går til. Flott for videospillere og lignende.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-arbeidsområde

Det finnes et spesielt scratchpad-arbeidsområde i full størrelse som legger seg over det arbeidsområdet du er på. Du får tilgang til det som er på det, med `Super + S`, og du plasserer vinduer der med `Super + Alt + S`.

Det fungerer bra for kontroller eller en terminal du vil samhandle raskt med uten å forlate det gjeldende arbeidsområdet.

### Quake-konsoll

Til slutt finnes det en Quake-konsoll i halv høyde som faller ned over det arbeidsområdet du er på. Slå den av og på med `Super + the key above Tab` (grave på amerikanske oppsett), og plasser et vindu der med `Super + Shift + the key above Tab`.

Første gang den åpnes, starter den standardagenten din, eller ber deg velge én hvis du ikke har valgt én ennå. Mens konsollen inneholder ett enkelt vindu, faller den ned som et sentrert panel i stedet for å spenne over skjermen. Sett en annen app på den, og den går tilbake til full bredde, så de to har plass til å sitte side ved side.

For å flytte et vindu bort fra enten scratchpad-et eller konsollen sender du det direkte til et annet arbeidsområde med noe sånt som `Super + Shift + 1`.

### Det tar litt tid å venne seg til!

Det tar litt tid å venne seg til å navigere på skrivebordet på denne måten, men når du først gjør det, blir det vanskelig å gå tilbake til en tradisjonell musdrevet skrivebordsopplevelse!
