# Vinduer og arbeidsområder

Omarchy er et flislagt skrivebord: vinduer ordner seg selv for å fylle skjermen i stedet for å overlappe, og du flytter deg mellom dem, og mellom arbeidsområder (virtuelle skrivebord), fra tastaturet. Alt i Omarchy skjer via tastaturet. _ALT!_

Når systemet starter første gang, får du et tomt arbeidsområde med topplinjen og dokken, og du kan klikke på en app i dokken eller Omarchy-logoen i topplinjen. Men den raske måten er å trykke `Super + Space` for å vise Omarchy-menyen, og herfra kan du gjøre nesten alt.

![Et tomt arbeidsområde med topplinjen øverst og dokken med festede apper nederst](images/navigation-dock.webp)

Men Omarchy-menyen er ikke engang ment å være hovedmåten å betjene systemet på mesteparten av tiden. Du kan bli raskere enn det! Alle de viktigste appene er bundet direkte til egne hurtigtaster. Du starter terminalen med `Super + Return` og en nettleser med `Super + Shift + Return`. Prøv å gjøre det ene etter det andre, og du vil se magien i Hyprlands flislegging i aksjon:

![En nettleser og en terminal flislagt side ved side](images/navigation-browser-terminal.webp)

Du kan deretter trykke `Super + J` for å stable dem oppå hverandre i stedet for side ved side:

![Nettleseren stablet oppå terminalen](images/navigation-stacked.webp)

Trykk `Super + J` igjen for å få dem tilbake til side-ved-side-posisjonene deres. Prøv deretter `Super + Shift + Arrow Right` mens du er i nettleseren for å bytte vinduene.

Prøv nå `Super + Shift + T` for å starte Activity Monitor. Den vil vises som et flytende vindu, med en tittellinje å dra den etter og knapper for å minimere, maksimere, flislegge og lukke den. Hvert flytende vindu får en, uansett hvor det er. Du kan flislegge den ved hjelp av flisleggingsknappen eller `Super + T` (og trykke det igjen for å gjøre den flytende igjen, siden et flislagt vindu ikke har noen tittellinje). Trykk nå `Super + Shift + F` for å åpne filbehandleren. Du vil ha et pent firveis oppsett:

![Fire flislagte vinduer: nettleser, terminal, aktivitetsmonitor og filbehandler](images/navigation-fourway-tiling.webp)

### Å flytte seg rundt

Dette er hurtigtastene du vil bruke hele dagen. Den fullstendige listen finnes i [hurtigtaster](10-hotkeys.md), og `Super + K` viser den på skjermen.

| Hurtigtast | Funksjon |
| --- | --- |
| `Super + Arrow` | Flytt fokus til vinduet i den retningen. Markøren flytter seg til midten av det, og ved kanten av en skjerm fortsetter fokus til skjermen på den siden |
| `Super + Shift + Arrow` | Bytt vinduet med det i den retningen |
| `Super + 2` | Gå til det andre arbeidsområdet |
| `Super + Shift + 2` | Flytt det fokuserte vinduet til det andre arbeidsområdet (`Super + Shift + 1` flytter det tilbake) |
| `Super + Shift + Alt + 2` | Flytt det fokuserte vinduet til det andre arbeidsområdet uten å bytte til det |
| `Super + W` eller `Super + Q` | Lukk vinduet |
| `Ctrl + Alt + Delete` | Lukk alle vinduer |
| `Super + F` | Fullskjerm |
| `Super + Alt + F` | Full bredde, med topplinjen beholdt |
| `Super + Ctrl + F` | Fullskjerm inne i vinduet (bra for YouTube!) |

Hvis du holder nede `Super` og bruker musen til å klikke på et vindu, vil du kunne omorganisere hvor det sitter. Hvis du holder `Super` og bruker høyre museknapp, kan du fritt endre størrelsen på vinduet.

### Mer enn én skjerm

Med mer enn én skjerm har hver skjerm arbeidsområdene 1 til 10 for seg selv, og topplinjen på hver skjerm viser sine egne arbeidsområder og det den viser.

- `Super + 2` går til det andre arbeidsområdet på skjermen du er på.
- `Super + Tab` blar gjennom arbeidsområdene på skjermen du er på.
- `Super + Shift + Ctrl + Arrows` flytter vinduet du er på til skjermen i den retningen, til arbeidsområdet den viser.
- `Super + Shift + Alt + Arrows` flytter arbeidsområdet du er på over til skjermen i den retningen, der det får samme nummer hvis det er ledig.

En skjerm beholder arbeidsområdene sine når du kobler den fra: de slutter seg til en annen skjerms, nummerert etter dem den allerede har, og går tilbake til sine gamle numre når skjermen kommer tilbake.

### Dwindle vs rullelayout

Omarchys standardlayout heter dwindle. Den holder alle vinduene du åpner på ett enkelt arbeidsområde synlige til enhver tid, selv om den må krympe dem ned.

![Dwindle-layouten med tre vinduer som deler ett arbeidsområde](images/navigation-dwindle-layout.webp)

Men du kan også velge å gjøre et arbeidsområde til rullelayouten der vinduer stilles opp side ved side, forbi den synlige kanten av skjermen. Eller du kan gjøre den flytende, der vinduer overlapper fritt og du plasserer dem selv.

![Rullelayouten med to vinduer i full høyde og et varsel om at arbeidsområdets layout er satt til rulling](images/navigation-scrolling-layout.webp)

Å trykke `Super + L` gjør et enkelt arbeidsområde flytende, å trykke det igjen gjør det til rullende, og et tredje trykk får det tilbake til dwindle. `Super + Alt + L` går gjennom dem den andre veien.

Topplinjen markerer arbeidsområdet du er på med layouten dens: en firkant for dwindle, en trekant for flytende og en sirkel for rulling. Å klikke på det merket blar også gjennom layouten, og det gjør også skjermtasten på bærbare datamaskiner som har en.

Valget gjelder per arbeidsområde, og det blir sittende. Så du kan beholde arbeidsområde 1 på dwindle for surfing og arbeidsområde 2 på rulling for kode, og de vil komme tilbake slik etter en omstart.

Et vindu som flyter uansett (ett du hoppet ut med `Super + T`, eller en app som alltid åpner flytende) fortsetter å flyte når arbeidsområdet går tilbake til flislegging.

### Standardlayouten

Nye arbeidsområder, og alle du ikke har gitt en egen layout med `Super + L`, bruker standardlayouten. Velg den under _Appearance > Workspace Layout_: Tiling, Floating eller Scrolling. `omarchy hyprland workspace layout default scrolling` setter den fra en terminal.

Å endre standarden tilbakestiller hvert arbeidsområde uten vinduer til den, mens ett med vinduer på seg beholder layouten det har. Et vindu minimert til dokken teller fortsatt som et vindu på arbeidsområdet det forlot.

### Flytende arbeidsområder

Et flytende arbeidsområde fungerer som et tradisjonelt skrivebord: vinduer overlapper, og du flytter og tilpasser størrelsen på dem selv. Hvert vindu får en tittellinje i temaets farger, med knapper for å minimere, maksimere, flislegge og lukke.

![Et flytende arbeidsområde med overlappende vinduer, hvert med en tittellinje og knapper for å minimere, maksimere, flislegge og lukke](images/navigation-floating-workspace.webp)

- Klikk på et vindu for å bringe det fremst.
- Endre størrelsen på det fra en hvilken som helst kant eller et hjørne.
- Dobbeltklikk på en tittellinje for å maksimere vinduet mens topplinjen fortsatt er synlig, og igjen for å få den gamle størrelsen tilbake.
- `Super + M` minimerer også det fokuserte vinduet. Et minimert vindu venter i dokken; klikk på appen dens for å bringe det tilbake.

Chrome og andre Chromium-baserte nettlesere får den samme tittellinjen, fordi Omarchy setter dem til å bruke systemets tittellinje. En nettleser du har byttet tilbake til sin egen ramme hopper over tittellinjen og bruker sin egen topptekst i stedet; `Super + Alt + F` maksimerer den, og `Super + M` minimerer den.

### Dokken

Hvert arbeidsområde har en dokk, med de festede appene dine, alt som kjører, og en apper-knapp som åpner et rutenett med hver app. `Super + Alt + Space` og _Apps_ i Omarchy-menyen åpner også det rutenettet. Dokken holder seg unna mens et arbeidsområde er tomt, og når arbeidsområdet har et vindu, skjuler den seg til pekeren når kanten dens. Et fullskjermvindu skjuler den helt.

![Dokken vist over to flislagte vinduer, filbehandleren og Neovim](images/navigation-dock-windows.webp)

![Apper-rutenettet med et søkefelt og et ikon for hver installerte app](images/navigation-apps-grid.webp)

| Gjør dette | For å |
| --- | --- |
| Klikk på en app | Åpne den, eller bring vinduet dens fremst. Klikk igjen for å bla gjennom vinduene dens |
| Mellomklikk på en app | Åpne et nytt vindu |
| Høyreklikk på en app | Beholde den i dokken, ta den ut eller avslutte den |
| Dra et ikon langs dokken | Flytte det. Å dra en kjørende app inn blant de andre beholder den der |
| Dra apper-knappen mot en annen kant av skjermen | Flytte dokken dit |
| Høyreklikk på apper-knappen | Sette _Position_, _Layout_, _Visibility_ og _Background_ |
| Høyreklikk på en app på rutenettet, eller trykk `Delete` | Avinstallere den |

Et par apper svarer på et klikk annerledes. Files bringer bare tilbake et vindu fra arbeidsområdet du er på og åpner ellers et nytt. Terminal og Agent starter alltid et nytt vindu, selv om et minimert vindu kommer tilbake først. Apper du beholder i dokken, er falmet mens de ikke kjører.

Apper-knappens meny, _Appearance_ i Omarchy-menyen og kommandoer i en terminal endrer alle de samme innstillingene:

| Innstilling | Hva den gjør | I Omarchy-menyen | Fra en terminal |
| --- | --- | --- | --- |
| _Position_ | Velger kanten av skjermen dokken sitter på | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Setter [standardlayouten](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Holder dokken alltid på, lar den første appen skjule den, eller holder den alltid skjult | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Holder ikonene _Glassy_ eller _Clear_ alltid | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Med mindre du setter en bakgrunn, står ikonene bare på et tomt arbeidsområde, og på en glassaktig hylle som gjør det som er bak dem, uskarpt når arbeidsområdet har et vindu.

For å slå av dokken bruker du _Appearance > Dock > Visibility > Disable_ eller `omarchy dock visibility off`.

### Skrivebordsikoner

Skrivebordet er bart som det kommer. _Appearance > Desktop Icons_ setter ikoner ned langs venstre eller høyre side av det, for datamaskinen din, hjemmemappen, dokumenter, disk, nettverk, nettleser, terminal, innstillinger og papirkurv. Dobbeltklikk på ett for å åpne det.

For å ha bare noen av dem navngir du dem du vil ha, i rekkefølge:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Gruppering av vinduer

En gruppe er flere vinduer som deler én flis, som faner. Du grupperer vinduer ved hjelp av `Super + G`. Når du er i en gruppe, vil hvert vindu du starter mens den er aktiv, tilhøre gruppen. Du kan flytte mellom disse grupperte vinduene ved hjelp av `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` for å gå direkte til grupperte vinduer i rekkefølge.

Du kan flytte et vindu ut av grupperingen med `Super + Alt + G` eller demontere hele gruppen ved å trykke `Super + G` igjen. Til slutt kan du flytte vinduer utenfor gruppen inn i den med `Super + Alt + Arrows`.

### Å sprette ut vinduer

Du kan sprette et vindu ut av arbeidsområdetildelingen sin med `Super + O`. Det vil feste det som et flytende vindu som følger deg på hvilket arbeidsområde du enn går til. Flott for videospillere og lignende.

![Aktivitetsmonitoren sprettet ut og flytende over to flislagte vinduer](images/navigation-popped-window.webp)

### Scratchpad-arbeidsområde

Det finnes et spesielt scratchpad-arbeidsområde i full størrelse som legger seg over arbeidsområdet du er på. Du får tilgang til det som er på det, med `Super + S`, og du plasserer vinduer der med `Super + Alt + S`.

Det fungerer bra for kontroller eller en terminal du vil samhandle raskt med uten å forlate det gjeldende arbeidsområdet.

### Quake-konsoll

Til slutt finnes det en Quake-konsoll i halv høyde som faller ned over arbeidsområdet du er på. Slå den av og på med `Super + the key above Tab` (grav på amerikanske layouter), og plasser et vindu der ved hjelp av `Super + Shift + the key above Tab`.

Første gang den åpner, starter den standard-[agenten](32-ai.md) din, eller ber deg velge en hvis du ikke har valgt en ennå. Mens konsollen inneholder et enkelt vindu, faller den ned som et sentrert panel i stedet for å strekke seg over skjermen. Sett en annen app på den, og den går tilbake til full bredde, slik at de to har plass til å sitte side ved side.

For å flytte et vindu av enten scratchpaden eller konsollen sender du det direkte til et annet arbeidsområde med noe sånt som `Super + Shift + 1`.

### Det tar litt tid å venne seg til!

Det tar litt tid å venne seg til å navigere skrivebordet ditt på denne måten, men når du gjør det, vil det være vanskelig å gå tilbake til en tradisjonell musdrevet skrivebordsopplevelse!
