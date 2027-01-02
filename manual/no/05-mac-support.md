# Mac-støtte

Omarchy kjører på begge typer Mac, men de to installasjonene har lite til felles:

- **[Mac-er med Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 og MacBook Neo) installeres fra macOS, og Omarchy bor ved siden av macOS.
- **[Intel-Mac-er](#intel-macs)** installeres fra en USB-pinne som på en PC, og Omarchy erstatter macOS.

Har du fått et varsel om Omarchy Mac? Gå til [Kommer du fra Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy for Apple Silicon

Omarchy for Apple Silicon er en offisiell Omacom-løsning. Den installeres ved siden av macOS, og du velger mellom de to når Mac-en starter.

Den kjører på disse Mac-ene:

| Mac | Brikker |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 og nyere Mac-er støttes ikke ennå. M4-støtte testes på edge-kanalen og kommer som det neste. Installeringsprogrammet sjekker Mac-en din før det endrer noe.

På alle Mac-er med Apple Silicon, også M4 og nyere, kan du kjøre Omarchy i en virtuell maskin med [Try Omarchy](https://github.com/omacom/try-omarchy).

### Hva du trenger

- macOS 15 Sequoia eller nyere, og en administratorkonto
- Ledig diskplass til Omarchy. Installeringsprogrammet foreslår en størrelse og lar deg endre den.
- En sikkerhetskopi av Mac-en, strøm og en internettforbindelse. Installasjonen laster ned flere gigabyte.

### Installerer

Du installerer fra macOS. macOS blir liggende på disken, og du trenger ingen USB-stasjon.

1. Skaff Omarchy Installer. Enten installerer du den med [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Eller last den ned fra [omarchy.org](https://omarchy.org/#install) og åpne den.

2. Kjør installeringsprogrammet. Det sjekker Mac-en din, viser deg planen og frigjør plass til Omarchy ved å krympe macOS-partisjonen.
3. Når første trinn er ferdig, fullfører du oppsettet i macOS Recovery, slik installeringsprogrammet veileder deg gjennom: slå av, hold inne strømknappen til «Loading startup options» vises, velg Omarchy og følg trinnene.
4. Ved første oppstart velger du passordet som krypterer Omarchy-disken. Det finnes ingen gjenopprettingsnøkkel: hvis du glemmer passordet, kan ikke Omarchy-filene dine gjenopprettes.

### Veksle mellom Omarchy og macOS

Slå av, hold deretter inne strømknappen til oppstartsalternativene vises, og velg ett av dem.

### Godt å vite

- På M1- og M2-MacBook-er vekker du fra hvilemodus ved å åpne lokket eller trykke på strømknappen.
- Nye installasjoner starter på edge-[kanalen](47-updates.md#four-channels). Det finnes en stabil kanal som på alle andre Omarchy-maskiner: bytt under _Update > Channel_ i Omarchy-menyen.
- Dvalemodus og Secure Boot er ikke tilgjengelig på Mac-er med Apple Silicon.
- Spørsmål eller problemer: spør i [Discord](https://discord.gg/tXFUdasqhY).

[Installeringsprogrammets README](https://github.com/omacom/omarchy-mac-installer#readme) dekker utgivelseskanaler, oppdatering av installeringsprogrammet og fjerning av Omarchy.

## Intel-Mac-er

I en enkel test fikk en 2019 MacBook Pro 36 % bedre ytelse bare ved å installere Omarchy.

![Den samme testsuiten som blir ferdig på 396 sekunder på macOS og 253 sekunder på Omarchy](images/macbook-omarchy.webp)

På en Intel-Mac må Omarchy være det **eneste** operativsystemet som er installert. Under installasjonen tørkes stasjonen, og macOS vil ikke lenger være oppstartbart. Du kan likevel gjenopprette macOS senere via Internet Recovery hvis du vil.

### Installere på en Intel-Mac

Les [Installere Omarchy](02-getting-started.md) først, og ha USB-pinnen med x86-ISO-en klar. Så er det to Mac-spesifikke deler: å la Mac-en starte fra USB, og å starte fra pinnen.

#### 1. Deaktiver Secure Boot

Apples Secure Boot må være av for å starte både USB-pinnen og selve Omarchy:

1. Slå av Mac-en.
2. Slå den på og trykk og hold _umiddelbart_ `Cmd + R` til du ser lasteskjermen vises.
3. Velg brukeren din og skriv inn passordet ditt hvis du blir bedt om det.
4. Når du er på gjenopprettingsskjermen, velger du _Utilities > Startup Security Utility_ fra menylinjen.
5. Skriv inn passordet ditt når du blir bedt om å autentisere deg.
6. Velg **No Security** fra Secure Boot-alternativene.
7. Velg **Allow booting from external or removable media** fra External Boot-alternativene.

#### 2. Start installasjonen

1. Sett inn USB-pinnen.
2. Start Mac-en på nytt og trykk og hold _umiddelbart_ `Option` til du ser en skjerm med oppstartsenheter.
3. Velg den oransje EFI Boot-enheten.
4. Fortsett med å [installere som normalt](02-getting-started.md).

Installeringsprogrammet oppdager Mac-maskinvare og bruker de nødvendige fiksene automatisk:

- Broadcom Wi-Fi-drivere og fastvare.
- FaceTime HD-kameradriveren på maskiner med en Broadcom 1570. Fastvaren lastes ned fra Apple når Mac-en er på nett, siden installeringsprogrammet fungerer frakoblet.
- SPI-tastaturdriveren på MacBook-modellene som trenger den, og en NVMe-fiks for hvilemodus på de samme modellene.

### Hvilke Intel-Mac-er fungerer, og hvor godt

Hva som fungerer, avhenger mest av hvilken Apple-sikkerhetsbrikke Mac-en har.

| Mac | Modell | Brikke | Hva du kan forvente |
| --- | --- | --- | --- |
| MacBook Pro 13-tommers (2011) | A1278 (MacBookPro8,1) | Ingen | Settes opp automatisk |
| MacBook Pro 13-tommers (2016, to Thunderbolt 3-porter) | A1706 | T1 | Touch Bar og lyd fungerer ikke |
| MacBook Pro 13-tommers (2016, fire Thunderbolt 3-porter) | A1708 | T1 | Touch Bar og lyd fungerer ikke |
| MacBook Pro 15-tommers (2016) | A1707 | T1 | Touch Bar og lyd fungerer ikke |
| iMac (Retina 5K, 27-tommers, 2017) | A1419 | Ingen | Se [nedenfor](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Settes opp automatisk |
| MacBook Pro 13-tommers (2018, fire Thunderbolt 3-porter) | A1989 | T2 | Settes opp automatisk |
| MacBook Pro 15-tommers (2018) | A1990 | T2 | Settes opp automatisk |
| MacBook Air (Retina, 13-tommers, 2018) | A1932 | T2 | Settes opp automatisk |
| Mac mini (2018) | A1998 | T2 | Settes opp automatisk |
| MacBook Pro 13-tommers (2019, to Thunderbolt 3-porter) | A2159 | T2 | Settes opp automatisk |
| MacBook Pro 13-tommers (2019, fire Thunderbolt 3-porter) | A2178 | T2 | Settes opp automatisk |
| MacBook Pro 15-tommers (2019) | A1990 | T2 | Settes opp automatisk |
| iMac (Retina 5K, 27-tommers, 2020) | A2115 (iMac20,1 og iMac20,2) | T2 | Settes opp automatisk |
| MacBook Pro 13-tommers (2020, to Thunderbolt 3-porter) | A2265 | T2 | Settes opp automatisk |
| MacBook Pro 15-tommers (2020) | A1990 | T2 | Settes opp automatisk |

T1-brikken ble bare brukt i første generasjon MacBook Pro-modeller med Touch Bar, fra sent i 2016. T2-brikken fulgte i 2017 og varte til overgangen til Apple Silicon i 2020.

På T2-modeller setter installeringsprogrammet automatisk opp den lappede `linux-t2`-kjernen, T2-lydkonfigurasjonen, Apples Broadcom Wi-Fi/Bluetooth-fastvare og viftekontroll via `t2fanrd`. Touch Bar kjører på kjernens innebygde Boot Camp-aktige støtte.

Fellesskapet jobber hele tiden med de gjenstående hullene, så hvis ett av dem er et problem for deg, bli med i #omarchy-on-other i [Discord](https://discord.gg/tXFUdasqhY) og se om det finnes en oppdatert fiks.

#### iMac Retina 5K (2017)

27-tommers iMac-en fra 2017 har ingen T2-brikke, så installeringsprogrammet setter den opp som de andre Intel-Mac-ene. Den har disse kjente problemene:

- Skjermen kjører ikke på sin opprinnelige 5120×2880: panelet består av to fliser, og standarddriveren lyser bare opp én.
- Lyd fungerer ikke.
- Lysstyrkekontrollen har ingen effekt.
- Hvilemodus henger maskinen, og bare det å slå den av og på igjen får den tilbake.

En fellesskapslapper for denne modellen fikser skjerm, lyd og lysstyrke: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### FaceTime HD-kameraet

To ting å vite om det innebygde kameraet på Intel-Mac-er:

**Det fungerer først når Mac-en har vært på nett.** Kameraets fastvare lastes ned fra Apple. Nedlastingen starter ved oppstart og prøves på nytt hvert 15. minutt mens nettverket er problemet; hvis Apples fil har endret seg, stopper den og venter på en Omarchy-oppdatering. Hvis kameraet ikke dukker opp:

| Kommando | Hva den gjør |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Forteller hvorfor nedlastingen mislyktes |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Prøver nedlastingen på nytt |

Hvis nedlastingen ble ferdig, men kameraet fortsatt ikke er der, starter du på nytt for å laste driveren.

**Lukk kameraapper før du går i dvale.** Kameradriveren henger maskinen hvis den er lastet når Mac-en går i dvale, så Omarchy laster den ut først, og den kan ikke lastes ut mens en app har kameraet åpent. I så fall avbrytes dvalen med et varsel som navngir appen: lukk den og gå i dvale igjen. Det inkluderer å gå i dvale automatisk ved kritisk batteri, og hvile-så-dvale, som avvises før den går i hvile. Vanlig hvilemodus avvises av selve driveren mens kameraet er åpent, uten et varsel.

## Kommer du fra Omarchy Mac

Omarchy Mac, det tidligere Omarchy for Mac-er med Apple Silicon, er nå en del av Omarchy for Apple Silicon, og alle Mac-er som kjørte det, støttes. Den nåværende installasjonen din fortsetter å kjøre, og systempakkene dens oppdateres fortsatt, men den får ikke flere Omarchy-oppdateringer.

Det er ingen frist og ingen oppgradering på stedet: du sikkerhetskopierer, fjerner den gamle installasjonen, installerer ferskt og gjenoppretter. Trinn 2 til 5 skjer i macOS, så åpne denne siden på telefonen din før du starter på nytt.

1. **Sikkerhetskopier fra Omarchy, av Mac-en.** Å fjerne den gamle installasjonen sletter den, og macOS kan ikke lese Omarchy-disken. Kopier hjemmemappen din til en ekstern stasjon eller en annen datamaskin, inkludert SSH- og GPG-nøkler, nettleserprofiler og arbeid som ikke er pushet. Lagre pakkelisten din med `pacman -Qqe > ~/packages.txt`. Sikkerhetskopier macOS også, siden både fjerning og installering endrer størrelsen på disken.
2. **Start Mac-en i macOS.** Slå av, hold inne strømknappen til oppstartsalternativene vises, og velg macOS.
3. **Installer Omarchy Installer** som vist under [Installerer](#installing).
4. **Fjern den gamle installasjonen.** Åpne Omarchy Installer og velg _Installation > Remove Omarchy_. Den viser hva den vil slette, og gir plassen tilbake til macOS. Hvis den ikke gjenkjenner installasjonen din, stopper den uten å endre disken. Be om hjelp i [Discord](https://discord.gg/tXFUdasqhY) i stedet for å slette partisjoner for hånd, noe som kan slette macOS.
5. **Installer Omarchy for Apple Silicon** med installeringsprogrammet.
6. **Gjenopprett filene dine.** Hent innstillingene dine tilbake bit for bit i stedet for å kopiere hele `~/.config` over de nye standardene, siden gamle innstillinger kan overstyre dem.
