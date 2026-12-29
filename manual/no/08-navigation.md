# Vinduer og arbeidsområder

Omarchy er et flisleggende skrivebord: vinduer ordner seg selv for å fylle skjermen i stedet for å overlappe, og du flytter mellom dem, og mellom arbeidsområder (virtuelle skrivebord), fra tastaturet. Alt i Omarchy skjer via tastaturet. _ALT!_

Når systemet starter første gang, får du et tomt arbeidsområde med topplinja og dokken, og du kan klikke på en app i dokken eller Omarchy-logoen i topplinja. Men den raske måten er å trykke `Super + Space` for å vise Omarchy-menyen, og herfra kan du gjøre nesten alt.

![Et tomt arbeidsområde med topplinja over og dokken med festede apper under](images/navigation-dock.webp)

Men Omarchy-menyen er ikke engang ment å være hovedmåten å betjene systemet på mesteparten av tiden. Du kan bli raskere enn det! Alle de viktigste appene er bundet direkte til egne hurtigtaster. Du starter terminalen med `Super + Return` og en nettleser med `Super + Shift + Return`. Prøv å gjøre det ene etter det andre, så ser du magien med Hyprlands flislegging i aksjon:

![En nettleser og en terminal flislagt side ved side](images/navigation-browser-terminal.webp)

Du kan deretter trykke `Super + J` for å stable dem oppå hverandre i stedet for side ved side:

![Nettleseren stablet oppå terminalen](images/navigation-stacked.webp)

Trykk `Super + J` igjen for å sette dem tilbake side ved side. Prøv deretter `Super + Shift + Arrow Right` mens du er i nettleseren, for å bytte om på vinduene.

Prøv nå `Super + Shift + T` for å starte Activity Monitor. Den vises som et flytende vindu, med en tittellinje du kan dra den etter og knapper for å minimere, maksimere, flislegge og lukke den. Hvert flytende vindu får en, uansett hvor det er. Du kan flislegge den med flisleggeknappen eller `Super + T` (og trykke det igjen for å gjøre den flytende igjen, siden et flislagt vindu ikke har noen tittellinje). Trykk nå `Super + Shift + F` for å åpne filbehandleren. Da får du et pent firveis oppsett:

![Fire flislagte vinduer: nettleser, terminal, aktivitetsmonitor og filbehandler](images/navigation-fourway-tiling.webp)

### Å flytte seg rundt

Dette er hurtigtastene du kommer til å bruke hele dagen. Hele lista finner du i [hurtigtaster](10-hotkeys.md), og `Super + K` viser den på skjermen.

| Hurtigtast | Funksjon |
| --- | --- |
| `Super + Arrow` | Flytt fokus til vinduet i den retningen. Markøren flytter seg til midten av det, og ved kanten av en skjerm fortsetter fokuset videre til skjermen på den siden |
| `Super + Shift + Arrow` | Bytt vinduet med det i den retningen |
| `Super + 2` | Gå til det andre arbeidsområdet |
| `Super + Shift + 2` | Flytt det fokuserte vinduet til det andre arbeidsområdet (`Super + Shift + 1` flytter det tilbake) |
| `Super + Shift + Alt + 2` | Flytt det fokuserte vinduet til det andre arbeidsområdet uten å bytte til det |
| `Super + W` eller `Super + Q` | Lukk vinduet |
| `Ctrl + Alt + Delete` | Lukk alle vinduer |
| `Super + F` | Fullskjerm |
| `Super + Alt + F` | Full bredde, med topplinja beholdt |
| `Super + Ctrl + F` | Fullskjerm inne i vinduet (bra for YouTube!) |

Hvis du holder nede `Super` og bruker musa til å klikke på et vindu, kan du ordne om hvor det sitter. Hvis du holder `Super` og bruker høyre museknapp, kan du fritt endre størrelsen på vinduet.

### Mer enn én skjerm

Med mer enn én skjerm har hver skjerm sine egne arbeidsområder 1 til 10, og topplinja på hver skjerm viser dens egne arbeidsområder og det den viser.

- `Super + 2` går til det andre arbeidsområdet på skjermen du er på.
- `Super + Tab` blar gjennom arbeidsområdene på skjermen du er på.
- `Super + Shift + Ctrl + Arrows` flytter vinduet du er på, til skjermen i den retningen, til arbeidsområdet den viser.
- `Super + Shift + Alt + Arrows` flytter arbeidsområdet du er på, over til skjermen i den retningen, der det får samme nummer hvis det er ledig.

En skjerm beholder arbeidsområdene sine når du kobler den fra: de slutter seg til en annen skjerms, nummerert etter dem den allerede har, og går tilbake til de gamle numrene sine når skjermen kommer tilbake.

### Dwindle kontra rullende oppsett

Standardoppsettet i Omarchy heter dwindle. Det holder alle vinduene du åpner på ett enkelt arbeidsområde synlige til enhver tid, selv om det må krympe dem ned.

![Dwindle-oppsettet med tre vinduer som deler ett arbeidsområde](images/navigation-dwindle-layout.webp)

Men du kan også velge å gjøre et arbeidsområde til det rullende oppsettet, der vinduer stilles opp side ved side, bortenfor den synlige kanten av skjermen. Eller du kan gjøre det flytende, der vinduer overlapper fritt og du plasserer dem selv.

![Det rullende oppsettet med to vinduer i full høyde og et varsel om at oppsettet for arbeidsområdet er satt til rullende](images/navigation-scrolling-layout.webp)

Å trykke `Super + L` gjør ett enkelt arbeidsområde flytende, å trykke det igjen gjør det rullende, og et tredje trykk setter det tilbake til dwindle. `Super + Alt + L` går gjennom dem den andre veien.

Topplinja markerer arbeidsområdet du er på, med oppsettet dets: en firkant for dwindle, en trekant for flytende og en sirkel for rullende. Å klikke på det merket blar også gjennom oppsettene, og det gjør også skjermtasten på bærbare som har en.

Valget gjelder per arbeidsområde, og det blir værende. Så du kan beholde arbeidsområde 1 på dwindle for surfing og arbeidsområde 2 på rullende for kode, og de kommer tilbake sånn etter en omstart.

Et vindu som flyter uansett (ett du har spratt ut med `Super + T`, eller en app som alltid åpnes flytende) fortsetter å flyte når arbeidsområdet går tilbake til flislegging.

### Standardoppsettet

Nye arbeidsområder, og alle du ikke har gitt et eget oppsett med `Super + L`, bruker standardoppsettet. Velg det under _Utseende > Oppsett for arbeidsområde_: Flislegging, Flytende eller Rullende. `omarchy hyprland workspace layout default scrolling` setter det fra en terminal.

Å endre standarden tilbakestiller alle arbeidsområder uten vinduer til den, mens ett med vinduer på beholder oppsettet det har. Et vindu som er minimert til dokken, teller fortsatt som et vindu på arbeidsområdet det forlot.

### Flytende arbeidsområder

Et flytende arbeidsområde fungerer som et tradisjonelt skrivebord: vinduer overlapper, og du flytter og tilpasser størrelsen på dem selv. Hvert vindu får en tittellinje i fargene til temaet ditt, med knapper for å minimere, maksimere, flislegge og lukke.

![Et flytende arbeidsområde med overlappende vinduer, hvert med en tittellinje og knapper for å minimere, maksimere, flislegge og lukke](images/navigation-floating-workspace.webp)

- Klikk på et vindu for å bringe det fram.
- Endre størrelsen på det fra en hvilken som helst kant eller et hvilket som helst hjørne.
- Dobbeltklikk på en tittellinje for å maksimere vinduet mens topplinja fortsatt vises, og igjen for å få den gamle størrelsen tilbake.
- `Super + M` minimerer det fokuserte vinduet også. Et minimert vindu venter i dokken; klikk på appen dens for å hente det tilbake.

Chrome og andre Chromium-baserte nettlesere får samme tittellinje, fordi Omarchy setter dem til å bruke systemets tittellinje. En nettleser du har byttet tilbake til sin egen ramme, hopper over tittellinja og bruker sin egen topptekst i stedet; `Super + Alt + F` maksimerer den, og `Super + M` minimerer den.

### Dokken

Hvert arbeidsområde har en dokk, med appene du har festet, alt som kjører, og en apper-knapp som åpner et rutenett med hver eneste app. `Super + Alt + Space` og _Apper_ i Omarchy-menyen åpner det rutenettet også. Dokken holder seg ute mens et arbeidsområde er tomt, og så snart arbeidsområdet har et vindu, skjuler den seg til pekeren når kanten dens. Et fullskjermsvindu skjuler den helt.

![Dokken vist over to flislagte vinduer, filbehandleren og Neovim](images/navigation-dock-windows.webp)

![Apper-rutenettet med et søkefelt og et ikon for hver installerte app](images/navigation-apps-grid.webp)

| Gjør dette | For å |
| --- | --- |
| Klikk på en app | Åpne den, eller bring vinduet dens fram. Klikk igjen for å bla gjennom vinduene dens |
| Midtklikk på en app | Åpne et nytt vindu |
| Høyreklikk på en app | Beholde den i dokken, ta den ut, eller avslutte den |
| Dra et ikon langs dokken | Flytte det. Å dra en kjørende app inn blant de andre beholder den der |
| Dra apper-knappen mot en annen kant av skjermen | Flytte dokken dit |
| Høyreklikk på apper-knappen | Sette _Posisjon_, _Oppsett_, _Synlighet_ og _Bakgrunn_ |
| Høyreklikk på en app i rutenettet, eller trykk `Delete` | Avinstallere den |

Noen få apper svarer annerledes på et klikk. Files henter bare tilbake et vindu fra arbeidsområdet du er på, og åpner ellers et nytt. Terminal og Agent starter alltid et nytt vindu til, men et minimert vindu kommer tilbake først. Apper du beholder i dokken, er falmet mens de ikke kjører.

Apper-knappens meny, _Utseende_ i Omarchy-menyen og kommandoer i en terminal endrer alle de samme innstillingene:

| Innstilling | Hva den gjør | I Omarchy-menyen | Fra en terminal |
| --- | --- | --- | --- |
| _Posisjon_ | Velger hvilken kant av skjermen dokken sitter på | _Utseende > Dokk > Posisjon_ | `omarchy dock position left` |
| _Oppsett_ | Setter [standardoppsettet](#the-default-layout) | _Utseende > Oppsett for arbeidsområde_ | `omarchy hyprland workspace layout default scrolling` |
| _Synlighet_ | Holder dokken alltid på, lar den første appen skjule den, eller holder den alltid skjult | _Utseende > Dokk > Synlighet_ | `omarchy dock visibility always` |
| _Bakgrunn_ | Holder ikonene alltid _Glassy_ eller _Clear_ | _Utseende > Dokk > Bakgrunn_ | `omarchy dock background glassy` |

Med mindre du setter en bakgrunn, står ikonene bare på et tomt arbeidsområde, og på en glassaktig hylle som gjør det som er bak dem uskarpt, så snart arbeidsområdet har et vindu.

For å slå dokken av bruker du _Utseende > Dokk > Synlighet > Deaktiver_ eller `omarchy dock visibility off`. Den kommer da bare ut mens et vindu er minimert, så du kan hente det vinduet tilbake, med mindre linja har en [vindusliste eller menylinje](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Skrivebordsikoner

Skrivebordet er bart som det kommer. _Utseende > Skrivebordsikoner_ legger ikoner ned langs venstre eller høyre side av det, for datamaskinen din, hjemmemappa, dokumenter, disk, nettverk, nettleser, terminal, innstillinger og søppel. Dobbeltklikk på ett for å åpne det.

For å bare ha noen av dem navngir du dem du vil ha, i rekkefølge:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Å gruppere vinduer

En gruppe er flere vinduer som deler én flis, som faner. Du grupperer vinduer med `Super + G`. Når du er i en gruppe, vil hvert vindu du starter mens den er aktiv, tilhøre gruppa. Du kan flytte mellom disse grupperte vinduene med `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` for å gå direkte til grupperte vinduer i rekkefølge.

Du kan flytte et vindu ut av gruppa med `Super + Alt + G` eller demontere hele gruppa ved å trykke `Super + G` igjen. Til slutt kan du flytte vinduer utenfor gruppa inn i den med `Super + Alt + Arrows`.

### Å sprette ut vinduer

Du kan sprette et vindu ut av tildelinga arbeidsområdet har gitt det, med `Super + O`. Det fester det som et flytende vindu som følger deg til et hvilket som helst arbeidsområde du går til. Flott for videospillere og lignende.

![Aktivitetsmonitoren spratt ut og flytende over to flislagte vinduer](images/navigation-popped-window.webp)

### Scratchpad-arbeidsområde

Det finnes et eget scratchpad-arbeidsområde i full størrelse som legger seg over arbeidsområdet du er på akkurat nå. Du får tilgang til det som er på det, med `Super + S`, og du plasserer vinduer der med `Super + Alt + S`.

Det fungerer bra for kontroller eller en terminal du vil samhandle raskt med uten å forlate det nåværende arbeidsområdet.

### Quake-konsoll

Til slutt finnes det en Quake-konsoll i halv høyde som faller ned over arbeidsområdet du er på akkurat nå. Slå den av og på med `Super + the key above Tab` (grave på amerikanske oppsett), og plasser et vindu der med `Super + Shift + the key above Tab`.

Første gangen den åpnes, starter den en terminal. Hvis du heller vil ha standard-[agent](32-ai.md)en din der, velger du den under _Oppsett > Tastatur > Qconsole_. Maskiner som ble installert før denne innstillinga fantes, blir værende på agenten til du endrer den.

Mens konsollen holder ett enkelt vindu, faller den ned som et sentrert panel i stedet for å strekke seg over skjermen. Legg en app til på den, så går den tilbake til full bredde, så de to har plass til å sitte side ved side.

For å flytte et vindu bort fra enten scratchpaden eller konsollen sender du det direkte til et annet arbeidsområde med noe sånt som `Super + Shift + 1`.

### Det tar litt tid å venne seg til!

Det tar litt tid å venne seg til å navigere skrivebordet ditt på denne måten, men når du først gjør det, blir det vanskelig å gå tilbake til en tradisjonell musdrevet skrivebordsopplevelse!
