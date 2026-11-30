# Navigation

Alt i Omarchy foregår via tastaturet — _ALT!_ Når systemet starter første gang, kan du bogstaveligt talt ikke foretage dig noget som helst med musen alene. Men du kan trykke på `Super + Space` for at vise Omarchy Menu, og herfra kan du gøre stort set alt.

Men Omarchy Menu er ikke engang ment som den primære måde at betjene systemet på det meste af tiden. Vi kan gøre det hurtigere end det! Alle de vigtigste programmer er bundet direkte til individuelle genvejstaster. Du starter terminalen med `Super + Return` og en browser med `Super + Shift + Return`. Prøv at gøre det ene efter det andet, og du vil se magien ved Hyprlands tiling i aktion:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Du kan derefter trykke på `Super + J` for at stable dem oven på hinanden i stedet for side om side:

 ![navigation-stacked](images/navigation-stacked.webp)

Tryk på `Super + J` igen for at føre dem tilbage til deres positioner side om side. Prøv derefter `Super + Shift + Arrow Right`, mens du er i browseren, for at bytte vinduerne om.

Prøv nu `Super + Shift + T` for at starte Activity monitor. Den vises som et flydende vindue med en titellinje, du kan trække i, og knapper til at minimere, maksimere, tile og lukke det. Hvert flydende vindue får en, uanset hvor det er. Du kan tile det ved hjælp af dets tile-knap eller `Super + T` (og trykke på det igen for at gøre det flydende igen, da et tilet vindue ikke har nogen titellinje). Tryk nu på `Super + Shift + F` for at åbne filhåndteringen. Du får et pænt firevejssetup:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Du navigerer mellem det vindue, du vil have aktivt, med `Super + Arrow`. Det skifter fokus og flytter markøren til midten af det nye program. Ved kanten af en skærm fortsætter det til skærmen på den side.

Hvis du trykker på `Super + Shift + 2`, flytter du det aktuelt fokuserede program over på det andet workspace. `Super + Shift + 1` flytter det tilbage. (Og `Super + Shift + Alt + 2` flytter det aktuelt fokuserede program over på det andet workspace uden at skifte til det).

Med mere end én skærm har hver skærm sine egne workspaces 1 til 10. `Super + 2` går til det andet workspace på den skærm, du er på, og hver skærms øverste bjælke viser sine egne workspaces og det, den viser. `Super + Tab` cykler gennem workspaces på den skærm, du er på. `Super + Shift + Ctrl + Arrows` flytter det vindue, du er på, til skærmen i den retning, over på det workspace, den viser, og `Super + Shift + Alt + Arrows` flytter det workspace, du er på, over til skærmen i den retning, hvor det får samme nummer, hvis det er ledigt. En skærm beholder sine workspaces, når du trækker stikket ud: de slutter sig til en anden skærms, nummereret efter dem, den allerede har, og går tilbage under deres gamle numre, når skærmen vender tilbage.

Hvis du holder `Super` nede og bruger musen til at klikke på et vindue, kan du omarrangere, hvor det sidder. Hvis du holder `Super` nede og bruger højre museknap, kan du frit ændre vinduets størrelse.

Du lukker et vindue med `Super + W` eller `Super + Q` (og lukker alle vinduer med `Ctrl + Alt + Delete`).

Du kan også gå i fuld skærm med `Super + F` eller endda bare fuld bredde (mens den øverste bjælke bevares) med `Super + Alt + F` eller fuld skærm inden i et vindue med `Super + Ctrl + F` (godt til YouTube!).

### Dwindle vs scrolling layout

Omarchys standardlayout kaldes dwindle. Det holder alle de vinduer, du åbner på et enkelt workspace, synlige hele tiden, selv hvis det er nødt til at krympe dem.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Men du kan også vælge at gøre et workspace til scrolling-layoutet, hvor vinduer er linet op side om side, ud over skærmens synlige kant. Eller du kan gøre det floating, hvor vinduer overlapper frit, og du placerer dem selv.

At trykke på `Super + L` gør et enkelt workspace floating, at trykke på det igen gør det scrolling, og et tredje tryk fører det tilbage til dwindle. `Super + Alt + L` går igennem dem den anden vej. Et vindue, der alligevel flyder — et, du har poppet ud med `Super + T`, eller en app, der altid åbner floating — bliver ved med at flyde, når workspace går tilbage til tiling. Den øverste bjælke markerer det workspace, du er på, med dets layout: en firkant for dwindle, en trekant for floating og en cirkel for scrolling. At klikke på det mærke cykler også layoutet, og det gør display-tasten på bærbare, der har en, også.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valget er pr. workspace, og det bliver hængende. Så du kan beholde workspace 1 på dwindle til browsing og workspace 2 på scrolling til kode, og de kommer tilbage på den måde efter en genstart.

Hvis du ønsker at bruge scrolling-layoutet som standard, kan du indstille det i `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Flydende workspaces

Et flydende workspace fungerer som et traditionelt skrivebord: vinduer overlapper, og du flytter og tilpasser størrelsen på dem selv. Hvert vindue får en titellinje i dit temas farver med knapper til at minimere, maksimere, tile og lukke. `Super + M` minimerer også det fokuserede vindue. Et minimeret vindue venter i docken; klik på dets app for at bringe det tilbage. Klik på et vindue for at bringe det fremad. Tilpas dets størrelse fra enhver kant eller hjørne. Dobbeltklik på en titellinje for at maksimere vinduet, mens den øverste bjælke holdes i syne, og igen for at få dets gamle størrelse tilbage. Chrome og andre Chromium-baserede browsere, Disks og Document Viewer springer titellinjen over og bruger deres egen header i stedet; `Super + Alt + F` maksimerer dem, og `Super + M` minimerer dem.

Hvert workspace har en dock med dine fastgjorte apps, alt det, der kører, og et gitter med hver app bag apps-knappen, som `Super + Alt + Space` og _Apps_ i Omarchy Menu også åbner. Højreklik på en app på gitteret, eller tryk på `Delete`, for at afinstallere den. Klik på en app for at åbne den eller for at bringe dens vindue fremad; klik igen for at cykle gennem dens vinduer. Files bringer kun et vindue tilbage fra det workspace, du er på, og åbner ellers et nyt, og Terminal og Agent starter altid et andet, selvom et minimeret vindue kommer tilbage først. Midterklik åbner et nyt vindue. Træk et ikon langs docken for at flytte det; at trække en kørende app ind blandt de andre beholder den der. Højreklik for at beholde en app i docken, tage den ud eller afslutte den. Docken bliver ude, mens et workspace er tomt, og når workspace har et vindue, skjuler den sig, indtil pointeren når dens kant. Et fuldskærmsvindue skjuler den helt. Træk apps-knappen mod en anden kant af skærmen for at flytte docken derhen. Højreklik på den for _Position_ til at vælge en kant, _Layout_ til at indstille standardlayoutet, som _Appearance > Workspace Layout_ gør, og _Visibility_ til at beholde docken altid tændt, lade den første app skjule den eller beholde den altid skjult. `omarchy dock visibility always` indstiller det fra en terminal. Positionen er også under _Appearance > Dock > Dock Position_, og `omarchy dock position left` indstiller den fra en terminal. Apps, du beholder i docken, er falmede, mens de ikke kører. For at slå docken fra skal du bruge _Appearance > Dock > Dock Visibility > Disable Dock_ eller `omarchy dock visibility off`.

Nye workspaces, og alle dem, du ikke har givet deres eget layout med `Super + L`, bruger standardlayoutet. At ændre standarden nulstiller hvert workspace uden vinduer til den, mens et med vinduer på beholder det layout, det har. Et vindue, der er minimeret til docken, tæller stadig som et vindue på det workspace, det forlod. Vælg det under _Appearance > Workspace Layout_: Tiling, Floating eller Scrolling. `omarchy hyprland workspace layout default scrolling` indstiller det fra en terminal.

### Gruppering af vinduer

Vinduer kan grupperes ved hjælp af `Super + G`. Når du er i en gruppe, vil hvert vindue, du starter, mens den er aktiv, tilhøre gruppen. Du kan bevæge dig mellem disse grupperede vinduer ved hjælp af `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` for at gå direkte til grupperede vinduer i rækkefølge.

Du kan flytte et vindue ud af grupperingen med `Super + Alt + G` eller skille hele gruppen ad ved at trykke på `Super + G` igen. Endelig kan du flytte vinduer uden for gruppen ind i den med `Super + Alt + Arrows`.

### At poppe vinduer ud

Du kan poppe et vindue ud af dets workspace-tildeling med `Super + O`. Det fastgør det som et flydende vindue, der følger dig på ethvert workspace, du går til. Fantastisk til videoafspillere og lignende.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-workspace

Der er et særligt scratchpad-workspace i fuld størrelse, der lægger sig over det workspace, du aktuelt er på. Du tilgår det, der er på det, ved hjælp af `Super + S`, og du placerer vinduer der ved hjælp af `Super + Alt + S`.

Det fungerer godt til kontroller eller en terminal, du vil interagere hurtigt med uden at forlade det aktuelle workspace.

### Quake-konsol

Endelig er der en Quake-konsol i halv højde, der falder ned over det workspace, du aktuelt er på. Slå den til og fra med `Super + the key above Tab` (grave på US-layouts), og placer et vindue der ved hjælp af `Super + Shift + the key above Tab`.

Første gang den åbner, starter den din standardagent, eller beder dig om at vælge en, hvis du ikke har valgt en endnu. Mens konsollen kun indeholder et enkelt vindue, falder den ned som et centreret panel i stedet for at spænde over skærmen. Sæt en anden app på den, og den går tilbage til fuld bredde, så de to har plads til at sidde side om side.

For at flytte et vindue væk fra enten scratchpad eller konsollen skal du sende det direkte til et andet workspace med noget i retning af `Super + Shift + 1`.

### Det tager lidt tid at vænne sig til!

Det tager lidt tid at vænne sig til at navigere på dit skrivebord på denne måde, men når du gør det, bliver det svært at gå tilbage til en traditionel musestyret skrivebordsoplevelse!
