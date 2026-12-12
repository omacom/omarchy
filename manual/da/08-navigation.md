# Vinduer og arbejdsområder

Omarchy er et tiling-skrivebord: vinduer arrangerer sig selv, så de fylder skærmen i stedet for at overlappe, og du bevæger dig mellem dem og mellem arbejdsområder (virtuelle skriveborde) fra tastaturet. Alt i Omarchy foregår via tastaturet. _ALT!_

Når systemet starter første gang, får du et tomt arbejdsområde med topbjælken og docken, og du kan klikke på en app i docken eller på Omarchy-logoet i topbjælken. Men den hurtige vej er at trykke på `Super + Space` for at vise Omarchy-menuen, og herfra kan du gøre stort set alt.

![Et tomt arbejdsområde med topbjælken ovenfor og docken med fastgjorte apps nedenfor](images/navigation-dock.webp)

Men Omarchy-menuen er ikke engang tænkt som den vigtigste måde at betjene systemet på det meste af tiden. Du kan gøre det hurtigere end det! Alle de vigtigste apps er bundet direkte til individuelle genvejstaster. Du starter terminalen med `Super + Return` og en browser med `Super + Shift + Return`. Prøv at gøre det ene efter det andet, og du vil se magien i Hyprlands tiling i aktion:

![En browser og en terminal tilet side om side](images/navigation-browser-terminal.webp)

Du kan derefter trykke på `Super + J` for at stable dem oven på hinanden i stedet for side om side:

![Browseren stablet oven på terminalen](images/navigation-stacked.webp)

Tryk på `Super + J` igen for at føre dem tilbage til deres side-om-side-positioner. Prøv derefter `Super + Shift + Arrow Right`, mens du er i browseren, for at bytte vinduerne.

Prøv nu `Super + Shift + T` for at starte Activity Monitor. Den vises som et flydende vindue med en titellinje, du kan trække i, og knapper til at minimere, maksimere, tile og lukke det. Hvert flydende vindue får en, uanset hvor det er. Du kan tile det ved hjælp af dets tile-knap eller `Super + T` (og trykke på det igen for at gøre det flydende igen, da et tilet vindue ikke har nogen titellinje). Tryk nu på `Super + Shift + F` for at åbne filhåndteringen. Du får en pæn opsætning med fire felter:

![Fire tilede vinduer: browser, terminal, Activity Monitor og filhåndtering](images/navigation-fourway-tiling.webp)

### At bevæge sig rundt

Det er de genvejstaster, du vil bruge hele dagen. Den fulde liste findes i [genvejstaster](10-hotkeys.md), og `Super + K` viser den på skærmen.

| Genvejstast | Funktion |
| --- | --- |
| `Super + Arrow` | Flyt fokus til vinduet i den retning. Markøren flytter til dets midte, og ved kanten af en skærm fortsætter fokus til skærmen på den side |
| `Super + Shift + Arrow` | Byt vinduet med det i den retning |
| `Super + 2` | Gå til det andet arbejdsområde |
| `Super + Shift + 2` | Flyt det fokuserede vindue til det andet arbejdsområde (`Super + Shift + 1` flytter det tilbage) |
| `Super + Shift + Alt + 2` | Flyt det fokuserede vindue til det andet arbejdsområde uden at skifte til det |
| `Super + W` eller `Super + Q` | Luk vinduet |
| `Ctrl + Alt + Delete` | Luk alle vinduer |
| `Super + F` | Fuld skærm |
| `Super + Alt + F` | Fuld bredde, med topbjælken bevaret |
| `Super + Ctrl + F` | Fuld skærm inde i vinduet (godt til YouTube!) |

Hvis du holder `Super` nede og bruger musen til at klikke på et vindue, kan du omarrangere, hvor det sidder. Hvis du holder `Super` nede og bruger højre museknap, kan du frit ændre vinduets størrelse.

### Mere end én skærm

Med mere end én skærm har hver skærm sine egne arbejdsområder 1 til 10, og hver skærms topbjælke viser sine egne arbejdsområder og det, den viser.

- `Super + 2` går til det andet arbejdsområde på den skærm, du er på.
- `Super + Tab` skifter mellem arbejdsområderne på den skærm, du er på.
- `Super + Shift + Ctrl + Arrows` flytter det vindue, du er på, til skærmen i den retning, til det arbejdsområde, den viser.
- `Super + Shift + Alt + Arrows` flytter det arbejdsområde, du er på, over til skærmen i den retning, hvor det får det samme nummer, hvis det er ledigt.

En skærm beholder sine arbejdsområder, når du tager den ud: de slutter sig til en anden skærms, nummereret efter dem, den allerede har, og vender tilbage under deres gamle numre, når skærmen vender tilbage.

### Dwindle vs. scrolling-layout

Omarchys standardlayout hedder dwindle. Det holder alle de vinduer, du åbner på et enkelt arbejdsområde, synlige hele tiden, selv hvis det er nødt til at krympe dem.

![Dwindle-layoutet med tre vinduer, der deler ét arbejdsområde](images/navigation-dwindle-layout.webp)

Men du kan også vælge at gøre et arbejdsområde til scrolling-layoutet, hvor vinduer står på rad og række side om side, ud over skærmens synlige kant. Eller du kan gøre det flydende, hvor vinduer overlapper frit, og du placerer dem selv.

![Scrolling-layoutet med to vinduer i fuld højde og en besked om, at arbejdsområdets layout er indstillet til scrolling](images/navigation-scrolling-layout.webp)

At trykke på `Super + L` gør et enkelt arbejdsområde flydende, at trykke igen gør det til scrolling, og et tredje tryk fører det tilbage til dwindle. `Super + Alt + L` går igennem dem den anden vej.

Topbjælken markerer det arbejdsområde, du er på, med dets layout: en firkant for dwindle, en trekant for flydende og en cirkel for scrolling. At klikke på det mærke skifter også layout, og det gør skærmtasten også på bærbare computere, der har en.

Valget gælder pr. arbejdsområde, og det bliver hængende. Så du kan beholde arbejdsområde 1 på dwindle til browsing og arbejdsområde 2 på scrolling til kode, og de vender tilbage på den måde efter en genstart.

Et vindue, der alligevel flyder (et, du har poppet ud med `Super + T`, eller en app, der altid åbner flydende), bliver ved med at flyde, når arbejdsområdet går tilbage til tiling.

### Standardlayoutet

Nye arbejdsområder, og alle dem, du ikke har givet deres eget layout med `Super + L`, bruger standardlayoutet. Vælg det under _Udseende > Arbejdsområde-layout_: Tiling, Flydende eller Scrolling. `omarchy hyprland workspace layout default scrolling` indstiller det fra en terminal.

At ændre standarden nulstiller hvert arbejdsområde uden vinduer til den, mens et med vinduer på beholder det layout, det har. Et vindue, der er minimeret til docken, tæller stadig som et vindue på det arbejdsområde, det forlod.

### Flydende arbejdsområder

Et flydende arbejdsområde fungerer som et traditionelt skrivebord: vinduer overlapper, og du flytter og tilpasser dem selv. Hvert vindue får en titellinje i dit temas farver med knapper til at minimere, maksimere, tile og lukke.

![Et flydende arbejdsområde med overlappende vinduer, hvert med en titellinje og knapper til at minimere, maksimere, tile og lukke](images/navigation-floating-workspace.webp)

- Klik på et vindue for at bringe det frem.
- Tilpas dets størrelse fra enhver kant eller hjørne.
- Dobbeltklik på en titellinje for at maksimere vinduet, mens topbjælken forbliver synlig, og igen for at få dets gamle størrelse tilbage.
- `Super + M` minimerer også det fokuserede vindue. Et minimeret vindue venter i docken; klik på dets app for at bringe det tilbage.

Chrome og andre Chromium-baserede browsere får den samme titellinje, fordi Omarchy indstiller dem til at bruge systemets titellinje. En browser, du har skiftet tilbage til sin egen ramme, springer titellinjen over og bruger i stedet sin egen header; `Super + Alt + F` maksimerer den, og `Super + M` minimerer den.

### Docken

Hvert arbejdsområde har en dock med dine fastgjorte apps, alt det, der kører, og en apps-knap, der åbner et gitter med hver eneste app. `Super + Alt + Space` og _Apps_ i Omarchy-menuen åbner også det gitter. Docken bliver fremme, mens et arbejdsområde er tomt, og når arbejdsområdet har et vindue, skjuler den sig, indtil markøren når dens kant. Et fuldskærmsvindue skjuler den helt.

![Docken vist over to tilede vinduer, filhåndteringen og Neovim](images/navigation-dock-windows.webp)

![Apps-gitteret med et søgefelt og et ikon for hver installeret app](images/navigation-apps-grid.webp)

| Gør dette | For at |
| --- | --- |
| Klik på en app | Åbn den, eller bring dens vindue frem. Klik igen for at skifte mellem dens vinduer |
| Midterklik på en app | Åbn et nyt vindue |
| Højreklik på en app | Behold den i docken, tag den ud, eller luk den |
| Træk et ikon langs docken | Flyt det. At trække en kørende app ind blandt de andre beholder den der |
| Træk apps-knappen mod en anden kant af skærmen | Flyt docken derhen |
| Højreklik på apps-knappen | Indstil _Position_, _Layout_, _Synlighed_ og _Baggrund_ |
| Højreklik på en app på gitteret, eller tryk på `Delete` | Afinstallér den |

Nogle få apps reagerer anderledes på et klik. Files bringer kun et vindue tilbage fra det arbejdsområde, du er på, og åbner ellers et nyt. Terminal og Agent starter altid et andet vindue, selvom et minimeret vindue kommer tilbage først. Apps, du beholder i docken, er falmede, mens de ikke kører.

Apps-knappens menu, _Udseende_ i Omarchy-menuen og kommandoer i en terminal ændrer alle de samme indstillinger:

| Indstilling | Hvad den gør | I Omarchy-menuen | Fra en terminal |
| --- | --- | --- | --- |
| _Position_ | Vælger den kant af skærmen, docken sidder på | _Udseende > Dock > Dock-position_ | `omarchy dock position left` |
| _Layout_ | Indstiller [standardlayoutet](#the-default-layout) | _Udseende > Arbejdsområde-layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Synlighed_ | Beholder docken altid tændt, får den første app til at skjule den, eller holder den altid skjult | _Udseende > Dock > Dock-synlighed_ | `omarchy dock visibility always` |
| _Baggrund_ | Beholder ikonerne _Glassy_ eller _Clear_ altid | _Udseende > Dock > Dock-baggrund_ | `omarchy dock background glassy` |

Medmindre du indstiller en baggrund, står ikonerne bare på et tomt arbejdsområde og på en glasagtig hylde, der slører, hvad der er bag dem, når arbejdsområdet har et vindue.

For at slukke docken skal du bruge _Udseende > Dock > Dock-synlighed > Deaktivér dock_ eller `omarchy dock visibility off`.

### Gruppering af vinduer

En gruppe er flere vinduer, der deler en tile, ligesom faner. Du grupperer vinduer ved hjælp af `Super + G`. Når du er i en gruppe, vil hvert vindue, du starter, mens den er aktiv, tilhøre gruppen. Du kan bevæge dig mellem disse grupperede vinduer ved hjælp af `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` for at gå direkte til grupperede vinduer i rækkefølge.

Du kan flytte et vindue ud af grupperingen med `Super + Alt + G` eller opløse hele gruppen ved at trykke på `Super + G` igen. Endelig kan du flytte vinduer uden for gruppen ind i den med `Super + Alt + Arrows`.

### At poppe vinduer ud

Du kan poppe et vindue ud af dets arbejdsområdetildeling med `Super + O`. Det fastgør det som et flydende vindue, der følger dig til det arbejdsområde, du går til. Fantastisk til videoafspillere og lignende.

![Activity Monitor poppet ud og flydende over to tilede vinduer](images/navigation-popped-window.webp)

### Scratchpad-arbejdsområde

Der findes et særligt scratchpad-arbejdsområde i fuld størrelse, som lægger sig over det arbejdsområde, du er på i øjeblikket. Du får adgang til det, der er på det, ved hjælp af `Super + S`, og du placerer vinduer der ved hjælp af `Super + Alt + S`.

Det fungerer godt til kontroller eller en terminal, du vil interagere hurtigt med uden at forlade det aktuelle arbejdsområde.

### Quake-konsol

Endelig er der en Quake-konsol i halv højde, der falder ned over det arbejdsområde, du er på i øjeblikket. Slå den til og fra med `Super + the key above Tab` (grave på amerikanske layouts), og placer et vindue der ved hjælp af `Super + Shift + the key above Tab`.

Første gang den åbner, starter den din standard-[agent](32-ai.md) eller beder dig vælge en, hvis du ikke har valgt en endnu. Mens konsollen kun indeholder et enkelt vindue, falder den ned som et centreret panel i stedet for at spænde over skærmen. Sæt en anden app på den, og den går tilbage til fuld bredde, så de to har plads til at sidde side om side.

For at flytte et vindue væk fra enten scratchpad'en eller konsollen skal du sende det direkte til et andet arbejdsområde med noget som `Super + Shift + 1`.

### Det kræver lidt tilvænning!

Det tager lidt tid at vænne sig til at navigere på sit skrivebord på denne måde, men når du først gør det, bliver det svært at gå tilbage til en traditionel musestyret skrivebordsoplevelse!
