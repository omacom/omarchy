# FAQ

### Hvordan skifter jeg mellem tastaturlayouter?

Vælg de layouter, du vil have, under _Setup > Keyboard > Keyboard Inputs_ i Omarchy-menuen, og tryk derefter på `Super + I` for at bladre igennem dem og `Super + Shift + I` for at gå tilbage. Linjen viser dit aktuelle layout, når du har mere end ét, og du kan også klikke på det for at skifte. Se [Tastatur, mus, pegefelt](34-keyboard-mouse-trackpad.md) for mere.

### Hvordan ændrer jeg urformatet til 12-timers?

Højreklik på uret i linjen for at bladre igennem de almindelige formater, herunder 12-timersformaterne. Du kan også indstille formatet direkte:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Dette viser Søndag 10:55 AM.

### Hvordan ændrer jeg min tidszone?

Kør _Setup > Region > Timezone_ i Omarchy-menuen, og vælg fra listen. Hvis tidszonen er rigtig, men selve uret er skredet, genstarter _Update > Time_ tidssynkroniseringen for dig.

### Hvordan ændrer jeg min DNS, deler min Wi-Fi eller tjekker min forbindelseshastighed?

Det hele findes under [netværk](35-networking.md).

### Hvordan tjekker jeg, hvor hurtig min disk er?

_Trigger > Speed Test > Disk Speed Test_ måler aktuel læse- og skrivehastighed på dit drev, eller `omarchy disk speedtest` fra terminalen.

### Hvordan tilføjer jeg en printer?

Udskrivning er sat op og kører fra start, og du tilføjer selv hver printer fra _Print Settings_ i app-starteren (`Super + Alt + Space`).

Vælg _Add_, og giv den et øjeblik til at lede: en printer tilsluttet via USB, og de fleste netværksprintere, bliver fundet for dig. Hvis din ikke er på listen, så vælg _Network Printer > Internet Printing Protocol (ipp)_ og indtast dens adresse — printerens eget display eller dens webside fortæller dig, hvad det er, normalt noget i stil med `192.168.1.50` med en kø på `ipp/print`. _Forward_ tilbyder derefter en driver, hvor en moderne printer fungerer bedst med den driverløse _IPP Everywhere_-profil, og en ældre vil have modellens egen driver.

Højreklik på en printer, og vælg _Set as Default_ for at vælge, hvilken en dine apps går til først, og _Properties_ for at indstille papirstørrelse, duplex og kvalitet.

Automatisk opdagelse, hvor printere på netværket dukker op uden at blive tilføjet, er midlertidigt slået fra, mens det bliver omarbejdet, og det er derfor, det første trin ovenfor er dit i stedet for automatisk. Udskrivning til en PDF-fil fungerer helt uden en printer.

### Hvordan ændrer jeg, hvor screenshots eller skærmoptagelser gemmes?

Gemte screenshots går som standard til `~/Pictures/Screenshots`. For at bruge en anden mappe skal du tilføje dette til en fil under `~/.config/uwsm/env.d/` (som `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Du kan gøre det samme for skærmoptagelser med `OMARCHY_SCREENRECORD_DIR`.

Omasnap opretter automatisk sin screenshot-mappe. Opret selv mappen til skærmoptagelser, og genstart derefter Omarchy, for at en af miljøændringerne kan træde i kraft.

### Hvordan får jeg højttalerne + webkameraet til at fungere på min Apple Studio Display?

Man skulle tro, at det hele bare virkede ved at tilslutte USB C, men det er desværre ikke tilfældet. Den løsning, jeg har fundet til at få det til at fungere pålideligt, er at bruge [WJESOG DisplayPort + USB-A => USB-C-kablet](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Så fungerer højttalere og webcam som en drøm.

Husk, at du har indbygget styring af lysstyrke i Omarchy til Apple Displays (både Studio og XDR) med de almindelige lysstyrketaster på tastaturet.

### Hvordan slipper jeg af med al den ekstra software?

Hvis du ikke vil have programmer som Obsidian eller LibreOffice eller noget af det andet forudinstallerede, kan du meget nemt fjerne det.

Kør _Remove > Package_ for at se hver pakke, der er installeret. Derefter kan du vælge enhver pakke, du gerne vil fjerne, med tab og begynde at fjerne alt, hvad du har valgt, med return.

Og du kan bruge _Remove > Web App_ fra Omarchy-menuen til at fjerne enhver af de forudinstallerede webapps, du ikke vil have.

Eller kør _Remove > Preinstalls_ for at feje alle de forudinstallerede ekstra ting — webapps, TUI'er og valgfrie applikationer — ud på én gang. De genvejstaster, der startede dem, forsvinder med dem, så du står tilbage med en ren tavle af bindinger, som du kan fylde med dine egne i `~/.config/hypr/bindings.lua`.

---

For fejl og ødelagte ting, se [afsnittet om fejlfinding](45-troubleshooting.md).
