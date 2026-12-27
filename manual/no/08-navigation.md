# Vinduer og arbeidsområder

Omarchy er et flisleggende skrivebord: vinduer ordner seg selv for å fylle skjermen i stedet for å overlappe, og du flytter deg mellom dem, og mellom arbeidsområder (virtuelle skrivebord), fra tastaturet. Alt i Omarchy skjer via tastaturet. _ALT!_

Når systemet starter for første gang, får du et tomt arbeidsområde med topplinjen og dokken, og du kan klikke på en app i dokken eller Omarchy-logoen i topplinjen. Men den raske måten er å trykke på `Super + Space` for å vise Omarchy-menyen, og herfra kan du gjøre omtrent alt.

![Et tomt arbeidsområde med topplinjen over og dokken med festede apper under](images/navigation-dock.webp)

Men Omarchy-menyen er ikke engang ment å være hovedmåten å betjene systemet på mesteparten av tiden. Du kan bli raskere enn det! Alle de viktigste appene er bundet direkte til egne hurtigtaster. Du starter terminalen med `Super + Return` og en nettleser med `Super + Shift + Return`. Prøv å gjøre det ene etter det andre, så ser du magien med Hyprlands flislegging i aksjon:

![En nettleser og en terminal flislagt side ved side](images/navigation-browser-terminal.webp)

Du kan deretter trykke på `Super + J` for å stable dem oppå hverandre i stedet for side ved side:

![Nettleseren stablet oppå terminalen](images/navigation-stacked.webp)

Trykk på `Super + J` igjen for å få dem tilbake til side-ved-side-plasseringen. Prøv deretter `Super + Shift + Arrow Right` mens du er i nettleseren for å bytte vinduene.

Prøv nå `Super + Shift + T` for å starte Activity Monitor. Den vises som et flytende vindu, med en tittellinje du kan dra den etter, og knapper for å minimere, maksimere, flislegge og lukke den. Hvert flytende vindu får en, uansett hvor det er. Du kan flislegge det med flisknappen eller `Super + T` (og trykke på det igjen for å gjøre det flytende igjen, siden et flislagt vindu ikke har noen tittellinje). Trykk nå på `Super + Shift + F` for å åpne filbehandleren. Du får et ryddig firedelt oppsett:

![Fire flislagte vinduer: nettleser, terminal, aktivitetsmonitor og filbehandler](images/navigation-fourway-tiling.webp)

### Å flytte seg rundt

Dette er hurtigtastene du kommer til å bruke hele dagen. Hele listen finner du i [hurtigtaster](10-hotkeys.md), og `Super + K` viser den på skjermen.

| Hurtigtast | Funksjon |
| --- | --- |
| `Super + Arrow` | Flytt fokus til vinduet i den retningen. Markøren flytter seg til midten av det, og ved kanten av en skjerm fortsetter fokus til skjermen på den siden |
| `Super + Shift + Arrow` | Bytt vinduet med vinduet i den retningen |
| `Super + 2` | Gå til det andre arbeidsområdet |
| `Super + Shift + 2` | Flytt det fokuserte vinduet til det andre arbeidsområdet (`Super + Shift + 1` flytter det tilbake) |
| `Super + Shift + Alt + 2` | Flytt det fokuserte vinduet til det andre arbeidsområdet uten å bytte til det |
| `Super + W` eller `Super + Q` | Lukk vinduet |
| `Ctrl + Alt + Delete` | Lukk alle vinduer |
| `Super + F` | Fullskjerm |
| `Super + Alt + F` | Full bredde, med topplinjen beholdt |
| `Super + Ctrl + F` | Fullskjerm inne i vinduet (bra for YouTube!) |

Hvis du holder nede `Super` og bruker musen til å klikke på et vindu, kan du flytte på hvor det ligger. Hvis du holder nede `Super` og bruker høyre museknapp, kan du endre størrelsen på vinduet fritt.

### Mer enn én skjerm

Med mer enn én skjerm har hver skjerm sine egne arbeidsområder 1 til 10, og topplinjen på hver skjerm viser dens egne arbeidsområder og det den viser.

- `Super + 2` går til det andre arbeidsområdet på skjermen du er på.
- `Super + Tab` blar gjennom arbeidsområdene på skjermen du er på.
- `Super + Shift + Ctrl + Arrows` flytter vinduet du er på, til skjermen i den retningen, til arbeidsområdet den viser.
- `Super + Shift + Alt + Arrows` flytter arbeidsområdet du er på, over til skjermen i den retningen, der det får samme nummer hvis det er ledig.

En skjerm beholder arbeidsområdene sine når du kobler den fra: de slutter seg til arbeidsområdene på en annen skjerm, nummerert etter dem den allerede har, og går tilbake til de gamle numrene sine når skjermen kommer tilbake.

### Dwindle mot rullende layout

Standardlayouten i Omarchy heter dwindle. Den holder alle vinduene du åpner på ett enkelt arbeidsområde, synlige til enhver tid, selv om den må krympe dem.

![Layouten dwindle med tre vinduer som deler ett arbeidsområde](images/navigation-dwindle-layout.webp)

Men du kan også velge å gjøre et arbeidsområde om til den rullende layouten, der vinduer stilles opp side ved side, forbi den synlige kanten av skjermen. Eller du kan gjøre det flytende, der vinduer overlapper fritt og du plasserer dem selv.

![Den rullende layouten med to vinduer i full høyde og et varsel om at layouten for arbeidsområdet er satt til rullende](images/navigation-scrolling-layout.webp)

Når du trykker på `Super + L`, blir ett enkelt arbeidsområde flytende, når du trykker igjen, blir det rullende, og et tredje trykk tar det tilbake til dwindle. `Super + Alt + L` går gjennom dem den andre veien.

Topplinjen markerer arbeidsområdet du er på, med layouten dets: et kvadrat for dwindle, en trekant for flytende og en sirkel for rullende. Å klikke på det merket blar også gjennom layoutene, og det gjør skjermtasten på bærbare som har en, også.

Valget gjelder for hvert arbeidsområde, og det blir værende. Så du kan beholde arbeidsområde 1 på dwindle til surfing og arbeidsområde 2 på rullende til kode, og de kommer tilbake sånn etter en omstart.

Et vindu som flyter uansett (ett du spratt ut med `Super + T`, eller en app som alltid åpner flytende) fortsetter å flyte når arbeidsområdet går tilbake til flislegging.

### Standardlayouten

Nye arbeidsområder, og alle du ikke har gitt en egen layout med `Super + L`, bruker standardlayouten. Velg den under _Utseende > Layout for arbeidsområde_: Flislegging, Flytende eller Rullende. `omarchy hyprland workspace layout default scrolling` setter den fra en terminal.

Når du endrer standarden, tilbakestilles alle arbeidsområder uten vinduer til den, mens et arbeidsområde med vinduer på beholder layouten det har. Et vindu som er minimert til dokken, teller fortsatt som et vindu på arbeidsområdet det forlot.

### Flytende arbeidsområder

Et flytende arbeidsområde fungerer som et tradisjonelt skrivebord: vinduer overlapper, og du flytter og tilpasser størrelsen på dem selv. Hvert vindu får en tittellinje i fargene til temaet ditt, med knapper for å minimere, maksimere, flislegge og lukke.

![Et flytende arbeidsområde med overlappende vinduer, hvert med en tittellinje og knapper for minimering, maksimering, flislegging og lukking](images/navigation-floating-workspace.webp)

- Klikk på et vindu for å hente det fram.
- Endre størrelsen på det fra en hvilken som helst kant eller et hvilket som helst hjørne.
- Dobbeltklikk på en tittellinje for å maksimere vinduet mens topplinjen fortsatt er synlig, og igjen for å få den gamle størrelsen tilbake.
- `Super + M` minimerer også det fokuserte vinduet. Et minimert vindu venter i dokken; klikk på appen dets for å hente det tilbake.

Chrome og andre Chromium-baserte nettlesere får samme tittellinje, fordi Omarchy setter dem til å bruke systemets tittellinje. En nettleser du har byttet tilbake til sin egen ramme, hopper over tittellinjen og bruker sin egen topptekst i stedet; `Super + Alt + F` maksimerer den, og `Super + M` minimerer den.

### Dokken

Hvert arbeidsområde har en dokk, med appene du har festet, alt som kjører, og en apper-knapp som åpner et rutenett med alle apper. `Super + Alt + Space` og _Apper_ i Omarchy-menyen åpner det rutenettet også. Dokken holder seg framme mens et arbeidsområde er tomt, og når arbeidsområdet har et vindu, skjuler den seg til pekeren når kanten dens. Et vindu i fullskjerm skjuler den helt.

![Dokken vist over to flislagte vinduer, filbehandleren og Neovim](images/navigation-dock-windows.webp)

![Rutenettet for apper med et søkefelt og et ikon for hver installerte app](images/navigation-apps-grid.webp)

| Gjør dette | For å |
| --- | --- |
| Klikk på en app | Åpne den, eller hent vinduet dens fram. Klikk igjen for å bla gjennom vinduene dens |
| Midtklikk på en app | Åpne et nytt vindu |
| Høyreklikk på en app | Behold den i dokken, ta den ut, eller avslutt den |
| Dra et ikon langs dokken | Flytt det. Å dra en kjørende app inn blant de andre beholder den der |
| Dra apper-knappen mot en annen kant av skjermen | Flytt dokken dit |
| Høyreklikk på apper-knappen | Sett _Posisjon_, _Layout_, _Synlighet_ og _Bakgrunn_ |
| Høyreklikk på en app i rutenettet, eller trykk på `Delete` | Avinstaller den |

Noen få apper svarer annerledes på et klikk. Files henter bare tilbake et vindu fra arbeidsområdet du er på, og åpner ellers et nytt. Terminal og Agent starter alltid et nytt vindu til, selv om et minimert vindu kommer tilbake først. Apper du beholder i dokken, er nedtonet mens de ikke kjører.

Menyen til apper-knappen, _Utseende_ i Omarchy-menyen og kommandoer i en terminal endrer alle de samme innstillingene:

| Innstilling | Hva den gjør | I Omarchy-menyen | Fra en terminal |
| --- | --- | --- | --- |
| _Posisjon_ | Velger kanten av skjermen dokken ligger på | _Utseende > Dokk > Posisjon_ | `omarchy dock position left` |
| _Layout_ | Setter [standardlayouten](#the-default-layout) | _Utseende > Layout for arbeidsområde_ | `omarchy hyprland workspace layout default scrolling` |
| _Synlighet_ | Holder dokken alltid på, lar den første appen skjule den, eller holder den alltid skjult | _Utseende > Dokk > Synlighet_ | `omarchy dock visibility always` |
| _Bakgrunn_ | Holder ikonene _Glassy_ eller _Clear_ alltid | _Utseende > Dokk > Bakgrunn_ | `omarchy dock background glassy` |

Med mindre du setter en bakgrunn, står ikonene nakne på et tomt arbeidsområde, og på en glassaktig hylle som gjør alt bak dem uskarpt når arbeidsområdet har et vindu.

For å slå av dokken bruker du _Utseende > Dokk > Synlighet > Deaktiver_ eller `omarchy dock visibility off`.

### Skrivebordsikoner

Skrivebordet er nakent som det kommer. _Utseende > Skrivebordsikoner_ plasserer ikoner ned langs venstre eller høyre side av det, for datamaskinen din, hjemmemappen, dokumenter, disk, nettverk, nettleser, terminal, innstillinger og papirkurv. Dobbeltklikk på ett for å åpne det.

For å bare ha noen av dem navngir du dem du vil ha, i rekkefølge:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Gruppering av vinduer

En gruppe er flere vinduer som deler én flis, som faner. Du grupperer vinduer med `Super + G`. Når du er i en gruppe, tilhører alle vinduer du starter mens den er aktiv, gruppen. Du kan flytte mellom disse grupperte vinduene med `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` for å gå direkte til grupperte vinduer i rekkefølge.

Du kan flytte et vindu ut av grupperingen med `Super + Alt + G`, eller oppløse hele gruppen ved å trykke på `Super + G` igjen. Til slutt kan du flytte vinduer utenfor gruppen inn i den med `Super + Alt + Arrows`.

### Å sprette ut vinduer

Du kan sprette et vindu ut av arbeidsområdeplassen dets med `Super + O`. Det fester det som et flytende vindu som følger deg til uansett hvilket arbeidsområde du går til. Flott for videospillere og lignende.

![Aktivitetsmonitoren spratt ut og flyter over to flislagte vinduer](images/navigation-popped-window.webp)

### Scratchpad-arbeidsområde

Det finnes et spesielt scratchpad-arbeidsområde i full størrelse som legger seg over arbeidsområdet du er på akkurat nå. Du får tilgang til det som er på det, med `Super + S`, og du plasserer vinduer der med `Super + Alt + S`.

Det fungerer godt for kontroller eller en terminal du vil samhandle raskt med uten å forlate det gjeldende arbeidsområdet.

### Quake-konsoll

Til slutt finnes det en Quake-konsoll i halv høyde som faller ned over arbeidsområdet du er på akkurat nå. Slå den av og på med `Super + the key above Tab` (grave på US-layouter), og plasser et vindu der med `Super + Shift + the key above Tab`.

Første gang den åpner, starter den en terminal. Hvis du heller vil ha standard [agent](32-ai.md) din der, velger du den under _Oppsett > Tastatur > Qconsole_. Maskiner som ble installert før denne innstillingen fantes, blir værende på agenten til du endrer det.

Mens konsollen inneholder ett enkelt vindu, faller den ned som et sentrert panel i stedet for å strekke seg over skjermen. Legg en app til på den, så går den tilbake til full bredde, slik at de to har plass til å ligge side ved side.

For å flytte et vindu bort fra enten scratchpad-en eller konsollen sender du det direkte til et annet arbeidsområde med noe sånt som `Super + Shift + 1`.

### Det tar litt tid å venne seg til!

Det tar litt tid å venne seg til å navigere på skrivebordet sånn, men når du først gjør det, blir det vanskelig å gå tilbake til en tradisjonell musedrevet skrivebordsopplevelse!
