# Vinduer og arbejdsområder

Omarchy er et tiling-skrivebord: vinduer arrangerer sig selv, så de fylder skærmen, i stedet for at overlappe, og du bevæger dig mellem dem, og mellem arbejdsområder (virtuelle skriveborde), fra tastaturet. Alt i Omarchy foregår via tastaturet. _ALT!_

Den hurtigste måde at lære det på er at lade Omi vise dig det: vælg _Learn > Tour with Omi_ i Omarchy-menuen, eller klik på den notifikation, du får ved en ny installation. Hun åbner et par apps, flytter dem rundt og lader dig derefter selv prøve genvejstasterne. Det tager et par minutter, slår din lyd til, hvis den er slået fra, og stopper med `Super + D`.

Når systemet starter første gang, får du et tomt arbejdsområde med topbaren og docken, og du kan klikke på en app i docken eller på Omarchy-logoet i topbaren. Men den hurtige måde er at trykke på `Super + Space` for at vise Omarchy-menuen, og herfra kan du gøre stort set alting.

![Et tomt arbejdsområde med topbaren øverst og docken med fastgjorte apps nederst](images/navigation-dock.webp)

Men Omarchy-menuen er ikke engang tænkt som den primære måde at betjene systemet på det meste af tiden. Du kan blive hurtigere end det! Alle de vigtigste apps er bundet direkte til individuelle genvejstaster. Du starter terminalen med `Super + Return` og en browser med `Super + Shift + Return`. Prøv at gøre det ene efter det andet, og du vil se magien ved Hyprlands tiling i aktion:

![En browser og en terminal side om side som fliser](images/navigation-browser-terminal.webp)

Derefter kan du trykke på `Super + J` for at stable dem oven på hinanden i stedet for side om side:

![Browseren stablet oven på terminalen](images/navigation-stacked.webp)

Tryk på `Super + J` igen for at føre dem tilbage til deres positioner side om side. Prøv derefter `Super + Shift + Arrow Right`, mens du er i browseren, for at bytte vinduerne.

Prøv nu `Super + Shift + T` for at starte Activity Monitor. Den vises som et flydende vindue med en titellinje, du kan trække i, og knapper til at minimere, maksimere, lægge den som flise og lukke den. Hvert flydende vindue får en, uanset hvor det er. Du kan lægge den som flise ved hjælp af dens fliseknap eller `Super + T` (og trykke på den igen for at gøre den flydende igen, da et vindue lagt som flise ikke har nogen titellinje). Tryk nu på `Super + Shift + F` for at åbne filhåndteringen. Du får en pæn opsætning med fire felter:

![Fire vinduer lagt som fliser: browser, terminal, aktivitetsmonitor og filhåndtering](images/navigation-fourway-tiling.webp)

### At bevæge sig rundt

Det er de genvejstaster, du kommer til at bruge hele dagen. Den fulde liste findes i [genvejstaster](10-hotkeys.md), og `Super + K` viser den på skærmen.

| Genvejstast | Funktion |
| --- | --- |
| `Super + Arrow` | Flyt fokus til vinduet i den retning. Markøren flytter til midten af det, og ved kanten af en skærm fortsætter fokus til monitoren i den side |
| `Super + Shift + Arrow` | Byt vinduet ud med vinduet i den retning |
| `Super + 2` | Gå til det andet arbejdsområde |
| `Super + Shift + 2` | Flyt det fokuserede vindue til det andet arbejdsområde (`Super + Shift + 1` flytter det tilbage) |
| `Super + Shift + Alt + 2` | Flyt det fokuserede vindue til det andet arbejdsområde uden at skifte til det |
| `Super + W` eller `Super + Q` | Luk vinduet |
| `Ctrl + Alt + Delete` | Luk alle vinduer |
| `Super + F` | Fuld skærm |
| `Super + Alt + F` | Fuld bredde, mens topbaren bevares |
| `Super + Ctrl + F` | Fuld skærm i vinduet (godt til YouTube!) |

Hvis du holder `Super` nede og bruger musen til at klikke på et vindue, kan du omarrangere, hvor det sidder. Hvis du holder `Super` nede og bruger højre museknap, kan du frit ændre vinduets størrelse.

### Mere end én monitor

Med mere end én monitor har hver monitor sine egne arbejdsområder 1 til 10, og hver monitors topbar viser dens egne arbejdsområder og det, den viser.

- `Super + 2` går til det andet arbejdsområde på den monitor, du er på.
- `Super + Tab` skifter mellem arbejdsområderne på den monitor, du er på.
- `Super + Shift + Ctrl + Arrows` flytter det vindue, du er på, til monitoren i den retning, over på det arbejdsområde, den viser.
- `Super + Shift + Alt + Arrows` flytter det arbejdsområde, du er på, over til monitoren i den retning, hvor det tager det samme nummer, hvis det er ledigt.

En monitor beholder sine arbejdsområder, når du tager stikket ud: de slutter sig til en anden skærms, nummereret efter dem, den allerede har, og går tilbage til deres gamle numre, når monitoren vender tilbage.

### Dwindle- vs. rullelayout

Omarchys standardlayout hedder dwindle. Det holder alle de vinduer, du åbner på et enkelt arbejdsområde, synlige hele tiden, selv om det skal krympe dem.

![Dwindle-layoutet med tre vinduer, der deler ét arbejdsområde](images/navigation-dwindle-layout.webp)

Men du kan også vælge at gøre et arbejdsområde til rullelayoutet, hvor vinduer står på række side om side ud over displayets synlige kant. Eller du kan gøre det flydende, hvor vinduer overlapper frit, og du selv placerer dem.

![Rullelayoutet med to vinduer i fuld højde og en meddelelse om, at arbejdsområdets layout er indstillet til rullende](images/navigation-scrolling-layout.webp)

Et tryk på `Super + L` gør et enkelt arbejdsområde flydende, endnu et tryk gør det til rullende, og et tredje tryk fører det tilbage til dwindle. `Super + Alt + L` går igennem dem den anden vej.

Topbaren markerer det arbejdsområde, du er på, med dets layout: en firkant for dwindle, en trekant for flydende og en cirkel for rullende. Et klik på det mærke skifter også layout, og det gør displaytasten på bærbare computere, der har en, også.

Valget gælder pr. arbejdsområde, og det bliver hængende. Så du kan beholde arbejdsområde 1 på dwindle til browsing og arbejdsområde 2 på rullende til kode, og de kommer tilbage på den måde efter en genstart.

Et vindue, der flyder alligevel (et, du har poppet ud med `Super + T`, eller en app, der altid åbner flydende), bliver ved med at flyde, når arbejdsområdet går tilbage til tiling.

### Standardlayoutet

Nye arbejdsområder, og alle dem, du ikke har givet deres eget layout med `Super + L`, bruger standardlayoutet. Vælg det under _Appearance > Workspace Layout_: Tiling, Floating eller Scrolling. `omarchy hyprland workspace layout default scrolling` indstiller det fra en terminal.

Ændring af standarden nulstiller alle arbejdsområder uden vinduer til den, mens et med vinduer på beholder det layout, det har. Et vindue, der er minimeret til docken, tæller stadig som et vindue på det arbejdsområde, det forlod.

### Flydende arbejdsområder

Et flydende arbejdsområde fungerer som et traditionelt skrivebord: vinduer overlapper, og du flytter og tilpasser selv deres størrelse. Hvert vindue får en titellinje i dit temas farver med knapper til at minimere, maksimere, lægge som flise og lukke.

![Et flydende arbejdsområde med overlappende vinduer, hvert med en titellinje og knapper til at minimere, maksimere, lægge som flise og lukke](images/navigation-floating-workspace.webp)

- Klik på et vindue for at bringe det frem.
- Tilpas dets størrelse fra en hvilken som helst kant eller et hvilket som helst hjørne.
- Dobbeltklik på en titellinje for at maksimere vinduet, mens topbaren stadig er i syne, og igen for at få dets gamle størrelse tilbage.
- `Super + M` minimerer også det fokuserede vindue. Et minimeret vindue venter i docken; klik på dets app for at hente det tilbage.

Chrome og andre Chromium-baserede browsere får den samme titellinje, fordi Omarchy indstiller dem til at bruge systemets titellinje. En browser, du har skiftet tilbage til dens egen ramme, springer titellinjen over og bruger i stedet sin egen header; `Super + Alt + F` maksimerer den, og `Super + M` minimerer den.

### Docken

Hvert arbejdsområde har en dock med dine fastgjorte apps, alt det, der kører, og en apps-knap, der åbner et gitter med hver eneste app. `Super + Alt + Space` og _Apps_ i Omarchy-menuen åbner også det gitter. Docken bliver fremme, mens et arbejdsområde er tomt, og når arbejdsområdet har et vindue, skjuler den sig, indtil markøren når dens kant. Et vindue i fuld skærm skjuler den helt.

![Docken vist over to vinduer lagt som fliser, filhåndteringen og Neovim](images/navigation-dock-windows.webp)

![Apps-gitteret med et søgefelt og et ikon for hver installeret app](images/navigation-apps-grid.webp)

| Gør dette | For at |
| --- | --- |
| Klik på en app | Åbn den, eller bring dens vindue frem. Klik igen for at skifte mellem dens vinduer |
| Mellemklik på en app | Åbn et nyt vindue |
| Højreklik på en app | Behold den i docken, tag den ud, eller afslut den |
| Træk et ikon langs docken | Flyt det. Hvis du trækker en kørende app ind blandt de andre, bliver den der |
| Træk apps-knappen mod en anden kant af skærmen | Flyt docken derhen |
| Højreklik på apps-knappen | Indstil _Position_, _Layout_, _Visibility_ og _Background_ |
| Højreklik på en app i gitteret, eller tryk på `Delete` | Afinstaller den |

Et par apps reagerer anderledes på et klik. Files henter kun et vindue tilbage fra det arbejdsområde, du er på, og åbner ellers et nyt. Terminal og Agent starter altid et andet vindue, selv om et minimeret vindue kommer tilbage først. Apps, du beholder i docken, er nedtonede, mens de ikke kører.

Apps-knappens menu, _Appearance_ i Omarchy-menuen og kommandoer i en terminal ændrer alle de samme indstillinger:

| Indstilling | Hvad den gør | I Omarchy-menuen | Fra en terminal |
| --- | --- | --- | --- |
| _Position_ | Vælger den kant af skærmen, docken sidder på | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Indstiller [standardlayoutet](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Holder docken altid tændt, lader den første app skjule den, eller holder den altid skjult | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Holder ikonerne som _Glassy_ eller _Clear_ hele tiden | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Medmindre du indstiller en baggrund, står ikonerne bare på et tomt arbejdsområde og på en glasagtig hylde, der slører det, der er bag dem, når arbejdsområdet har et vindue.

For at slå docken fra skal du bruge _Appearance > Dock > Visibility > Disable_ eller `omarchy dock visibility off`. Den kommer derefter kun frem, mens et vindue er minimeret, så du kan få det vindue tilbage, medmindre baren har en [vinduesliste eller menulinje](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Skrivebordsikoner

Skrivebordet er bart, som det kommer. _Appearance > Desktop Icons_ placerer ikoner ned langs venstre eller højre side af det til din computer, hjemmemappe, dokumenter, disk, netværk, browser, terminal, indstillinger og papirkurv. Dobbeltklik på et for at åbne det.

For kun at have nogle af dem skal du navngive dem, du vil have, i rækkefølge:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Gruppering af vinduer

En gruppe er flere vinduer, der deler én flise, ligesom faner. Du grupperer vinduer ved hjælp af `Super + G`. Når du er i en gruppe, vil hvert vindue, du starter, mens den er aktiv, tilhøre gruppen. Du kan bevæge dig mellem disse grupperede vinduer ved hjælp af `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` for at gå direkte til de grupperede vinduer i rækkefølge.

Du kan flytte et vindue ud af grupperingen med `Super + Alt + G` eller opløse hele gruppen ved at trykke på `Super + G` igen. Endelig kan du flytte vinduer uden for gruppen ind i den med `Super + Alt + Arrows`.

### At poppe vinduer ud

Du kan poppe et vindue ud af dets tildeling til arbejdsområdet med `Super + O`. Det fastgør det som et flydende vindue, der følger dig til det arbejdsområde, du går til. Perfekt til videoafspillere og lignende.

![Aktivitetsmonitoren poppet ud og flydende over to vinduer lagt som fliser](images/navigation-popped-window.webp)

### Scratchpad-arbejdsområde

Der er et særligt scratchpad-arbejdsområde i fuld størrelse, der lægger sig over det arbejdsområde, du er på i øjeblikket. Du får adgang til det, der er på det, ved hjælp af `Super + S`, og du placerer vinduer der ved hjælp af `Super + Alt + S`.

Det fungerer godt til kontroller eller en terminal, du vil interagere hurtigt med uden at forlade det aktuelle arbejdsområde.

### Quake-konsol

Endelig er der en Quake-konsol i halv højde, der falder ned over det arbejdsområde, du er på i øjeblikket. Slå den til og fra med `Super + the key above Tab` (grave på amerikanske layouts), og placer et vindue der ved hjælp af `Super + Shift + the key above Tab`.

Første gang den åbner, starter den en terminal. Hvis du hellere vil have din standard-[agent](32-ai.md) der, skal du vælge den under _Setup > Keyboard > Qconsole_. Maskiner, der blev installeret, før denne indstilling eksisterede, bliver ved med at bruge agenten, indtil du ændrer den.

Mens konsollen kun indeholder et enkelt vindue, falder den ned som et centreret panel i stedet for at spænde over hele skærmen. Sæt en anden app på den, og den går tilbage til fuld bredde, så de to har plads til at sidde side om side.

For at flytte et vindue væk fra enten scratchpad'en eller konsollen skal du sende det direkte til et andet arbejdsområde med noget i retning af `Super + Shift + 1`.

### Det kræver lidt tilvænning!

Det tager lidt tid at vænne sig til at navigere på dit skrivebord på denne måde, men når du gør det, bliver det svært at gå tilbage til en traditionel muse-drevet skrivebordsoplevelse!
