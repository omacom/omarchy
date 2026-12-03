# Mac-understøttelse

## Omarchy til Apple Silicon

Omarchy til Apple Silicon er en officiel Omacom-løsning, der først blev udgivet med Omarchy 4.5. Det installeres ved siden af macOS, og du vælger mellem de to, når din Mac starter.

Fik du en besked om Omarchy Mac? Gå til [Kommer du fra Omarchy Mac](#coming-from-omarchy-mac).

Det kører på disse Macs:

| Mac | Chips |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 og nyere Macs understøttes ikke endnu. Understøttelse af M4 er under test på edge-kanalen og kommer som det næste. Installationsprogrammet kontrollerer din Mac, før det ændrer noget.

På enhver Apple Silicon-Mac, herunder M4 og nyere, kan du køre Omarchy i en virtuel maskine med [Try Omarchy](https://github.com/omacom/try-omarchy).

### Det skal du bruge

- macOS 15 Sequoia eller nyere og en administratorkonto
- Ledig diskplads til Omarchy. Installationsprogrammet foreslår en størrelse og lader dig ændre den.
- En sikkerhedskopi af din Mac, strøm og en internetforbindelse. Installationen downloader flere gigabyte.

### Installation

Du installerer fra macOS. Installer Omarchy Installer med [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

Eller download Omarchy Installer fra [omarchy.org](https://omarchy.org/#install) og åbn den.

Installationsprogrammet kontrollerer din Mac, viser dig planen og gør plads til Omarchy ved at formindske macOS-partitionen. macOS bliver på disken, og der er ikke brug for et USB-drev. Når første trin er færdigt, guider det dig gennem at afslutte opsætningen i macOS Recovery: sluk, hold tænd/sluk-knappen nede, indtil "Loading startup options" vises, vælg Omarchy, og følg trinene.

Ved første opstart beder Omarchy om en adgangskode, der krypterer dens disk. Der findes ingen gendannelsesnøgle: hvis du glemmer adgangskoden, kan dine Omarchy-filer ikke gendannes.

For at skifte mellem Omarchy og macOS senere skal du slukke og derefter holde tænd/sluk-knappen nede, indtil startindstillingerne vises, og vælge en af dem.

### Kommer du fra Omarchy Mac

Omarchy Mac er nu en del af Omarchy til Apple Silicon, og alle Macs, der kørte det, understøttes. Din nuværende installation bliver ved med at køre, og dens systempakker opdateres stadig, men den får ikke flere Omarchy-opdateringer. Der er ingen deadline og ingen opgradering på stedet: du tager en sikkerhedskopi, fjerner den gamle installation, installerer fra bunden og gendanner. Trin 2 til 5 foregår i macOS, så åbn denne side på din telefon, før du genstarter.

1. **Tag en sikkerhedskopi fra Omarchy, væk fra din Mac.** Hvis du fjerner den gamle installation, slettes den, og macOS kan ikke læse Omarchy-disken. Kopiér din hjemmemappe til et eksternt drev eller en anden computer, herunder SSH- og GPG-nøgler, browserprofiler og arbejde, der ikke er pushet. Gem din pakkeliste med `pacman -Qqe > ~/packages.txt`. Tag også en sikkerhedskopi af macOS, da både fjernelse og installation ændrer størrelsen på dens disk.
2. **Start din Mac i macOS.** Sluk, hold tænd/sluk-knappen nede, indtil startindstillingerne vises, og vælg macOS.
3. **Installer Omarchy Installer** som vist i [Installation](#installing).
4. **Fjern den gamle installation.** Åbn Omarchy Installer, og vælg Installation > Remove Omarchy. Den viser, hvad den vil slette, og giver pladsen tilbage til macOS. Hvis den ikke genkender din installation, stopper den uden at ændre disken. Bed om hjælp i [Discord](https://discord.gg/tXFUdasqhY) i stedet for at slette partitioner manuelt, da det kan slette macOS.
5. **Installer Omarchy til Apple Silicon** med installationsprogrammet.
6. **Gendan dine filer.** Tag dine indstillinger tilbage et stykke ad gangen i stedet for at kopiere hele `~/.config` over de nye standardindstillinger, da gamle indstillinger kan tilsidesætte dem.

### Godt at vide

- På M1- og M2-MacBooks vågner du fra dvale ved at åbne låget eller trykke på tænd/sluk-knappen.
- Spørgsmål eller problemer: spørg i vores [Discord](https://discord.gg/tXFUdasqhY).

[Installationsprogrammets README](https://github.com/omacom/omarchy-mac-installer#readme) dækker udgivelseskanaler, opdatering af installationsprogrammet og fjernelse af Omarchy.

## Intel-Macs

I en simpel test kunne vi opnå en ydelsesforbedring på 36% på en MacBook Pro fra 2019 blot ved at installere Omarchy.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Installation af Omarchy på Mac

Omarchy understøtter i øjeblikket kun at være det **eneste** OS, der er installeret. Under installationen bliver drevet slettet, og MacOS kan ikke længere startes.

Du kan stadig gendanne det senere via Internet Recovery, hvis du vil.

I denne del antager vi, at du allerede har læst [Kom godt i gang](02-getting-started.md) og har dit USB-drev klar. Hvis du ikke har det, så gør det nu.

#### Deaktiver Secure Boot

Det er nødvendigt at deaktivere Apples Secure Boot for at kunne starte fra det bootbare USB-drev såvel som OS'et. For at deaktivere den skal du gøre følgende:

1. Sluk din Mac
2. Tænd den, og tryk _med det samme_ på Command-R og hold det nede, indtil du ser indlæsningsskærmen vises
3. Vælg din bruger, og indtast din adgangskode, hvis du bliver bedt om det
4. Når du er på gendannelsesskærmen, skal du vælge **Utilities > Startup Security Utility** i menulinjen
5. Indtast din adgangskode, når du bliver bedt om at godkende
6. Vælg "No Security" blandt indstillingerne for Secure Boot
7. Vælg "Allow booting from external or removable media" blandt indstillingerne for External Boot

#### Start installationen

1. Indsæt USB-drevet
2. Genstart din Mac, og tryk _med det samme_ på Option og hold den nede, indtil du ser en skærm med startenheder
3. Vælg den orange EFI Boot-enhed
4. Fortsæt med [installationen som normalt](02-getting-started.md)

Installationsprogrammet registrerer Mac-hardware og anvender automatisk de nødvendige rettelser: Broadcom Wi-Fi-drivere og -firmware, FaceTime HD-kameradriveren på maskiner med en Broadcom 1570 (dens firmware downloades fra Apple, når Mac'en er online, da installationsprogrammet fungerer offline), SPI-tastaturdriveren på de MacBook-modeller, der har brug for den, og en NVMe-rettelse til dvale på de samme modeller.

### Kendte begrænsninger

Medlemmer af fællesskabet arbejder konstant på løsninger på disse udfordringer, så hvis de er problematiske for dig, så deltag i #omarchy-on-other i vores [Discord](https://discord.gg/tXFUdasqhY) og se, om der findes opdaterede metoder til at løse dem.

#### FaceTime HD-kamera

Kameradriveren får maskinen til at hænge, hvis den er indlæst, når Mac'en går i dvale, så den aflastes først. Den kan ikke aflastes, mens en app har kameraet åbent, så dvalen annulleres med en meddelelse, der navngiver appen: luk den, og gå i dvale igen. Det gælder også automatisk dvale ved kritisk batteriniveau og suspend-then-hibernate, som afvises, før den går i slumre. Almindelig slumre afvises af selve driveren, mens kameraet er åbent, uden en meddelelse.

Kameraets firmware downloades fra Apple, så kameraet virker først, når Mac'en har været online. Downloadet starter ved opstart og prøves igen hver 15. minut, så længe netværket er problemet; hvis Apples fil har ændret sig, stopper det og venter på en Omarchy-opdatering. Hvis kameraet ikke vises, fortæller `journalctl -u facetimehd-firmware-fetcher` hvorfor, `sudo systemctl restart facetimehd-firmware-fetcher` prøver igen, og en genstart indlæser driveren, hvis downloadet er færdigt, men kameraet stadig ikke er der.

#### Enheder med T1-chip

Apple T1-chippen blev introduceret i slutningen af 2016 og blev udelukkende brugt i første generation af MacBook Pro-modellerne med Touch Bar.
- MacBook Pro 13-tommer (2016, to Thunderbolt 3-porte) – Model: A1706
- MacBook Pro 13-tommer (2016, fire Thunderbolt 3-porte) – Model: A1708
- MacBook Pro 15-tommer (2016) – Model: A1707

#### Kendte problemer

- Touch Bar fungerer ikke
- Lyden fungerer ikke

#### Enheder med T2-chip

Apple T2 Security Chip blev introduceret i 2017. T2-chippen blev udfaset med overgangen til Apple silicon (M-seriens chips) fra 2020.

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13-tommer (2018, fire Thunderbolt 3-porte) – Model: A1989
- MacBook Pro 15-tommer (2018) – Model: A1990
- MacBook Air (Retina, 13-tommer, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13-tommer (2019, to Thunderbolt 3-porte) – Model: A2159
- MacBook Pro 13-tommer (2019, fire Thunderbolt 3-porte) – Model: A2178
- MacBook Pro 15-tommer (2019) – Model: A1990
- iMac (Retina 5K, 27-tommer, 2020) – Model: A2115 (iMac20,1 og iMac20,2)
- MacBook Pro 13-tommer (2020, to Thunderbolt 3-porte) – Model: A2265
- MacBook Pro 15-tommer (2020) – Model: A1990

På disse modeller opsætter installationsprogrammet automatisk den patchede `linux-t2`-kerne, T2-lydkonfigurationen, Apples Broadcom Wi-Fi/Bluetooth-firmware og blæserstyring via `t2fanrd`. Touch Bar kører på kernens indbyggede Boot Camp-lignende understøttelse.

#### iMac Retina 5K (2017)

27-tommer iMac'en fra 2017 har ingen T2-chip, så installationsprogrammet opsætter den som de andre Intel-Macs.

- iMac (Retina 5K, 27-tommer, 2017) – Model: A1419

#### Kendte problemer

- Skærmen kører ikke ved dens oprindelige 5120×2880: panelet består af to fliser, og standarddriveren lyser kun den ene op
- Lyden fungerer ikke
- Lysstyrkestyringen har ingen effekt
- Dvale får maskinen til at hænge; kun en sluk-og-tænd-cyklus får den tilbage

En patcher fra fællesskabet til denne model retter skærm, lyd og lysstyrke: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
