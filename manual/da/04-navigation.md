# Navigation

Alt i Omarchy foregår via tastaturet — _ALT!_ Når systemet starter første gang, får du et tomt arbejdsområde med topbjælken og docken, og du kan klikke på en app i docken eller på Omarchy-logoet i bjælken. Men den hurtige måde er at trykke på `Super + Space` for at vise Omarchy Menu, og herfra kan du gøre stort set alt.

Men Omarchy-menuen er ikke engang tænkt som den primære måde at betjene systemet på det meste af tiden. Vi kan gøre det hurtigere end det! Alle de vigtigste programmer er bundet direkte til individuelle genvejstaster. Du starter terminalen med `Super + Return` og en browser med `Super + Shift + Return`. Prøv at gøre det ene efter det andet, og du vil se magien ved Hyprlands tiling i aktion:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Du kan derefter trykke på `Super + J` for at stable dem oven på hinanden i stedet for side om side:

 ![navigation-stacked](images/navigation-stacked.webp)

Tryk på `Super + J` igen for at føre dem tilbage til deres positioner side om side. Prøv derefter `Super + Shift + Arrow Right`, mens du er i browseren, for at bytte vinduerne.

Prøv nu `Super + Shift + T` for at starte Activity monitor. Den vises som et flydende vindue med en titellinje, du kan trække i, og knapper til at minimere, maksimere, tile og lukke det. Hvert flydende vindue får en, uanset hvor det er. Du kan tile det ved hjælp af dets tile-knap eller `Super + T` (og trykke på det igen for at gøre det flydende igen, da et tilet vindue ikke har nogen titellinje). Tryk nu på `Super + Shift + F` for at åbne filhåndteringen. Du får en pæn opsætning med fire vinduer:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Du navigerer mellem de vinduer, du vil have aktive, med `Super + Arrow`. Det skifter fokus og flytter markøren til midten af det nye program. Ved kanten af en skærm fortsætter det til skærmen på den side.

Hvis du trykker på `Super + Shift + 2`, flytter du det aktuelt fokuserede program til det andet arbejdsområde. `Super + Shift + 1` flytter det tilbage. (Og `Super + Shift + Alt + 2` flytter det aktuelt fokuserede program til det andet arbejdsområde uden at skifte til det).

Med mere end én skærm har hver skærm sine egne arbejdsområder 1 til 10. `Super + 2` går til det andet arbejdsområde på den skærm, du er på, og hver skærms topbjælke viser sine egne arbejdsområder og det, den viser. `Super + Tab` bladrer gennem arbejdsområderne på den skærm, du er på. `Super + Shift + Ctrl + Arrows` flytter det vindue, du er på, til skærmen i den retning, til det arbejdsområde, den viser, og `Super + Shift + Alt + Arrows` flytter det arbejdsområde, du er på, over til skærmen i den retning, hvor det får samme nummer, hvis det er ledigt. En skærm beholder sine arbejdsområder, når du frakobler den: de slutter sig til en anden skærms, nummereret efter dem, den allerede har, og vender tilbage under deres gamle numre, når skærmen vender tilbage.

Hvis du holder `Super` nede og bruger musen til at klikke på et vindue, kan du omarrangere, hvor det sidder. Hvis du holder `Super` nede og bruger højre museknap, kan du frit ændre vinduets størrelse.

Du lukker et vindue med `Super + W` eller `Super + Q` (og lukker alle vinduer med `Ctrl + Alt + Delete`).

Du kan også gå til fuld skærm med `Super + F` eller endda bare fuld bredde (mens topbjælken bevares) med `Super + Alt + F` eller fuld skærm i et vindue med `Super + Ctrl + F` (godt til YouTube!).

### Dwindle vs scrolling layout

Omarchys standardlayout hedder dwindle. Det holder alle de vinduer, du åbner på et enkelt arbejdsområde, synlige hele tiden, selv om det er nødt til at formindske dem.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Men du kan også vælge at gøre et arbejdsområde til scrolling-layoutet, hvor vinduer står side om side ud over skærmens synlige kant. Eller du kan gøre det flydende, hvor vinduer overlapper frit, og du placerer dem selv.

At trykke på `Super + L` gør et enkelt arbejdsområde flydende, at trykke igen gør det til scrolling, og et tredje tryk fører det tilbage til dwindle. `Super + Alt + L` går gennem dem den anden vej. Et vindue, der alligevel flyder — et, du har poppet ud med `Super + T`, eller en app, der altid åbner flydende — bliver ved med at flyde, når arbejdsområdet går tilbage til tiling. Topbjælken markerer det arbejdsområde, du er på, med dets layout: en firkant for dwindle, en trekant for flydende og en cirkel for scrolling. At klikke på det mærke bladrer også gennem layoutet, og det gør skærmtasten også på bærbare computere, der har en.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valget er pr. arbejdsområde, og det bliver hængende. Så du kan beholde arbejdsområde 1 på dwindle til browsing og arbejdsområde 2 på scrolling til kode, og de kommer tilbage på den måde efter en genstart.

Hvis du ønsker at bruge scrolling-layoutet som standard, kan du indstille det i `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Flydende arbejdsområder

Et flydende arbejdsområde fungerer som et traditionelt skrivebord: vinduer overlapper, og du flytter og tilpasser dem selv. Hvert vindue får en titellinje i dit temas farver med knapper til at minimere, maksimere, tile og lukke. `Super + M` minimerer også det fokuserede vindue. Et minimeret vindue venter i docken; klik på dets app for at hente det tilbage. Klik på et vindue for at bringe det frem. Tilpas det fra enhver kant eller hjørne. Dobbeltklik på en titellinje for at maksimere vinduet, mens topbjælken bevares i syne, og igen for at få dets gamle størrelse tilbage. Chrome og andre Chromium-baserede browsere får samme titellinje, fordi Omarchy indstiller dem til at bruge systemets titellinje. En browser, du har skiftet tilbage til dens egen ramme, springer titellinjen over og bruger i stedet sin egen header; `Super + Alt + F` maksimerer den, og `Super + M` minimerer den.

Hvert arbejdsområde har en dock med dine fastgjorte apps, alt det, der kører, og et gitter med hver app bag apps-knappen, som `Super + Alt + Space` og _Apps_ i Omarchy-menuen også åbner. Højreklik på en app på gitteret, eller tryk på `Delete`, for at afinstallere den. Klik på en app for at åbne den eller for at bringe dens vindue frem; klik igen for at bladre gennem dens vinduer. Files henter kun et vindue tilbage fra det arbejdsområde, du er på, og åbner ellers et nyt, og Terminal og Agent starter altid et nyt, selv om et minimeret vindue kommer tilbage først. Mellemklik åbner et nyt vindue. Træk et ikon langs docken for at flytte det; at trække en kørende app ind blandt de andre beholder den der. Højreklik for at beholde en app i docken, tage den ud eller afslutte den. Docken bliver ude, mens et arbejdsområde er tomt, og når arbejdsområdet har et vindue, skjuler den sig, indtil markøren når dens kant. Et fuldskærmsvindue skjuler den helt. Træk apps-knappen mod en anden kant af skærmen for at flytte docken derhen. Højreklik på den for _Position_ for at vælge en kant, _Layout_ for at indstille standardlayoutet, som _Appearance > Workspace Layout_ gør, og _Visibility_ for at holde docken altid tændt, lade den første app skjule den eller holde den altid skjult. `omarchy dock visibility always` indstiller det fra en terminal. Ikonerne står bare på et tomt arbejdsområde og på en glasagtig hylde, der slører det, der er bag dem, når arbejdsområdet har et vindue; _Background_ i samme menu holder dem i stedet altid _Glassy_ eller _Clear_, som _Appearance > Dock > Dock Background_ og `omarchy dock background glassy` gør. Positionen er også under _Appearance > Dock > Dock Position_, og `omarchy dock position left` indstiller den fra en terminal. Apps, du beholder i docken, er falmede, mens de ikke kører. For at slå docken fra skal du bruge _Appearance > Dock > Dock Visibility > Disable Dock_ eller `omarchy dock visibility off`.

Nye arbejdsområder, og alle dem, du ikke har givet deres eget layout med `Super + L`, bruger standardlayoutet. At ændre standarden nulstiller hvert arbejdsområde uden vinduer til den, mens et med vinduer på beholder det layout, det har. Et vindue, der er minimeret til docken, tæller stadig som et vindue på det arbejdsområde, det forlod. Vælg det under _Appearance > Workspace Layout_: Tiling, Floating eller Scrolling. `omarchy hyprland workspace layout default scrolling` indstiller det fra en terminal.

### Gruppering af vinduer

Vinduer kan grupperes ved hjælp af `Super + G`. Når du er i en gruppe, vil hvert vindue, du starter, mens den er aktiv, tilhøre gruppen. Du kan bevæge dig mellem disse grupperede vinduer ved hjælp af `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` for at gå direkte til grupperede vinduer i rækkefølge.

Du kan flytte et vindue ud af grupperingen med `Super + Alt + G` eller opløse hele gruppen ved at trykke på `Super + G` igen. Endelig kan du flytte vinduer uden for gruppen ind i den med `Super + Alt + Arrows`.

### Vinduer, der poppes ud

Du kan poppe et vindue ud af dets tildeling til arbejdsområdet med `Super + O`. Det fastgør det som et flydende vindue, der følger dig til det arbejdsområde, du går til. Fantastisk til videoafspillere og lignende.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-arbejdsområde

Der er et særligt scratchpad-arbejdsområde i fuld størrelse, der lægger sig over det arbejdsområde, du aktuelt er på. Du tilgår det, der er på det, ved hjælp af `Super + S`, og du placerer vinduer der ved hjælp af `Super + Alt + S`.

Det fungerer godt til kontroller eller en terminal, du vil interagere hurtigt med uden at forlade det aktuelle arbejdsområde.

### Quake-konsol

Endelig er der en Quake-konsol i halv højde, der falder ned over det arbejdsområde, du aktuelt er på. Slå den til og fra med `Super + the key above Tab` (grave på US-layouts), og placer et vindue der ved hjælp af `Super + Shift + the key above Tab`.

Første gang den åbner, starter den din standardagent eller beder dig vælge en, hvis du ikke har valgt en endnu. Mens konsollen indeholder et enkelt vindue, falder den ned som et centreret panel i stedet for at spænde over skærmen. Sæt en anden app på den, og den går tilbage til fuld bredde, så de to har plads til at sidde side om side.

For at flytte et vindue væk fra enten scratchpad eller konsollen skal du sende det direkte til et andet arbejdsområde med noget som `Super + Shift + 1`.

### Det kræver lidt tilvænning!

Det tager lidt tid at vænne sig til at navigere på dit skrivebord på denne måde, men når du gør det, bliver det svært at gå tilbage til en traditionel musestyret skrivebordsoplevelse!
