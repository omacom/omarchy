# FAQ

Korte svar på de spørgsmål, folk stiller i deres første uger, med et link til kapitlet med hele historien. Hvis noget er i stykker frem for ukendt, se [Fejlfinding](50-troubleshooting.md).

## Første dag

### Hvordan åbner jeg menuen eller starter en app?

Tryk på `Super + Space`. Det åbner Omarchy-menuen, som også er appstarteren: Begynd at skrive navnet på en app, og tryk på `Enter`. `Super + Alt + Space` viser hver app som et gitter. Se [vinduer og arbejdsområder](08-navigation.md).

### Hvordan lukker jeg et vindue?

`Super + W`. Se [vinduer og arbejdsområder](08-navigation.md) for flytning, ændring af størrelse og resten.

### Hvordan ser jeg alle genvejstasterne?

`Super + K` viser alle de vigtigste på skærmen. Se [genvejstaster](10-hotkeys.md) for den fulde oversigt.

### Hvordan installerer jeg en app?

Vælg _Install > Package_ i Omarchy-menuen, og skriv dens navn. Hvis den ikke er der, så prøv _Install > AUR_. Se [installation og fjernelse af software](17-other-packages.md).

### Hvordan slipper jeg af med alt det ekstra software?

Hvis du ikke vil have programmer som Obsidian eller LibreOffice eller noget af det andet forudinstallerede, kan du meget nemt fjerne det:

- **Én pakke ad gangen:** Kør _Remove > Package_ for at se hver pakke, der er installeret. Vælg dem, du gerne vil fjerne, med `Tab`, og fjern derefter alt, du har valgt, med `Return`.
- **Web apps:** Brug _Remove > Web App_ til at fjerne de forudinstallerede web apps, du ikke vil have.
- **Det hele på én gang:** Kør _Remove > Preinstalls_ for at feje alle de forudinstallerede ekstrating (web apps, TUI'er og valgfrie applikationer) ud i ét hug. Genvejstasterne, der startede dem, forsvinder med dem, så du står tilbage med en ren tavle af bindinger, du kan fylde med dine egne under _Setup > Keyboard > Keybindings_.

### Hvordan fortryder jeg en opdatering, der gik galt?

Start tilbage i det snapshot, Omarchy tog før opdateringen. Se [systemsnapshots](48-system-snapshots.md).

### Hvordan ændrer jeg min adgangskode?

_Update > Password_ i Omarchy-menuen ændrer din loginadgangskode og diskadgangskoden sammen. Se [sikkerhed](49-security.md#changing-your-passwords).

### Hvordan kører jeg Omarchy ved siden af Windows?

Se [dual boot med Windows](04-dual-boot-install.md). For at køre Windows inde i Omarchy i stedet, se [Windows VM](24-windows-vm.md).

## Tastatur, ur og region

### Hvordan skifter jeg mellem tastaturlayout?

Vælg de layout, du vil have, under _Setup > Keyboard > Keyboard Inputs_ i Omarchy-menuen, og tryk derefter på `Super + I` for at bladre igennem dem, og `Super + Shift + I` for at gå tilbage. Den øverste bjælke viser dit nuværende layout, når du har mere end ét, og du kan også klikke på den for at skifte. Se [Tastatur, Mus, Trackpad](35-keyboard-mouse-trackpad.md).

### Hvordan ændrer jeg urformatet til 12-timers?

Højreklik på uret i den øverste bjælke for at bladre gennem de almindelige formater, herunder 12-timersformaterne. Du kan også sætte formatet direkte:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Dette vil vise Søndag 10:55 AM.

### Hvordan ændrer jeg min tidszone?

Kør _Setup > Region > Timezone_ i Omarchy-menuen, og vælg fra listen. Hvis tidszonen er rigtig, men selve uret er driftet, genstarter _Update > Time_ tidssynkroniseringen for dig.

## Netværk og diske

### Hvordan ændrer jeg min DNS, deler min Wi-Fi eller tjekker min forbindelseshastighed?

DNS er under _Setup > Network > DNS_, _Setup > Network > QR Code_ viser en kode, en telefon kan scanne for at komme på din Wi-Fi, og _Trigger > Speed Test > Network Speed Test_ måler din forbindelse. Se [netværk](36-networking.md).

### Hvordan tjekker jeg, hvor hurtig min disk er?

_Trigger > Speed Test > Disk Speed Test_ måler live læse- og skrivehastighed på dit drev, eller `omarchy disk speedtest` fra terminalen.

## Printere og skærme

### Hvordan tilføjer jeg en printer?

Udskrivning er sat op og kører ud af boksen, men printere på netværket dukker ikke op af sig selv, så du tilføjer hver enkelt selv:

1. Åbn _Print Settings_ fra appgitteret (`Super + Alt + Space`).
2. Vælg _Add_, og giv den et øjeblik til at lede. En printer tilsluttet over USB og de fleste netværksprintere bliver fundet for dig.
3. Hvis din ikke er på listen, så vælg _Network Printer > Internet Printing Protocol (ipp)_ og indtast dens adresse. Printerens eget display eller dens webside vil fortælle dig, hvad det er, som regel noget i stil med `192.168.1.50` med en kø på `ipp/print`.
4. Vælg _Forward_, og vælg en driver. En moderne printer fungerer bedst på den driverløse _IPP Everywhere_-profil, og en ældre en vil have modellens egen driver.

Højreklik på en printer, og vælg _Set as Default_ for at vælge, hvilken en dine apps går til først, og _Properties_ for at sætte papirstørrelse, duplex og kvalitet.

Udskrivning til en PDF-fil fungerer helt uden nogen printer.

### Hvordan får jeg højttalerne + webkameraet til at virke på min Apple Studio Display?

Man skulle tro, at det hele bare virkede ved at tilslutte USB-C, men desværre er det ikke tilfældet. Den løsning, jeg har fundet til at få det til at virke pålideligt, er at bruge [WJESOG DisplayPort + USB-A => USB-C-kablet](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Så virker højttalere og webkamera som smurt.

Lysstyrkestyring til Apple-skærme (både Studio og XDR) er indbygget på de almindelige tastaturlysstyrketaster. Se [skærme](34-monitors.md#apple-displays).

## Filer

### Hvordan ændrer jeg, hvor screenshots eller skærmoptagelser gemmes?

Gemte screenshots går til `~/Pictures/Screenshots` som standard. For at bruge en anden mappe skal du tilføje dette til en fil under `~/.config/uwsm/env.d/` (som `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Du kan gøre det samme for skærmoptagelser ved at bruge `OMARCHY_SCREENRECORD_DIR`.

Omasnap, screenshotværktøjet, opretter automatisk sin screenshotmappe. Opret selv skærmoptagelsesmappen, og genstart derefter Omarchy, for at en af ændringerne kan træde i kraft.
