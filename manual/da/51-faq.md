# FAQ

Korte svar på de spørgsmål, folk stiller i de første uger, med et link til det kapitel, der har hele historien. Hvis noget er gået i stykker i stedet for at være ukendt, så se [Fejlfinding](50-troubleshooting.md).

## Første dag

### Hvordan åbner jeg menuen eller starter en app?

Tryk på `Super + Space`. Det åbner Omarchy-menuen, som også er appstarteren: begynd at skrive navnet på en app, og tryk på `Enter`. `Super + Alt + Space` viser hver app som et gitter. Se [vinduer og arbejdsområder](08-navigation.md).

### Hvordan lukker jeg et vindue?

`Super + W`. Se [vinduer og arbejdsområder](08-navigation.md) for at flytte, ændre størrelse og resten.

### Hvordan ser jeg alle genvejstasterne?

`Super + K` viser alle de vigtigste på skærmen. Se [genvejstaster](10-hotkeys.md) for den fulde oversigt.

### Hvordan installerer jeg en app?

Vælg _Installer > Pakke_ i Omarchy-menuen, og skriv dens navn. Hvis den ikke er der, så prøv _Installer > AUR_. Se [installation og fjernelse af software](17-other-packages.md).

### Hvordan slipper jeg af med al den ekstra software?

Hvis du ikke vil have programmer som Obsidian eller LibreOffice eller noget af det andet forudinstallerede, kan du meget nemt fjerne det:

- **Én pakke ad gangen:** kør _Fjern > Pakke_ for at se hver pakke, der er installeret. Vælg dem, du gerne vil fjerne, med `Tab`, og fjern derefter alt, du har valgt, med `Return`.
- **Webapps:** brug _Fjern > Webapp_ til at fjerne de forudinstallerede webapps, du ikke vil have.
- **Det hele på én gang:** kør _Fjern > Forudinstallerede_ for at feje alle de forudinstallerede ekstra ting (webapps, TUI'er og valgfrie programmer) ud på én gang. De genvejstaster, der startede dem, forsvinder med dem, så du står tilbage med en ren tavle af bindinger, du kan fylde med dine egne under _Opsætning > Tastatur > Tastebindinger_.

### Hvordan fortryder jeg en opdatering, der gik galt?

Start op igen i det snapshot, Omarchy tog før opdateringen. Se [systemsnapshots](48-system-snapshots.md).

### Hvordan ændrer jeg min adgangskode?

_Opdater > Adgangskode_ i Omarchy-menuen ændrer din loginadgangskode og diskadgangskoden sammen. Se [sikkerhed](49-security.md#changing-your-passwords).

### Hvordan kører jeg Omarchy ved siden af Windows?

Se [dual boot med Windows](04-dual-boot-install.md). For at køre Windows inde i Omarchy i stedet, se [Windows VM](24-windows-vm.md).

## Tastatur, ur og region

### Hvordan skifter jeg mellem tastaturlayout?

Vælg de layout, du vil have, under _Opsætning > Tastatur > Layout_ i Omarchy-menuen, tryk derefter på `Super + I` for at bladre igennem dem og `Super + Shift + I` for at gå tilbage. Den øverste bjælke viser dit nuværende layout, når du har mere end ét, og du kan også klikke på den for at skifte. Se [Tastatur, mus, pegefelt](35-keyboard-mouse-trackpad.md).

### Hvordan ændrer jeg urformatet til 12 timer?

Højreklik på uret i den øverste bjælke for at bladre igennem de almindelige formater, herunder 12-timers formaterne. Du kan også indstille formatet direkte:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Dette viser Søndag 10:55 AM.

### Hvordan ændrer jeg min tidszone?

Kør _Opsætning > Region > Tidszone_ i Omarchy-menuen, og vælg fra listen. Når du rejser, bemærker Omarchy, at den lokale tid er anderledes, og tilbyder at skifte. Hvis tidszonen er rigtig, men selve uret ikke går rigtigt, genstarter _Opdater > Tid_ tidssynkroniseringen for dig.

## Netværk og diske

### Hvordan ændrer jeg min DNS, deler min Wi-Fi eller tjekker min forbindelseshastighed?

DNS ligger under _Opsætning > Netværk > DNS_, _Opsætning > Netværk > QR Code_ viser en kode, en telefon kan scanne for at komme på din Wi-Fi, og _Udløser > Hastighedstest > Netværk_ måler din forbindelse. Se [netværk](36-networking.md).

### Hvordan tjekker jeg, hvor hurtig min disk er?

_Udløser > Hastighedstest > Disk_ måler live læse- og skrivehastighed på dit drev, eller `omarchy disk speedtest` fra terminalen.

## Printere og skærme

### Hvordan tilføjer jeg en printer?

Udskrivning er sat op og kører lige fra start, men printere på netværket dukker ikke op af sig selv, så du tilføjer hver enkelt selv:

1. Åbn _Printindstillinger_ fra appgitteret (`Super + Alt + Space`).
2. Vælg _Tilføj_, og giv den et øjeblik til at lede. En printer sat til via USB og de fleste netværksprintere bliver fundet for dig.
3. Hvis din ikke er på listen, så vælg _Netværksprinter > Internet Printing Protocol (ipp)_ og indtast dens adresse. Printerens eget display eller dens webside fortæller dig, hvad det er, som regel noget i retning af `192.168.1.50` med en kø på `ipp/print`.
4. Vælg _Videre_ og vælg en driver. En moderne printer fungerer bedst på den driverløse _IPP Everywhere_-profil, og en ældre vil have modellens egen driver.

Højreklik på en printer, og vælg _Sæt som standard_ for at vælge, hvilken en dine apps skal bruge først, og _Egenskaber_ til at indstille papirstørrelse, duplex og kvalitet.

Udskrivning til en PDF-fil fungerer helt uden nogen printer.

### Hvordan får jeg højttalerne + webcam til at virke på min Apple Studio Display?

Man skulle tro, at det hele bare virkede ved at sætte USB-C i, men det er desværre ikke tilfældet. Den løsning, jeg har fundet til at få det til at virke pålideligt, er at bruge [WJESOG DisplayPort + USB-A => USB-C-kablet](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Så virker højttalere og webcam som en drøm.

Lysstyrkekontrol til Apple-skærme (både Studio og XDR) er indbygget på de almindelige lysstyrketaster på tastaturet. Se [skærme](34-monitors.md#apple-displays).

## Filer

### Hvordan ændrer jeg, hvor screenshots eller skærmoptagelser gemmes?

Gemte screenshots går til `~/Pictures/Screenshots` som standard. For at bruge en anden mappe skal du tilføje dette til en fil under `~/.config/uwsm/env.d/` (som `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Du kan gøre det samme for skærmoptagelser ved at bruge `OMARCHY_SCREENRECORD_DIR`.

Omasnap, screenshotværktøjet, opretter automatisk sin screenshotmappe. Opret selv skærmoptagelsesmappen, og genstart derefter Omarchy, for at en af ændringerne kan træde i kraft.
