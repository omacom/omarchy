# Mac-støtte

Omarchy kjører på begge typer Mac, men de to installasjonene har lite til felles:

- **[Mac-er med Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 og MacBook Neo) installeres fra macOS, og Omarchy bor ved siden av macOS.
- **[Intel-Mac-er](#intel-macs)** installeres fra en USB-pinne som en PC, og Omarchy erstatter macOS.

Fikk du et varsel om Omarchy Mac? Gå til [Kommer du fra Omarchy Mac](#coming-from-omarchy-mac).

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

Mac-er med M4 og nyere støttes ikke ennå. Støtte for M4 testes på edge-kanalen og kommer som det neste. Installasjonsprogrammet sjekker Mac-en før det endrer noe.

På alle Mac-er med Apple Silicon, inkludert M4 og nyere, kan du kjøre Omarchy i en virtuell maskin med [Try Omarchy](https://github.com/omacom/try-omarchy).

### Det du trenger

- macOS 15 Sequoia eller nyere, og en administratorkonto
- Ledig diskplass til Omarchy. Installasjonsprogrammet foreslår en størrelse og lar deg endre den.
- En sikkerhetskopi av Mac-en, strøm og en internettforbindelse. Installasjonen laster ned flere gigabyte.

### Installasjon

Du installerer fra macOS. macOS blir værende på disken, og ingen USB-pinne er nødvendig.

1. Skaff deg Omarchy Installer. Enten installer den med [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Eller last den ned fra [omarchy.org](https://omarchy.org/#install) og åpne den.

2. Kjør installasjonsprogrammet. Det sjekker Mac-en, viser deg planen og frigjør plass til Omarchy ved å krympe macOS-partisjonen.
3. Når første trinn er ferdig, fullfør oppsettet i macOS Recovery, slik installasjonsprogrammet veileder deg gjennom: slå av, hold inne av/på-knappen til "Loading startup options" vises, velg Omarchy og følg trinnene.
4. Ved første oppstart velger du passordet som krypterer Omarchy-disken. Det finnes ingen gjenopprettingsnøkkel: Hvis du glemmer passordet, kan ikke Omarchy-filene dine gjenopprettes.

### Bytte mellom Omarchy og macOS

Slå av, hold deretter inne av/på-knappen til oppstartsalternativene vises, og velg ett.

### Nyttig å vite

- På M1- og M2-MacBook-er vekker du fra hvilemodus ved å åpne lokket eller trykke på av/på-knappen.
- Nye installasjoner starter på edge-[kanalen](47-updates.md#four-channels). Det finnes en stable-kanal som på alle andre Omarchy-maskiner: bytt under _Update > Channel_ i Omarchy-menyen.
- Dvalemodus og Secure Boot er ikke tilgjengelig på Mac-er med Apple Silicon.
- Spørsmål eller problemer: spør i [Discord](https://discord.gg/tXFUdasqhY).

[README-en til installasjonsprogrammet](https://github.com/omacom/omarchy-mac-installer#readme) dekker utgivelseskanaler, oppdatering av installasjonsprogrammet og fjerning av Omarchy.

## Intel-Mac-er

I en enkel test fikk en MacBook Pro fra 2019 36 % bedre ytelse bare ved å installere Omarchy.

![Den samme testpakken som fullfører på 396 sekunder på macOS og 253 sekunder på Omarchy](images/macbook-omarchy.webp)

På en Intel-Mac må Omarchy være det **eneste** operativsystemet som er installert. Under installasjonen tømmes disken, og macOS vil ikke lenger kunne startes. Du kan fortsatt gjenopprette macOS senere via Internet Recovery hvis du ønsker det.

### Installere på en Intel-Mac

Les [Installere Omarchy](02-getting-started.md) først, og ha USB-pinnen med x86-ISO-en klar. Deretter er det to Mac-spesifikke deler: å la Mac-en starte fra USB, og å starte fra pinnen.

#### 1. Slå av Secure Boot

Secure Boot fra Apple må være av for å starte både USB-pinnen og selve Omarchy:

1. Slå av Mac-en.
2. Slå den på og trykk _umiddelbart_ og hold inne `Cmd + R` til du ser lasteskjermen vises.
3. Velg brukeren din og skriv inn passordet hvis du blir bedt om det.
4. Når du er på gjenopprettingsskjermen, velger du _Utilities > Startup Security Utility_ fra menylinjen.
5. Skriv inn passordet når du blir bedt om å autentisere deg.
6. Velg **No Security** blant alternativene for Secure Boot.
7. Velg **Allow booting from external or removable media** blant alternativene for External Boot.

#### 2. Start installasjonen

1. Sett inn USB-pinnen.
2. Start Mac-en på nytt og trykk _umiddelbart_ og hold inne `Option` til du ser en skjerm med oppstartsenheter.
3. Velg den oransje EFI Boot-enheten.
4. Fortsett med [installasjonen som normalt](02-getting-started.md).

Installasjonsprogrammet oppdager Mac-maskinvare og bruker de nødvendige fiksene automatisk:

- Broadcom Wi-Fi-drivere og fastvare.
- FaceTime HD-kameradriveren på maskiner med en Broadcom 1570. Fastvaren lastes ned fra Apple når Mac-en er på nett, siden installasjonsprogrammet fungerer frakoblet.
- SPI-tastaturdriveren på MacBook-modellene som trenger den, og en NVMe-fiks for dvale på de samme modellene.

### Hvilke Intel-Mac-er fungerer, og hvor godt

Hva som fungerer, avhenger mest av hvilken sikkerhetsbrikke fra Apple Mac-en har.

| Mac | Modell | Brikke | Hva du kan forvente |
| --- | --- | --- | --- |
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

På T2-modeller setter installasjonsprogrammet automatisk opp den patchede `linux-t2`-kjernen, T2-lydkonfigurasjonen, Apples Broadcom Wi-Fi/Bluetooth-fastvare og viftestyring via `t2fanrd`. Touch Bar kjører på kjernens innebygde støtte i Boot Camp-stil.

Fellesskapet jobber hele tiden med de gjenværende hullene, så hvis ett av dem er et problem for deg, bli med i #omarchy-on-other i [Discord](https://discord.gg/tXFUdasqhY) og se om det finnes en oppdatert fiks.

#### iMac Retina 5K (2017)

27-tommers iMac-en fra 2017 har ingen T2-brikke, så installasjonsprogrammet setter den opp som de andre Intel-Mac-ene. Den har disse kjente problemene:

- Skjermen kjører ikke i den opprinnelige oppløsningen på 5120×2880: panelet består av to fliser, og standarddriveren lyser bare opp én.
- Lyd fungerer ikke.
- Lysstyrkekontrollen har ingen effekt.
- Hvilemodus henger maskinen, og bare det å slå den av og på igjen får den tilbake.

En fellesskapspatcher for denne modellen fikser skjerm, lyd og lysstyrke: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### FaceTime HD-kameraet

To ting du bør vite om det innebygde kameraet på Intel-Mac-er:

**Det fungerer bare når Mac-en har vært på nett.** Kamerafastvaren lastes ned fra Apple. Nedlastingen starter ved oppstart og prøves på nytt hvert 15. minutt mens nettverket er problemet; hvis Apples fil har endret seg, stopper den og venter på en Omarchy-oppdatering. Hvis kameraet ikke vises:

| Kommando | Hva den gjør |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Sier hvorfor nedlastingen mislyktes |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Prøver nedlastingen på nytt |

Hvis nedlastingen er ferdig, men kameraet fortsatt ikke er der, start på nytt for å laste driveren.

**Lukk kameraapper før du går i dvale.** Kameradriveren henger maskinen hvis den er lastet når Mac-en går i dvale, så Omarchy laster den ut først, og den kan ikke lastes ut mens en app har kameraet åpent. I så fall avbrytes dvalen med et varsel som navngir appen: lukk den og gå i dvale på nytt. Det gjelder også det å gå i dvale automatisk ved kritisk batterinivå, og suspend-then-hibernate, som avvises før den går i hvilemodus. Vanlig hvilemodus avvises av selve driveren mens kameraet er åpent, uten et varsel.

## Kommer du fra Omarchy Mac

Omarchy Mac, den tidligere Omarchy for Mac-er med Apple Silicon, er nå en del av Omarchy for Apple Silicon, og alle Mac-er som kjørte den, støttes. Den nåværende installasjonen din fortsetter å kjøre, og systempakkene oppdateres fortsatt, men den får ikke flere Omarchy-oppdateringer.

Det er ingen frist og ingen oppgradering på stedet: du sikkerhetskopierer, fjerner den gamle installasjonen, installerer på nytt og gjenoppretter. Trinn 2 til 5 skjer i macOS, så åpne denne siden på telefonen før du starter på nytt.

1. **Sikkerhetskopier fra Omarchy, vekk fra Mac-en.** Fjerning av den gamle installasjonen sletter den, og macOS kan ikke lese Omarchy-disken. Kopier hjemmemappen din til en ekstern disk eller en annen datamaskin, inkludert SSH- og GPG-nøkler, nettleserprofiler og arbeid som ikke er pushet. Lagre pakkelisten med `pacman -Qqe > ~/packages.txt`. Sikkerhetskopier macOS også, siden både fjerning og installasjon endrer størrelsen på disken.
2. **Start Mac-en i macOS.** Slå av, hold inne av/på-knappen til oppstartsalternativene vises, og velg macOS.
3. **Installer Omarchy Installer** som vist i [Installasjon](#installing).
4. **Fjern den gamle installasjonen.** Åpne Omarchy Installer og velg _Installation > Remove Omarchy_. Den viser hva den vil slette, og returnerer plassen til macOS. Hvis den ikke gjenkjenner installasjonen din, stopper den uten å endre disken. Be om hjelp i [Discord](https://discord.gg/tXFUdasqhY) i stedet for å slette partisjoner for hånd, noe som kan slette macOS.
5. **Installer Omarchy for Apple Silicon** med installasjonsprogrammet.
6. **Gjenopprett filene dine.** Ta innstillingene tilbake litt etter litt i stedet for å kopiere hele `~/.config` over de nye standardene, siden gamle innstillinger kan overstyre dem.
