# Mac-support

Omarchy kører på begge slags Mac, men de to installationer har ikke meget til fælles:

- **[Apple Silicon-Macs](#omarchy-for-apple-silicon)** (M1, M2, M3 og MacBook Neo) installeres fra macOS, og Omarchy bor ved siden af macOS.
- **[Intel-Macs](#intel-macs)** installeres fra en USB-nøgle ligesom en PC, og Omarchy erstatter macOS.

Har du fået en besked om Omarchy Mac? Gå til [Kommer du fra Omarchy Mac](#coming-from-omarchy-mac).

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

M4 og nyere Macs understøttes ikke endnu. M4-understøttelse er under test på edge-kanalen og kommer som det næste. Installationsprogrammet tjekker din Mac, før det ændrer noget.

På enhver Apple Silicon-Mac, herunder M4 og nyere, kan du køre Omarchy i en virtuel maskine med [Try Omarchy](https://github.com/omacom/try-omarchy).

### Det skal du bruge

- macOS 15 Sequoia eller nyere og en administratorkonto
- Ledig diskplads til Omarchy. Installationsprogrammet foreslår en størrelse og lader dig ændre den.
- En sikkerhedskopi af din Mac, strøm og en internetforbindelse. Installationen downloader flere gigabyte.

### Installation

Du installerer fra macOS. macOS bliver på disken, og der er ikke brug for et USB-drev.

1. Hent Omarchy Installer. Installer den enten med [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Eller download den fra [omarchy.org](https://omarchy.org/#install) og åbn den.

2. Kør installationsprogrammet. Det tjekker din Mac, viser dig planen og gør plads til Omarchy ved at formindske macOS-partitionen.
3. Når første trin er færdigt, skal du afslutte opsætningen i macOS Recovery, som installationsprogrammet guider dig igennem: luk ned, hold tænd/sluk-knappen nede, indtil "Loading startup options" vises, vælg Omarchy, og følg trinene.
4. Ved første opstart skal du vælge den adgangskode, der krypterer Omarchys disk. Der er ingen gendannelsesnøgle: Hvis du glemmer adgangskoden, kan dine Omarchy-filer ikke gendannes.

### Skift mellem Omarchy og macOS

Luk ned, hold derefter tænd/sluk-knappen nede, indtil startindstillingerne vises, og vælg en af dem.

### Godt at vide

- På M1- og M2-MacBooks skal du vække fra dvale ved at åbne låget eller trykke på tænd/sluk-knappen.
- Nye installationer starter på edge-[kanalen](47-updates.md#four-channels). Der findes en stabil kanal ligesom på enhver anden Omarchy-maskine: skift under _Update > Channel_ i Omarchy-menuen.
- Dvale og Secure Boot er ikke tilgængelige på Apple Silicon-Macs.
- Spørgsmål eller problemer: spørg i [Discord](https://discord.gg/tXFUdasqhY).

[Installationsprogrammets README](https://github.com/omacom/omarchy-mac-installer#readme) dækker udgivelseskanaler, opdatering af installationsprogrammet og fjernelse af Omarchy.

## Intel-Macs

I en simpel test blev en MacBook Pro fra 2019 36% hurtigere, bare ved at installere Omarchy.

![Den samme testsuite, der afslutter på 396 sekunder på macOS og 253 sekunder på Omarchy](images/macbook-omarchy.webp)

På en Intel-Mac skal Omarchy være det **eneste** installerede OS. Under installationen slettes drevet, og macOS vil ikke længere kunne startes. Du kan stadig gendanne macOS senere via Internet Recovery, hvis du vil.

### Installation på en Intel-Mac

Læs først [Installation af Omarchy](02-getting-started.md), og hav din USB-nøgle med x86-ISO'en klar. Derefter er der to Mac-specifikke dele: at lade Mac'en starte fra USB og at starte fra nøglen.

#### 1. Deaktiver Secure Boot

Apples Secure Boot skal være slået fra for at kunne starte både fra USB-nøglen og selve Omarchy:

1. Sluk din Mac.
2. Tænd den, og tryk _med det samme_ på `Cmd + R`, og hold dem nede, indtil du ser indlæsningsskærmen.
3. Vælg din bruger, og indtast din adgangskode, hvis du bliver bedt om det.
4. Når du er på gendannelsesskærmen, skal du vælge _Utilities > Startup Security Utility_ i menulinjen.
5. Indtast din adgangskode, når du bliver bedt om at godkende.
6. Vælg **No Security** blandt indstillingerne for Secure Boot.
7. Vælg **Allow booting from external or removable media** blandt indstillingerne for External Boot.

#### 2. Start installationen

1. Sæt USB-nøglen i.
2. Genstart din Mac, og tryk _med det samme_ på `Option`, og hold den nede, indtil du ser en skærm med startenheder.
3. Vælg den orange EFI Boot-enhed.
4. Fortsæt med [installationen som normalt](02-getting-started.md).

Installationsprogrammet registrerer Mac-hardware og anvender automatisk de nødvendige rettelser:

- Broadcom Wi-Fi-drivere og -firmware.
- FaceTime HD-kameradriveren på maskiner med en Broadcom 1570. Dens firmware downloades fra Apple, når Mac'en er online, da installationsprogrammet arbejder offline.
- SPI-tastaturdriveren på de MacBook-modeller, der har brug for den, og en rettelse til NVMe-dvale til de samme modeller.

### Hvilke Intel-Macs virker, og hvor godt

Hvad der virker, afhænger mest af, hvilken Apple-sikkerhedschip Mac'en har.

| Mac | Model | Chip | Hvad du kan forvente |
| --- | --- | --- | --- |
| MacBook Pro 13-tommer (2016, to Thunderbolt 3-porte) | A1706 | T1 | Touch Bar og lyd virker ikke |
| MacBook Pro 13-tommer (2016, fire Thunderbolt 3-porte) | A1708 | T1 | Touch Bar og lyd virker ikke |
| MacBook Pro 15-tommer (2016) | A1707 | T1 | Touch Bar og lyd virker ikke |
| iMac (Retina 5K, 27-tommer, 2017) | A1419 | Ingen | Se [nedenfor](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Sættes automatisk op |
| MacBook Pro 13-tommer (2018, fire Thunderbolt 3-porte) | A1989 | T2 | Sættes automatisk op |
| MacBook Pro 15-tommer (2018) | A1990 | T2 | Sættes automatisk op |
| MacBook Air (Retina, 13-tommer, 2018) | A1932 | T2 | Sættes automatisk op |
| Mac mini (2018) | A1998 | T2 | Sættes automatisk op |
| MacBook Pro 13-tommer (2019, to Thunderbolt 3-porte) | A2159 | T2 | Sættes automatisk op |
| MacBook Pro 13-tommer (2019, fire Thunderbolt 3-porte) | A2178 | T2 | Sættes automatisk op |
| MacBook Pro 15-tommer (2019) | A1990 | T2 | Sættes automatisk op |
| iMac (Retina 5K, 27-tommer, 2020) | A2115 (iMac20,1 og iMac20,2) | T2 | Sættes automatisk op |
| MacBook Pro 13-tommer (2020, to Thunderbolt 3-porte) | A2265 | T2 | Sættes automatisk op |
| MacBook Pro 15-tommer (2020) | A1990 | T2 | Sættes automatisk op |

T1-chippen blev kun brugt i første generation af MacBook Pro-modellerne med Touch Bar fra slutningen af 2016. T2-chippen fulgte i 2017 og holdt, indtil overgangen til Apple Silicon i 2020.

På T2-modeller sætter installationsprogrammet automatisk den patchede `linux-t2`-kerne, T2-lydkonfigurationen, Apples Broadcom Wi-Fi/Bluetooth-firmware og blæserstyring via `t2fanrd` op. Touch Bar kører på kernens indbyggede Boot Camp-lignende understøttelse.

Fællesskabet arbejder hele tiden på de resterende mangler, så hvis en af dem er et problem for dig, skal du deltage i #omarchy-on-other i [Discord](https://discord.gg/tXFUdasqhY) og se, om der findes en opdateret rettelse.

#### iMac Retina 5K (2017)

27-tommer iMac'en fra 2017 har ingen T2-chip, så installationsprogrammet sætter den op ligesom de andre Intel-Macs. Den har disse kendte problemer:

- Skærmen kører ikke ved dens oprindelige 5120×2880: panelet består af to fliser, og standarddriveren tænder kun den ene.
- Lyden virker ikke.
- Lysstyrkestyringen har ingen effekt.
- Dvale får maskinen til at hænge, og kun en genstart ved at slukke og tænde den igen får den tilbage.

En patcher fra fællesskabet til denne model retter skærm, lyd og lysstyrke: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### FaceTime HD-kameraet

To ting, du skal vide om det indbyggede kamera på Intel-Macs:

**Det virker først, når Mac'en har været online.** Kameraets firmware downloades fra Apple. Downloadet starter ved opstart og forsøges igen hver 15. minut, så længe netværket er problemet; hvis Apples fil har ændret sig, stopper det og venter på en Omarchy-opdatering. Hvis kameraet ikke vises:

| Kommando | Hvad den gør |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Fortæller, hvorfor downloadet mislykkedes |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Forsøger downloadet igen |

Hvis downloadet er færdigt, men kameraet stadig ikke er der, skal du genstarte for at indlæse driveren.

**Luk kamera-apps, før du går i dvale.** Kameradriveren får maskinen til at hænge, hvis den er indlæst, når Mac'en går i dvale, så Omarchy fjerner den først, og den kan ikke fjernes, mens en app har kameraet åbent. I så fald annulleres dvalen med en notifikation, der nævner appen: luk den, og gå i dvale igen. Det gælder også automatisk dvale ved kritisk batteri og suspend-then-hibernate, som afvises, før den suspenderes. Almindelig suspendering afvises af selve driveren, mens kameraet er åbent, uden en notifikation.

## Kommer du fra Omarchy Mac

Omarchy Mac, den tidligere Omarchy til Apple Silicon-Macs, er nu en del af Omarchy til Apple Silicon, og enhver Mac, der kørte den, understøttes. Din nuværende installation bliver ved med at køre, og dens systempakker opdateres stadig, men den får ikke flere Omarchy-opdateringer.

Der er ingen deadline og ingen opgradering på stedet: du sikkerhedskopierer, fjerner den gamle installation, installerer fra bunden og gendanner. Trin 2 til 5 foregår i macOS, så åbn denne side på din telefon, før du genstarter.

1. **Sikkerhedskopier fra Omarchy, væk fra Mac'en.** Fjernelse af den gamle installation sletter den, og macOS kan ikke læse Omarchy-disken. Kopier din hjemmemappe til et eksternt drev eller en anden computer, herunder SSH- og GPG-nøgler, browserprofiler og arbejde, der ikke er pushet. Gem din pakkeliste med `pacman -Qqe > ~/packages.txt`. Sikkerhedskopier også macOS, da både fjernelse og installation ændrer størrelsen på dens disk.
2. **Start din Mac i macOS.** Luk ned, hold tænd/sluk-knappen nede, indtil startindstillingerne vises, og vælg macOS.
3. **Installer Omarchy Installer** som vist i [Installation](#installing).
4. **Fjern den gamle installation.** Åbn Omarchy Installer, og vælg _Installation > Remove Omarchy_. Den viser, hvad den vil slette, og giver pladsen tilbage til macOS. Hvis den ikke genkender din installation, stopper den uden at ændre disken. Bed om hjælp i [Discord](https://discord.gg/tXFUdasqhY) i stedet for at slette partitioner manuelt, hvilket kan slette macOS.
5. **Installer Omarchy til Apple Silicon** med installationsprogrammet.
6. **Gendan dine filer.** Bring dine indstillinger tilbage lidt ad gangen i stedet for at kopiere hele `~/.config` over de nye standarder, da gamle indstillinger kan tilsidesætte dem.
