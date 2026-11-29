# Navigation

Alt i Omarchy foregår via tastaturet — _ALT!_ Når systemet først starter, kan du bogstaveligt talt ikke foretage dig noget med musen alene. Men du kan trykke `Super + Space` for at åbne Omarchy Menu, og herfra kan du gøre stort set alt.

Men Omarchy-menuen er ikke engang ment som den primære måde at betjene systemet på det meste af tiden. Vi kan komme hurtigere frem end det! Alle de vigtigste applikationer er bundet direkte til individuelle genvejstaster. Du starter terminalen med `Super + Return` og en browser med `Super + Shift + Return`. Prøv at gøre det ene efter det andet, så vil du se magien ved Hyprlands fliseopdeling i aktion:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Du kan derefter trykke `Super + J` for at stable dem oven på hinanden i stedet for side om side:

 ![navigation-stacked](images/navigation-stacked.webp)

Tryk `Super + J` igen for at føre dem tilbage til deres positioner side om side. Prøv derefter `Super + Shift + Arrow Right`, mens du er i browseren, for at bytte vinduerne om.

Prøv nu `Super + Shift + T` for at starte aktivitetsovervågningen. Den vises som et svævende vindue med en titellinje, du kan trække i, og knapper til at minimere, maksimere, fliseopdele og lukke det. Ethvert svævende vindue får en, uanset hvor det er. Du kan fliseopdele det med dets fliseopdelingsknap eller `Super + T` (og trykke det igen for at gøre det svævende igen, da et fliseopdelt vindue ikke har nogen titellinje). Tryk nu `Super + Shift + F` for at åbne filhåndteringen. Du får en pæn opsætning med fire vinduer:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Du navigerer mellem det vindue, du vil have aktivt, med `Super + Arrow`. Det skifter fokus og flytter markøren til midten af den nye applikation. Ved kanten af en skærm fortsætter den til skærmen i den side.

Hvis du trykker `Super + Shift + 2`, flytter du den aktuelt fokuserede applikation over på det andet arbejdsområde. `Super + Shift + 1` flytter den tilbage. (Og `Super + Shift + Alt + 2` flytter den aktuelt fokuserede applikation over på det andet arbejdsområde uden at skifte til det).

Med mere end én skærm har hver skærm sine egne arbejdsområder 1 til 10. `Super + 2` går til det andet arbejdsområde på den skærm, du er på, og hver skærms øverste bjælke viser sine egne arbejdsområder og det, den viser. `Super + Tab` cykler gennem arbejdsområderne på den skærm, du er på. `Super + Shift + Ctrl + Arrows` flytter det vindue, du er på, til skærmen i den retning, over på det arbejdsområde, den viser, og `Super + Shift + Alt + Arrows` flytter det arbejdsområde, du er på, over til skærmen i den retning, hvor det får samme nummer, hvis det er ledigt. En skærm beholder sine arbejdsområder, når du trækker stikket ud: de slutter sig til en anden skærms, nummereret efter dem, den allerede har, og går tilbage til deres gamle numre, når skærmen vender tilbage.

Hvis du holder `Super` nede og bruger musen til at klikke på et vindue, kan du omarrangere, hvor det sidder. Hvis du holder `Super` nede og bruger højre museknap, kan du frit ændre vinduets størrelse.

Du lukker et vindue med `Super + W` eller `Super + Q` (og lukker alle vinduer med `Ctrl + Alt + Delete`).

Du kan også gå i fuld skærm med `Super + F` eller endda blot i fuld bredde (mens den øverste bjælke bevares) med `Super + Alt + F` eller i fuld skærm inden i et vindue med `Super + Ctrl + F` (godt til YouTube!).

### Dwindle vs. rullelayout

Omarchys standardlayout hedder dwindle. Det holder alle de vinduer, du åbner på et enkelt arbejdsområde, synlige hele tiden, selv hvis det må krympe dem.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Men du kan også vælge at gøre et arbejdsområde til rullelayoutet, hvor vinduer stilles op side om side ud over skærmens synlige kant. Eller du kan gøre det svævende, hvor vinduer overlapper frit, og du placerer dem selv.

At trykke `Super + L` gør et enkelt arbejdsområde svævende, at trykke igen gør det rullende, og et tredje tryk fører det tilbage til dwindle. `Super + Alt + L` går igennem dem den anden vej. Et vindue, der svæver alligevel — et, du har poppet ud med `Super + T`, eller en app, der altid åbner svævende — bliver ved med at svæve, når arbejdsområdet går tilbage til fliseopdeling. Den øverste bjælke markerer det arbejdsområde, du er på, med dets layout: en firkant for dwindle, en trekant for svævende og en cirkel for rullende. At klikke på det mærke cykler også layoutet, og det gør skærmtasten på bærbare, der har en, også.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valget er pr. arbejdsområde, og det bliver hængende. Så du kan beholde arbejdsområde 1 på dwindle til browsing og arbejdsområde 2 på rullende til kode, og de kommer tilbage på den måde efter en genstart.

Hvis du ønsker at bruge rullelayoutet som standard, kan du indstille det i `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Svævende arbejdsområder

Et svævende arbejdsområde fungerer som et traditionelt skrivebord: vinduer overlapper, og du flytter og tilpasser deres størrelse selv. Hvert vindue får en titellinje i dit temas farver med knapper til at minimere, maksimere, fliseopdele og lukke. `Super + M` minimerer også det fokuserede vindue. Et minimeret vindue venter i docken; klik på dets app for at hente det tilbage. Klik på et vindue for at bringe det frem. Tilpas dets størrelse fra en hvilken som helst kant eller et hvilket som helst hjørne. Dobbeltklik på en titellinje for at maksimere vinduet, mens den øverste bjælke holdes i syne, og igen for at få dets gamle størrelse tilbage. Chrome og andre Chromium-baserede browsere, Disks og Document Viewer springer titellinjen over og bruger deres eget hovedelement i stedet; `Super + Alt + F` maksimerer dem, og `Super + M` minimerer dem.

Hvert arbejdsområde har en dock med dine fastgjorte apps, alt det, der kører, og et gitter med hver eneste app bag apps-knappen, som `Super + Alt + Space` og _Apps_ i Omarchy-menuen også åbner. Højreklik på en app i gitteret, eller tryk `Delete`, for at afinstallere den. Klik på en app for at åbne den eller for at bringe dens vindue frem; klik igen for at cykle gennem dens vinduer. Files bringer kun et vindue tilbage fra det arbejdsområde, du er på, og åbner ellers et nyt, og Terminal og Agent starter altid en ny, selvom et minimeret vindue kommer tilbage først. Midterklik åbner et nyt vindue. Træk et ikon langs docken for at flytte det; at trække en kørende app ind blandt de andre beholder den der. Højreklik for at beholde en app i docken, tage den ud eller afslutte den. Docken bliver ude, mens et arbejdsområde er tomt, og når arbejdsområdet har et vindue, skjuler den sig, indtil pegepinden når dens kant. Et vindue i fuld skærm skjuler den helt. Træk apps-knappen mod en anden kant af skærmen for at flytte docken derhen. Højreklik på den for _Position_ til at vælge en kant, _Layout_ til at indstille standardlayoutet, som _Appearance > Workspace Layout_ gør, og _Visibility_ til at holde docken altid synlig, lade den første app skjule den eller holde den altid skjult. `omarchy dock visibility always` indstiller det fra en terminal. Positionen er også under _Appearance > Dock > Dock Position_, og `omarchy dock position left` indstiller den fra en terminal. Apps, du beholder i docken, er nedtonede, mens de ikke kører. For kun at beholde docken til svævende arbejdsområder skal du bruge _Appearance > Dock > Dock Only on Floating_ eller `omarchy dock tiling off`.

Nye arbejdsområder og alle dem, du ikke har givet deres eget layout med `Super + L`, bruger standardlayoutet. At ændre standarden nulstiller hvert arbejdsområde uden vinduer til den, mens et med vinduer på beholder det layout, det har. Et vindue, der er minimeret til docken, tæller stadig som et vindue på det arbejdsområde, det forlod. Vælg den under _Appearance > Workspace Layout_: Tiling, Floating eller Scrolling. `omarchy hyprland workspace layout default scrolling` indstiller den fra en terminal.

### Gruppering af vinduer

Vinduer kan grupperes med `Super + G`. Når du er i en gruppe, vil hvert vindue, du starter, mens den er aktiv, tilhøre gruppen. Du kan bevæge dig mellem disse grupperede vinduer med `Super + Ctrl + Arrow Left/Right` eller `Super + Alt + 1/2/3/4` for at gå direkte til de grupperede vinduer i rækkefølge.

Du kan flytte et vindue ud af grupperingen med `Super + Alt + G` eller opløse hele gruppen ved at trykke `Super + G` igen. Endelig kan du flytte vinduer uden for gruppen ind i den med `Super + Alt + Arrows`.

### At poppe vinduer ud

Du kan poppe et vindue ud af dets arbejdsområdeallokering med `Super + O`. Det fastgør det som et svævende vindue, der følger dig på et hvilket som helst arbejdsområde, du går til. Fantastisk til videoafspillere og lignende.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-arbejdsområde

Der er et særligt scratchpad-arbejdsområde i fuld størrelse, der lægger sig over et hvilket som helst arbejdsområde, du er på i øjeblikket. Du får adgang til det, der er på det, med `Super + S`, og du placerer vinduer der med `Super + Alt + S`.

Det fungerer godt til kontroller eller en terminal, du vil interagere hurtigt med uden at forlade det aktuelle arbejdsområde.

### Quake-konsol

Endelig er der en Quake-konsol i halv højde, der falder ned over et hvilket som helst arbejdsområde, du er på i øjeblikket. Slå den til og fra med `Super + the key above Tab` (accent grave på amerikanske layouts), og placer et vindue der med `Super + Shift + the key above Tab`.

Første gang den åbner, starter den din standardagent, eller beder dig vælge en, hvis du ikke har valgt en endnu. Mens konsollen kun indeholder et enkelt vindue, falder den ned som et centreret panel i stedet for at spænde over skærmen. Sæt en anden app på den, og den går tilbage til fuld bredde, så de to har plads til at sidde side om side.

For at flytte et vindue væk fra enten scratchpad'en eller konsollen skal du sende det direkte til et andet arbejdsområde med noget som `Super + Shift + 1`.

### Det kræver lidt tilvænning!

Det tager lidt tid at vænne sig til at navigere på dit skrivebord sådan her, men når du gør det, bliver det svært at gå tilbage til en traditionel musestyret skrivebordsoplevelse!
