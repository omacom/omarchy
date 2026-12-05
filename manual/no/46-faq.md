# FAQ

### Hvordan bytter jeg mellom tastaturoppsett?

Velg oppsettene du vil ha under _Oppsett > Tastatur > Tastaturinndata_ i Omarchy-menyen, trykk deretter `Super + I` for å bla gjennom dem, og `Super + Shift + I` for å gå tilbake. Linjen viser gjeldende oppsett når du har mer enn ett, og du kan også klikke på den for å bytte. Se [Tastatur, mus, styreflate](34-keyboard-mouse-trackpad.md) for mer.

### Hvordan endrer jeg klokkeformatet til 12-timers?

Høyreklikk på klokken i linjen for å bla gjennom de vanlige formatene, inkludert 12-timersformatene. Du kan også angi formatet direkte:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Dette vil vise søndag 10:55 AM.

### Hvordan endrer jeg tidssonen min?

Kjør _Oppsett > Region > Tidssone_ i Omarchy-menyen og velg fra listen. Hvis tidssonen er riktig, men selve klokken har kommet ut av takt, starter _Oppdater > Tid_ tidssynkroniseringen på nytt for deg.

### Hvordan endrer jeg DNS-en min, deler Wi-Fi-en min eller sjekker tilkoblingshastigheten min?

Alt det finner du i [nettverk](35-networking.md).

### Hvordan sjekker jeg hvor rask disken min er?

_Utløser > Hastighetstest > Diskhastighetstest_ måler lese- og skrivehastighet i sanntid på disken din, eller `omarchy disk speedtest` fra terminalen.

### Hvordan legger jeg til en skriver?

Utskrift er satt opp og kjører rett ut av boksen, og du legger til hver skriver selv fra _Print Settings_ i programstarteren (`Super + Alt + Space`).

Velg _Legg til_, og gi den et øyeblikk til å lete: en skriver koblet til over USB, og de fleste nettverksskrivere, blir funnet for deg. Hvis din ikke er i listen, velger du _Nettverksskriver > Internet Printing Protocol (ipp)_ og skriver inn adressen dens — skriverens eget display eller nettsiden dens forteller deg hva det er, vanligvis noe som `192.168.1.50` med en kø på `ipp/print`. _Neste_ tilbyr deretter en driver, der en moderne skriver fungerer best med den driverløse _IPP Everywhere_-profilen og en eldre en vil ha modellens egen driver.

Høyreklikk på en skriver og velg _Sett som standard_ for å velge hvilken en appene dine bruker først, og _Egenskaper_ for å angi papirstørrelse, tosidig utskrift og kvalitet.

Automatisk oppdagelse, der skrivere på nettverket vises uten å bli lagt til, er midlertidig slått av mens den omarbeides, og det er derfor det første trinnet ovenfor er ditt i stedet for automatisk. Utskrift til en PDF-fil fungerer helt uten noen skriver.

### Hvordan endrer jeg hvor skjermbilder eller skjermopptak lagres?

Lagrede skjermbilder går til `~/Pictures/Screenshots` som standard. For å bruke en annen mappe legger du dette til i en fil under `~/.config/uwsm/env.d/` (som `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Du kan gjøre det samme for skjermopptak med `OMARCHY_SCREENRECORD_DIR`.

Omasnap oppretter skjermbildemappen sin automatisk. Opprett skjermopptaksmappen selv, og start deretter Omarchy på nytt for at en av disse miljøendringene skal tre i kraft.

### Hvordan får jeg høyttalerne + webkameraet til å fungere på min Apple Studio Display?

Man skulle tro at det bare skulle fungere ved å koble til USB C, men dessverre er det ikke tilfelle. Løsningen jeg har funnet for å få det til å fungere pålitelig, er å bruke [WJESOG DisplayPort + USB-A => USB-C-kabelen](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Da fungerer høyttalere og webkamera som en drøm.

Husk at du har innebygd lysstyrkekontroll i Omarchy for Apple-skjermene (både Studio og XDR) med de vanlige tastaturknappene for lysstyrke.

### Hvordan kvitter jeg meg med all den ekstra programvaren?

Hvis du ikke vil ha programmer som Obsidian eller LibreOffice eller noe av det andre forhåndsinstallerte, kan du veldig enkelt fjerne det.

Kjør _Fjern > Pakke_ for å se alle pakkene som er installert. Deretter kan du velge alle pakkene du vil fjerne med tab, og begynne å fjerne alt du har valgt med return.

Og du kan bruke _Fjern > Webapp_ fra Omarchy-menyen til å fjerne alle de forhåndsinstallerte webappene du ikke vil ha.

Eller kjør _Fjern > Forhåndsinstallerte_ for å feie ut alle de forhåndsinstallerte ekstratingene — webapper, TUI-er og valgfrie applikasjoner — i én omgang. Hurtigtastene som startet dem, forsvinner sammen med dem, så du sitter igjen med blanke ark av bindinger som du kan fylle med dine egne i `~/.config/hypr/bindings.lua`.

---

For feil og ødelagte ting, se [feilsøkingsdelen](45-troubleshooting.md).
