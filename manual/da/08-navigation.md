# Vinduer & arbejdsområder

Omarchy er et desktopmiljø med fliselagte vinduer: vinduer arrangerer sig selv, så de fylder skærmen, i stedet for at overlappe hinanden, og du bevæger dig mellem dem, og mellem arbejdsområder (virtuelle skriveborde), fra tastaturet. Alt i Omarchy foregår via tastaturet. _ALTING!_

Når systemet starter første gang, får du et tomt arbejdsområde med topbjælken og docken, og du kan klikke på en app i docken eller på Omarchy-logoet i topbjælken. Men den hurtige måde er at trykke på `Super + Space` for at vise Omarchy-menuen, og herfra kan du gøre stort set alting.

![Et tomt arbejdsområde med topbjælken øverst og docken med fastgjorte apps nederst](images/navigation-dock.webp)

Men Omarchy-menuen er ikke engang tænkt som den primære måde at betjene systemet på det meste af tiden. Du kan blive hurtigere end det! Alle de vigtigste apps er bundet direkte til individuelle genvejstaster. Du starter terminalen med `Super + Return` og en browser med `Super + Shift + Return`. Prøv at gøre det ene efter det andet, så vil du se magien i Hyprlands fliselægning i aktion:

![En browser og en terminal fliselagt side om side](images/navigation-browser-terminal.webp)

Du kan derefter trykke på `Super + J` for at stable dem oven på hinanden i stedet for side om side:

![Browseren stablet oven på terminalen](images/navigation-stacked.webp)

Tryk på `Super + J` igen for at bringe dem tilbage til deres positioner side om side. Prøv derefter `Super + Shift + Arrow Right`, mens du er i browseren, for at bytte vinduerne.

Prøv nu `Super + Shift + T` for at starte Activity Monitor. Den vises som et flydende vindue med en titelbjaelke, du kan trække i, og knapper til at minimere, maksimere, fliselægge og lukke det. Hvert flydende vindue får en, uanset hvor det er. Du kan fliselægge det ved hjælp af dets fliselægningsknap eller `Super + T` (og tryk på det igen for at gøre det flydende igen, da et fliselagt vindue ikke har nogen titelbjaelke). Tryk nu på `Super + Shift + F` for at åbne filhåndteringen. Du vil have en pæn opsætning med fire vinduer:

![Fire fliselagte vinduer: browser, terminal, Activity Monitor og filhåndtering](images/navigation-fourway-tiling.webp)

### At bevæge sig rundt

Dette er de genvejstaster, du vil bruge hele dagen. Den fulde liste findes i [genvejstaster](10-hotkeys.md), og `Super + K` viser den på skærmen.

| Genvejstast | Funktion |
| --- | --- |
| `Super + Arrow` | Flyt fokus til vinduet i den retning. Markøren flytter til midten af det, og ved kanten af en skærm fortsætter fokus til skærmen på den side |
| `Super + Shift + Arrow` | Byt vinduet med vinduet i den retning |
| `Super + 2` | Gå til det andet arbejdsområde |
| `Super + Shift + 2` | Flyt det fokuserede vindue til det andet arbejdsområde (`Super + Shift + 1` flytter det tilbage) |
| `Super + Shift + Alt + 2` | Flyt det fokuserede vindue til det andet arbejdsområde uden at skifte til det |
| `Super + W` eller `Super + Q` | Luk vinduet |
| `Ctrl + Alt + Delete` | Luk alle vinduer |
| `Super + F` | Fuld skærm |
| `Super + Alt + F` | Fuld bredde, mens topbjælken bevares |
| `Super + Ctrl + F` | Fuld skærm inden i vinduet (godt til YouTube!) |

Hvis du holder `Super` nede og bruger musen til at klikke på et vindue, vil du kunne omarrangere, hvor det sidder. Hvis du holder `Super` nede og bruger højre museknap, kan du frit ændre vinduets størrelse.

### Mere end én skærm

Med mere end én skærm har hver skærm sine egne arbejdsområder 1 til 10, og hver skærms topbjælke viser sine egne arbejdsområder og det, den viser.

- `Super + 2` går til det andet arbejdsområde på den skærm, du er på.
- `Super + Tab` bladrer gennem arbejdsområderne på den skærm, du er på.
- `Super + Shift + Ctrl + Arrows` flytter det vindue, du er på, til skærmen i den retning, over på det arbejdsområde, den viser.
- `Super + Shift + Alt + Arrows` flytter det arbejdsområde, du er på, over til skærmen i den retning, hvor det får samme nummer, hvis det er ledigt.

En skærm beholder sine arbejdsområder, når du tager stikket ud: de slutter sig til en anden skærms, nummereret efter dem, den allerede har, og går tilbage til deres gamle numre, når skærmen vender tilbage.

### Dwindle vs. rullende layout

Omarchys standardlayout kaldes dwindle. Det holder alle de vinduer, du åbner på et enkelt arbejdsområde, synlige hele tiden, selv hvis det er nødt til at krympe dem.

![Dwindle-layoutet med tre vinduer, der deler ét arbejdsområde](images/navigation-dwindle-layout.webp)

Men du kan også vælge at gøre et arbejdsområde til det rullende layout, hvor vinduer står side om side, ud over skærmens synlige kant. Eller du kan gøre det flydende, hvor vinduer overlapper frit, og du placerer dem selv.

![Det rullende layout med to vinduer i fuld højde og en meddelelse om, at arbejdsområdets layout er indstillet til rullende](images/navigation-scrolling-layout.webp)

Hvis du trykker på `Super + L`, bliver et enkelt arbejdsområde flydende, hvis du trykker på det igen, bliver det rullende, og et tredje tryk bringer det tilbage til dwindle. `Super + Alt + L` går gennem dem den anden vej.

Topbjælken markerer det arbejdsområde, du er på, med dets layout: en firkant for dwindle, en trekant for flydende og en cirkel for rullende. Hvis du klikker på det mærke, bladrer du også gennem layoutet, og det samme gør displaytasten på bærbare computere, der har en.

Valget gælder pr. arbejdsområde, og det bliver hængende. Så du kan beholde arbejdsområde 1 på dwindle til browsing og arbejdsområde 2 på rullende til kode, og de vil komme tilbage på den måde efter en genstart.

Et vindue, der alligevel flyder (et, du har poppet ud med `Super + T`, eller en app, der altid åbner flydende), bliver ved med at flyde, når arbejdsområdet går tilbage til fliselægning.

### Standardlayoutet

Nye arbejdsområder, og alle, du ikke har givet deres eget layout med `Super + L`, bruger standardlayoutet. Vælg det under _Udseende > Arbejdsområdelayout_: Fliselægning, Flydende eller Rullende. `omarchy hyprland workspace layout default scrolling` indstiller det fra en terminal.

Hvis du ændrer standarden, nulstilles hvert arbejdsområde uden vinduer til den, mens et med vinduer på bevarer det layout, det har. Et vindue, der er minimeret til docken, tæller stadig som et vindue på det arbejdsområde, det forlod.

### Flydende arbejdsområder

Et flydende arbejdsområde fungerer som et traditionelt skrivebord: vinduer overlapper, og du flytter og tilpasser dem selv. Hvert vindue får en titelbjaelke i dit temas farver med knapper til at minimere, maksimere, fliselægge og lukke.

![Et flydende arbejdsområde med overlappende vinduer, hvert med en titelbjaelke og knapper til at minimere, maksimere, fliselægge og lukke](images/navigation-floating-workspace.webp)

- Klik på et vindue for at bringe det frem.
- Tilpas dets størrelse fra enhver kant eller ethvert hjørne.
- Dobbeltklik på en titelbjaelke for at maksimere vinduet, mens topbjælken holdes i syne, og igen for at få dets gamle størrelse tilbage.
- `Super + M` minimerer også det fokuserede vindue. Et minimeret vindue venter i docken; klik på dets app for at bringe det tilbage.

Chrome og andre Chromium-baserede browsere får den samme titelbjaelke, fordi Omarchy indstiller dem til at bruge systemets titellinje. En browser, du har skiftet tilbage til sin egen ramme, springer titelbjaelken over og bruger i stedet sin egen header; `Super + Alt + F` maksimerer den, og `Super + M` minimerer den.

### Docken

Hvert arbejdsområde har en dock med dine fastgjorte apps, alt det, der kører, og en apps-knap, der åbner et gitter med hver eneste app. `Super + Alt + Space` og _Apps_ i Omarchy-menuen åbner også det gitter. Docken holder sig væk, mens et arbejdsområde er tomt, og når arbejdsområdet har et vindue, skjuler den sig, indtil markøren når dens kant. Et vindue i fuld skærm skjuler den helt.

![Docken vist over to fliselagte vinduer, filhåndteringen og Neovim](images/navigation-dock-windows.webp)

![Apps-gitteret med et søgefelt og et ikon for hver installeret app](images/navigation-apps-grid.webp)

| Gør dette | For at |
| --- | --- |
| Klik på en app | Åbne den eller bringe dens vindue frem. Klik igen for at bladre gennem dens vinduer |
| Midterklik på en app | Åbne et nyt vindue |
| Højreklik på en app | Beholde den i docken, tage den ud eller afslutte den |
| Træk et ikon langs docken | Flytte det. Hvis du trækker en kørende app ind blandt de andre, bliver den der |
| Træk apps-knappen mod en anden kant af skærmen | Flytte docken derhen |
| Højreklik på apps-knappen | Indstille _Position_, _Layout_, _Synlighed_ og _Baggrund_ |
| Højreklik på en app i gitteret, eller tryk på `Delete` | Afinstallere den |

Nogle få apps reagerer anderledes på et klik. Files bringer kun et vindue tilbage fra det arbejdsområde, du er på, og åbner ellers et nyt. Terminal og Agent starter altid et andet vindue, selvom et minimeret vindue kommer tilbage først. Apps, du beholder i docken, er falmede, mens de ikke kører.

Apps-knappens menu, _Udseende_ i Omarchy-menuen og kommandoer i en terminal ændrer alle de samme indstillinger:

| Indstilling | Hvad den gør | I Omarchy-menuen | Fra en terminal |
| --- | --- | --- | --- |
| _Position_ | Vælger den kant af skærmen, docken sidder på | _Udseende > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Indstiller [standardlayoutet](#the-default-layout) | _Udseende > Arbejdsområdelayout_ | `omarchy hyprland workspace layout default scrolling` |
| _Synlighed_ | Holder docken altid tændt, får den første app til at skjule den, eller holder den altid skjult | _Udseende > Dock > Synlighed_ | `omarchy dock visibility always` |
| _Baggrund_ | Holder ikonerne _Glassy_ eller _Clear_ altid | _Udseende > Dock > Baggrund_ | `omarchy dock background glassy` |

Medmindre du indstiller en baggrund, står ikonerne bare på et tomt arbejdsområde, og på en glasagtig hylde, der slører det, der er bag dem, når arbejdsområdet har et vindue.

For at slå docken fra skal du bruge _Udseende > Dock > Synlighed > Deaktiver_ eller `omarchy dock visibility off`.

### Skrivebordsikoner

Skrivebordet er bart, som det kommer. _Udseende > Skrivebordsikoner_ sætter ikoner ned langs venstre eller højre side af det, til din computer, hjemmemappe, dokumenter, disk, netværk, browser, terminal, indstillinger og papirkurv. Dobbeltklik på et for at åbne det.

For kun at have nogle af dem skal du navngive dem, du vil have, i rækkefølge:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Gruppering af vinduer

En gruppe er flere vinduer, der deler én flise, som faner. Du grupperer vinduer ved hjælp af `Super + G`. Når du er i en gruppe, vil hvert vindue, du starter, mens den er aktiv, tilhøre gruppen. Du kan bevæge dig mellem disse grupperede vinduer ved hjælp af `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` for at gå direkte til grupperede vinduer i rækkefølge.

Du kan flytte et vindue ud af grupperingen med `Super + Alt + G` eller adskille hele gruppen ved at trykke på `Super + G` igen. Endelig kan du flytte vinduer uden for gruppen ind i den med `Super + Alt + Arrows`.

### At poppe vinduer ud

Du kan poppe et vindue ud af dets arbejdsområdetildeling med `Super + O`. Det fastgør det som et flydende vindue, der følger dig på det arbejdsområde, du går til. Fantastisk til videoafspillere og lignende.

![Activity Monitor poppet ud og flydende over to fliselagte vinduer](images/navigation-popped-window.webp)

### Scratchpad-arbejdsområde

Der er et særligt scratchpad-arbejdsområde i fuld størrelse, der lægger sig over det arbejdsområde, du i øjeblikket er på. Du får adgang til det, der er på det, ved hjælp af `Super + S`, og du placerer vinduer der ved hjælp af `Super + Alt + S`.

Det fungerer godt til kontroller eller en terminal, du hurtigt vil interagere med uden at forlade det aktuelle arbejdsområde.

### Quake-konsol

Endelig er der en Quake-konsol i halv højde, der falder ned over det arbejdsområde, du i øjeblikket er på. Slå den til og fra med `Super + the key above Tab` (accent grave på US-layouts), og placer et vindue der ved hjælp af `Super + Shift + the key above Tab`.

Første gang den åbner, starter den din standard-[agent](32-ai.md), eller beder dig vælge en, hvis du ikke har valgt en endnu. Mens konsollen indeholder et enkelt vindue, falder den ned som et centreret panel i stedet for at spænde over skærmen. Sæt en anden app på den, og den går tilbage til fuld bredde, så de to har plads til at sidde side om side.

For at flytte et vindue væk fra enten scratchpadden eller konsollen skal du sende det direkte til et andet arbejdsområde med noget som `Super + Shift + 1`.

### Det kræver lidt tilvænning!

Det tager lidt tid at vænne sig til at navigere på sit skrivebord på denne måde, men når du gør det, vil det være svært at gå tilbage til en traditionel musestyret skrivebordsoplevelse!
