# Mac-understøttelse

Omarchy kører på begge slags Mac, men de to installationer har ikke meget til fælles:

- **[Macs med Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 og MacBook Neo) installeres fra macOS, og Omarchy ligger side om side med macOS.
- **[Intel-Macs](#intel-macs)** installeres fra en USB-nøgle som en PC, og Omarchy erstatter macOS.

Fik du en besked om Omarchy Mac? Gå til [Fra Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy til Apple Silicon

Omarchy til Apple Silicon er en officiel Omacom-løsning. Den installeres ved siden af macOS, og du vælger mellem de to, når din Mac starter.

Den kører på disse Macs:

| Mac | Chips |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 og nyere Macs understøttes ikke endnu. Understøttelse af M4 testes på edge-kanalen og kommer som det næste. Installationsprogrammet tjekker din Mac, før det ændrer noget.

På enhver Mac med Apple Silicon, inklusive M4 og nyere, kan du køre Omarchy i en virtuel maskine med [Try Omarchy](https://github.com/omacom/try-omarchy).

### Hvad du skal bruge

- macOS 15 Sequoia eller nyere og en administratorkonto
- Ledig diskplads til Omarchy. Installationsprogrammet foreslår en størrelse og lader dig ændre den.
- En sikkerhedskopi af din Mac, strøm og en internetforbindelse. Installationen downloader adskillige gigabyte.

### Installation

Du installerer fra macOS. macOS bliver på disken, og der er ikke brug for et USB-drev.

1. Få fat i Omarchy Installer. Installer den enten med [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Eller download den fra [omarchy.org](https://omarchy.org/#install) og åbn den.

2. Kør installationsprogrammet. Det tjekker din Mac, viser dig planen og giver plads til Omarchy ved at formindske macOS-partitionen.
3. Når første fase er færdig, skal du afslutte opsætningen i macOS Recovery, sådan som installationsprogrammet guider dig igennem: luk ned, hold tænd/sluk-knappen nede, indtil "Loading startup options" vises, vælg Omarchy, og følg trinnene.
4. Ved første opstart skal du vælge den adgangskode, der krypterer Omarchys disk. Der findes ingen gendannelsesnøgle: hvis du glemmer adgangskoden, kan dine Omarchy-filer ikke gendannes.

### Skift mellem Omarchy og macOS

Luk ned, hold derefter tænd/sluk-knappen nede, indtil startindstillingerne vises, og vælg en af dem.

### Godt at vide

- På M1- og M2-MacBooks vækker du fra dvale ved at åbne låget eller trykke på tænd/sluk-knappen.
- Nye installationer starter på edge-[kanalen](47-updates.md#four-channels). Der findes en stabil kanal ligesom på enhver anden Omarchy-maskine: skift under _Update > Channel_ i Omarchy-menuen.
- Dyb dvale og Secure Boot er ikke tilgængelige på Macs med Apple Silicon.
- Spørgsmål eller problemer: spørg i [Discord](https://discord.gg/tXFUdasqhY).

[Installationsprogrammets README](https://github.com/omacom/omarchy-mac-installer#readme) dækker udgivelseskanaler, opdatering af installationsprogrammet og fjernelse af Omarchy.

## Intel-Macs

I en simpel test fik en MacBook Pro fra 2019 36 % bedre ydeevne bare ved at installere Omarchy.

![Den samme testsuite, der afslutter på 396 sekunder på macOS og 253 sekunder på Omarchy](images/macbook-omarchy.webp)

På en Intel-Mac skal Omarchy være det **eneste** installerede OS. Under installationen bliver drevet slettet, og macOS kan ikke længere startes. Du kan stadig gendanne macOS senere via Internet Recovery, hvis du har lyst.

### Installation på en Intel-Mac

Læs [Installation af Omarchy](02-getting-started.md) først, og hav din USB-nøgle med x86-ISO'en klar. Derefter er der to Mac-specifikke dele: at lade Mac'en starte fra USB og at starte fra nøglen.

#### 1. Deaktiver Secure Boot

Apples Secure Boot skal være slået fra for at starte både USB-nøglen og selve Omarchy:

1. Sluk din Mac.
2. Tænd den, og tryk _med det samme_ på `Cmd + R`, og hold det nede, indtil du ser indlæsningsskærmen komme frem.
3. Vælg din bruger, og indtast din adgangskode, hvis du bliver bedt om det.
4. Når du er på gendannelsesskærmen, skal du vælge _Utilities > Startup Security Utility_ i menulinjen.
5. Indtast din adgangskode, når du bliver bedt om at godkende.
6. Vælg **No Security** blandt indstillingerne for Secure Boot.
7. Vælg **Allow booting from external or removable media** blandt indstillingerne for External Boot.

#### 2. Start installationen

1. Sæt USB-nøglen i.
2. Genstart din Mac, og tryk _med det samme_ på `Option`, og hold det nede, indtil du ser en skærm med startenheder.
3. Vælg den orange EFI Boot-enhed.
4. Fortsæt med [installationen som normalt](02-getting-started.md).

Installationsprogrammet registrerer Mac-hardware og anvender automatisk de nødvendige rettelser:

- Broadcom Wi-Fi-drivere og -firmware.
- FaceTime HD-kameradriveren på maskiner med en Broadcom 1570. Dens firmware downloades fra Apple, når Mac'en er online, da installationsprogrammet fungerer offline.
- SPI-tastaturdriveren på de MacBook-modeller, der har brug for den, og en NVMe-rettelse til suspend på de samme modeller.

### Hvilke Intel-Macs fungerer, og hvor godt

Hvad der fungerer, afhænger mest af, hvilken Apple-sikkerhedschip Mac'en har.

| Mac | Model | Chip | Hvad du kan forvente |
| --- | --- | --- | --- |
| MacBook Pro 13 tommer (2011) | A1278 (MacBookPro8,1) | None | Sættes automatisk op |
| MacBook Pro 13 tommer (2016, to Thunderbolt 3-porte) | A1706 | T1 | Touch Bar og lyd fungerer ikke |
| MacBook Pro 13 tommer (2016, fire Thunderbolt 3-porte) | A1708 | T1 | Touch Bar og lyd fungerer ikke |
| MacBook Pro 15 tommer (2016) | A1707 | T1 | Touch Bar og lyd fungerer ikke |
| iMac (Retina 5K, 27 tommer, 2017) | A1419 | None | Se [nedenfor](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Sættes automatisk op |
| MacBook Pro 13 tommer (2018, fire Thunderbolt 3-porte) | A1989 | T2 | Sættes automatisk op |
| MacBook Pro 15 tommer (2018) | A1990 | T2 | Sættes automatisk op |
| MacBook Air (Retina, 13 tommer, 2018) | A1932 | T2 | Sættes automatisk op |
| Mac mini (2018) | A1998 | T2 | Sættes automatisk op |
| MacBook Pro 13 tommer (2019, to Thunderbolt 3-porte) | A2159 | T2 | Sættes automatisk op |
| MacBook Pro 13 tommer (2019, fire Thunderbolt 3-porte) | A2178 | T2 | Sættes automatisk op |
| MacBook Pro 15 tommer (2019) | A1990 | T2 | Sættes automatisk op |
| iMac (Retina 5K, 27 tommer, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Sættes automatisk op |
| MacBook Pro 13 tommer (2020, to Thunderbolt 3-porte) | A2265 | T2 | Sættes automatisk op |
| MacBook Pro 15 tommer (2020) | A1990 | T2 | Sættes automatisk op |

T1-chippen blev kun brugt i første generation af MacBook Pro-modeller med Touch Bar fra sidst i 2016. T2-chippen fulgte efter i 2017 og holdt, indtil overgangen til Apple Silicon i 2020.

På T2-modeller sætter installationsprogrammet automatisk den patchede `linux-t2`-kerne, T2-lydkonfigurationen, Apples Broadcom Wi-Fi/Bluetooth-firmware og blæserstyring via `t2fanrd` op. Touch Bar kører på kernens indbyggede Boot Camp-lignende understøttelse.

Fællesskabet arbejder hele tiden på de resterende huller, så hvis et af dem er et problem for dig, så slutt dig til #omarchy-on-other i [Discord](https://discord.gg/tXFUdasqhY) og se, om der findes en opdateret rettelse.

#### iMac Retina 5K (2017)

Den 27 tommer store iMac fra 2017 har ingen T2-chip, så installationsprogrammet sætter den op som de andre Intel-Macs. Den har disse kendte problemer:

- Skærmen kører ikke i dens oprindelige 5120×2880: panelet består af to fliser, og standarddriveren lyser kun den ene op.
- Lyd fungerer ikke.
- Lysstyrkekontrollen har ingen effekt.
- Dvale får maskinen til at hænge, og kun en sluk-og-tænd-cyklus får den tilbage.

En fællesskabspatcher til denne model retter skærm, lyd og lysstyrke: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### FaceTime HD-kameraet

To ting, du skal vide om det indbyggede kamera på Intel-Macs:

**Det fungerer først, når Mac'en har været online.** Kameraets firmware downloades fra Apple. Downloaden starter ved opstart og prøves igen hver 15. minut, mens netværket er problemet; hvis Apples fil har ændret sig, stopper den og venter på en Omarchy-opdatering. Hvis kameraet ikke vises:

| Kommando | Hvad den gør |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Siger, hvorfor downloaden mislykkedes |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Prøver downloaden igen |

Hvis downloaden er færdig, men kameraet stadig ikke er der, skal du genstarte for at indlæse driveren.

**Luk kamera-apps, før du går i dvaletilstand.** Kameradriveren får maskinen til at hænge, hvis den er indlæst, når Mac'en går i dvaletilstand, så Omarchy aflæser den først, og den kan ikke aflæses, mens en app har kameraet åbent. I så fald annulleres dvaletilstanden med en meddelelse, der navngiver appen: luk den, og gå i dvaletilstand igen. Det omfatter også automatisk dvaletilstand ved kritisk batteriniveau og suspend-then-hibernate, som afvises, før den går i suspend. Almindelig suspend afvises af selve driveren, mens kameraet er åbent, uden en meddelelse.

## Fra Omarchy Mac

Omarchy Mac, den tidligere Omarchy til Macs med Apple Silicon, er nu en del af Omarchy til Apple Silicon, og enhver Mac, der kørte den, understøttes. Din nuværende installation bliver ved med at køre, og dens systempakker opdateres stadig, men den får ikke flere Omarchy-opdateringer.

Der er ingen deadline og ingen opgradering på stedet: du tager en sikkerhedskopi, fjerner den gamle installation, installerer fra bunden og gendanner. Trin 2 til 5 foregår i macOS, så åbn denne side på din telefon, før du genstarter.

1. **Tag en sikkerhedskopi fra Omarchy, væk fra Mac'en.** Fjernelse af den gamle installation sletter den, og macOS kan ikke læse Omarchy-disken. Kopier din hjemmemappe til et eksternt drev eller en anden computer, inklusive SSH- og GPG-nøgler, browserprofiler og arbejde, der ikke er pushet. Gem din pakkeliste med `pacman -Qqe > ~/packages.txt`. Tag også en sikkerhedskopi af macOS, da både fjernelse og installation ændrer størrelsen på dens disk.
2. **Start din Mac i macOS.** Luk ned, hold tænd/sluk-knappen nede, indtil startindstillingerne vises, og vælg macOS.
3. **Installer Omarchy Installer** som vist i [Installation](#installing).
4. **Fjern den gamle installation.** Åbn Omarchy Installer, og vælg _Installation > Remove Omarchy_. Den viser, hvad den vil slette, og giver pladsen tilbage til macOS. Hvis den ikke genkender din installation, stopper den uden at ændre disken. Bed om hjælp i [Discord](https://discord.gg/tXFUdasqhY) i stedet for at slette partitioner manuelt, hvilket kan slette macOS.
5. **Installer Omarchy til Apple Silicon** med installationsprogrammet.
6. **Gendan dine filer.** Tag dine indstillinger tilbage et stykke ad gangen i stedet for at kopiere hele `~/.config` oven på de nye standardindstillinger, da gamle indstillinger kan tilsidesætte dem.
