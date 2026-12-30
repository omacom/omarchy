# Ofte stilte spørsmål

Korte svar på spørsmålene folk stiller i løpet av de første ukene, med en lenke til kapitlet som forteller hele historien. Hvis noe er ødelagt og ikke bare ukjent, se [Feilsøking](50-troubleshooting.md).

## Første dag

### Hvordan åpner jeg menyen eller starter en app?

Trykk `Super + Space`. Det åpner Omarchy-menyen, som også er appstarteren: begynn å skrive navnet på en app og trykk `Enter`. `Super + Alt + Space` viser alle appene i et rutenett. Se [vinduer og arbeidsområder](08-navigation.md).

### Hvordan lukker jeg et vindu?

`Super + W`. Se [vinduer og arbeidsområder](08-navigation.md) for hvordan du flytter, endrer størrelse og resten.

### Hvordan ser jeg alle hurtigtastene?

`Super + K` viser alle de viktigste på skjermen. Se [hurtigtaster](10-hotkeys.md) for hele oversikten.

### Hvordan installerer jeg en app?

Velg _Install > Package_ i Omarchy-menyen og skriv navnet på den. Hvis den ikke er der, prøv _Install > AUR_. Se [installere og fjerne programvare](17-other-packages.md).

### Hvordan blir jeg kvitt all den ekstra programvaren?

Hvis du ikke vil ha programmer som Obsidian eller LibreOffice eller noe av det andre forhåndsinstallerte, kan du veldig enkelt fjerne det:

- **Én pakke om gangen:** kjør _Remove > Package_ for å se alle pakkene som er installert. Velg dem du vil fjerne med `Tab`, og fjern alt du har valgt med `Return`.
- **Webapper:** bruk _Remove > Web App_ for å fjerne alle forhåndsinstallerte webapper du ikke vil ha.
- **Alt på én gang:** kjør _Remove > Preinstalls_ for å feie ut alle forhåndsinstallerte tillegg (webapper, TUIs og valgfrie programmer) i én omgang. Hurtigtastene som startet dem, forsvinner sammen med dem, så du står igjen med blanke ark av tastebindinger som du kan fylle med dine egne under _Setup > Keyboard > Keybindings_.

### Hvordan angrer jeg en oppdatering som gikk galt?

Start opp igjen fra øyeblikksbildet Omarchy tok før oppdateringen. Se [systemøyeblikksbilder](48-system-snapshots.md).

### Hvordan endrer jeg passordet mitt?

_Update > Password_ i Omarchy-menyen endrer påloggingspassordet og diskpassordet ditt samtidig. Se [sikkerhet](49-security.md#changing-your-passwords).

### Hvordan kjører jeg Omarchy ved siden av Windows?

Se [dobbel oppstart med Windows](04-dual-boot-install.md). Hvis du heller vil kjøre Windows inne i Omarchy, se [Windows VM](24-windows-vm.md).

## Tastatur, klokke og region

### Hvordan bytter jeg mellom tastaturlayouter?

Velg layoutene du vil ha under _Setup > Keyboard > Layouts_ i Omarchy-menyen, og trykk deretter `Super + I` for å bla gjennom dem, og `Super + Shift + I` for å gå tilbake. Den øverste linjen viser gjeldende layout når du har mer enn én, og du kan også klikke på den for å bytte. Se [Tastatur, mus, styreflate](35-keyboard-mouse-trackpad.md).

### Hvordan endrer jeg klokkeformatet til 12-timers?

Høyreklikk på klokken i den øverste linjen for å bla gjennom de vanlige formatene, inkludert 12-timersformatene. Du kan også angi formatet direkte:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Dette viser søndag 10:55 AM.

### Hvordan endrer jeg tidssonen min?

Kjør _Setup > Region > Timezone_ i Omarchy-menyen og velg fra listen. Hvis tidssonen stemmer, men selve klokken har driftet, starter _Update > Time_ tidssynkroniseringen på nytt for deg.

## Nettverk og disker

### Hvordan endrer jeg DNS, deler Wi-Fi eller sjekker hastigheten på forbindelsen?

DNS finner du under _Setup > Network > DNS_, _Setup > Network > QR Code_ viser en kode en telefon kan skanne for å koble seg til Wi-Fi-en din, og _Trigger > Speed Test > Network_ måler forbindelsen din. Se [nettverk](36-networking.md).

### Hvordan sjekker jeg hvor rask disken min er?

_Trigger > Speed Test > Disk_ måler lese- og skrivehastigheten på disken din i sanntid, eller `omarchy disk speedtest` fra terminalen.

## Skrivere og skjermer

### Hvordan legger jeg til en skriver?

Utskrift er satt opp og kjører rett ut av boksen, men skrivere på nettverket dukker ikke opp av seg selv, så du legger til hver enkelt selv:

1. Åpne _Print Settings_ fra apprutenettet (`Super + Alt + Space`).
2. Velg _Add_ og gi den et øyeblikk til å lete. En skriver koblet til via USB, og de fleste nettverksskrivere, blir funnet for deg.
3. Hvis din ikke står på listen, velg _Network Printer > Internet Printing Protocol (ipp)_ og skriv inn adressen dens. Skriverens eget display eller nettsiden dens forteller deg hva det er, vanligvis noe sånt som `192.168.1.50` med en kø på `ipp/print`.
4. Velg _Forward_ og velg en driver. En moderne skriver fungerer best med den driverløse _IPP Everywhere_-profilen, og en eldre vil ha modellens egen driver.

Høyreklikk på en skriver og velg _Set as Default_ for å velge hvilken skriver appene dine skal gå til først, og _Properties_ for å angi papirstørrelse, tosidig utskrift og kvalitet.

Å skrive ut til en PDF-fil fungerer helt uten noen skriver.

### Hvordan får jeg høyttalerne + webkameraet til å fungere på Apple Studio Display-en min?

Du skulle tro at alt bare fungerte ved å koble til USB-C, men sånn er det dessverre ikke. Løsningen jeg har funnet for å få det til å fungere pålitelig, er å bruke [WJESOG DisplayPort + USB-A => USB-C-kabelen](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Da fungerer høyttalere og webkamera som en drøm.

Lysstyrken på Apple-skjermer (både Studio og XDR) styres innebygd, med de vanlige tastene for lysstyrke på tastaturet. Se [skjermer](34-monitors.md#apple-displays).

## Filer

### Hvordan endrer jeg hvor skjermbilder eller skjermopptak lagres?

Lagrede skjermbilder går til `~/Pictures/Screenshots` som standard. Hvis du vil bruke en annen mappe, legg dette til i en fil under `~/.config/uwsm/env.d/` (for eksempel `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Du kan gjøre det samme for skjermopptak med `OMARCHY_SCREENRECORD_DIR`.

Omasnap, verktøyet for skjermbilder, oppretter mappen for skjermbilder automatisk. Opprett mappen for skjermopptak selv, og start deretter Omarchy på nytt for at en av endringene skal tre i kraft.
