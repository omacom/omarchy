# Opdateringer

Ét menupunkt holder alt opdateret: _Opdater > Omarchy_ i Omarchy-menuen (`Super + Space`) eller `omarchy update` i terminalen. Det opdaterer selve Omarchy og alle pakker på systemet og tager først et [øjebliksbillede](48-system-snapshots.md), så en dårlig opdatering aldrig er mere end en genstart væk fra at blive fortrudt.

Når en ny udgivelse er ude, vises et cirkelpilikon til højre for dit ur. Klik på det, så starter opdateringsprocessen.

![Opdateringsikonet ved siden af uret i den øverste linje](images/update-available.webp)

### Hvad en opdatering gør

Selve Omarchy installeres som almindelige pacman-pakker (pacman er Archs pakkehåndtering) fra [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs). En opdatering:

1. Tager et øjebliksbillede af systemet, som det er.
2. Installerer [den nyeste Omarchy-udgivelse](https://github.com/omacom/omarchy/releases) og opdaterer alle systempakker fra [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Kører eventuelle ventende migrationer, de små scripts, der bringer din eksisterende opsætning på linje med den nye udgivelse.
4. Opdaterer pakker fra [AUR](https://aur.archlinux.org/), hvis du har installeret nogen.

### Opdater ikke direkte med pacman eller yay

Hvis du allerede kender Arch, kunne du blive fristet til bare selv at køre `pacman -Syu` eller `yay -Syu`. Men så går du glip af øjebliksbilledet, migrationerne og de konfigurationsopdateringer, som Omarchy kører sammen med nye pakker. Derfor stopper Omarchy en direkte systemopgradering og henviser dig i stedet til `omarchy update`. (Hvis du virkelig ved, hvad du gør, fortæller vagten dig, hvordan du omgår den for en enkelt transaktion.)

### Sådan ruller du dårlige opdateringer tilbage

Hvis du får et problem efter en opdatering, så rul systemet tilbage til det øjebliksbillede, der blev taget lige før den. Vælg _System > Øjebliksbilleder_ i Omarchy-menuen, eller hold `Space` nede, mens maskinen starter, og vælg øjebliksbilledet fra før opdateringen. På ældre installationer, der starter med Limine, skal du trykke på en vilkårlig tast, når Limine starter, og vælge øjebliksbilledet der. Se [systemøjebliksbilleder](48-system-snapshots.md) for hele fremgangsmåden, herunder hvad du skal gøre, når maskinen slet ikke vil starte.

Hvis det er dine konfigurationsfiler, der er ødelagt, snarere end opdateringen, så se [nulstilling til standardindstillingerne](44-dotfiles.md#resetting-to-the-defaults).

### Firmwareopdateringer

Dine pakker er ikke det eneste, der bliver forældet. Mange bærbare computere og perifere enheder leverer BIOS-, SSD- og dockfirmware gennem Linux Vendor Firmware Service, og _Opdater > Firmware_ i Omarchy-menuen henter og installerer alt, hvad din hardware har liggende og venter. Den installerer `fwupd`, første gang du kører den. Masser af firmware kan kun skrives under en genstart, så bliv ikke overrasket, hvis du bliver bedt om en.

Når du skal ændre en indstilling i selve BIOS, så hold `Alt` nede i systemmenuen (`Super + Escape`), og _Genstart_ bliver til _Genstart til BIOS_, som genstarter direkte til firmwareopsætningen uden at skulle ramme den rigtige tast ved opstart. Fra terminalen er det `omarchy system firmware`.

### Fire kanaler

En kanal afgør, hvor friske dine opdateringer er. De fleste bør blive på stable.

| Kanal | Hvad du får | Hvem den er til |
| --- | --- | --- |
| stable | De [officielle udgivelser](https://github.com/omacom/omarchy/releases/), plus det [stabile Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror), som ligger en måned bag de nyeste Arch-pakker, så nye inkompatibiliteter bliver opdaget, før de giver dig problemer | Alle. Nye installationer starter her (edge på Apple Silicon, hvor du kan vælge stable under _Opdater > Kanal_). |
| RC | Udgivelseskandidaten til den næste store udgivelse, til endelig validering | Alle, der vil hjælpe med den sidste finpudsning. Kom og hæng ud i #omarchy-release-candidates på Discord. |
| edge | De nyeste udviklingsbuilds af Omarchy og de nyeste Arch-pakker, så snart de er tilgængelige | Folk med erfaring med Linux, som ved, hvordan man redder et system, der har problemer, og som vil hjælpe med at opdage problemer tidligt. |
| dev | Omarchy forbundet direkte til et git-checkout af kildekoden i `~/omarchy`, kombineret med edge-pakkerne | Erfarne Linux-brugere, der arbejder direkte på Omarchy og er villige til at tolerere, at ting går i stykker. |

Skift mellem kanaler med _Opdater > Kanal_ fra Omarchy-menuen eller `omarchy channel set <stable|rc|edge|dev>` i terminalen, med `omarchy channel current` for at se, hvor du er.

### Skift af kerner

Kernen er kernen i Linux, den del, der taler med din hardware. Omarchy starter sin egen `linux-omarchy`-kerne, men du kan have andre installeret ved siden af den, f.eks. Archs standardkerne `linux` eller et eksperimentelt build, du tester.

Når der er mere end én, viser _Opdater > Kerne_ i Omarchy-menuen dem med et flueben ved siden af den, der starter som standard. Vælg en anden, indtast din adgangskode én gang, og så starter den efter næste genstart. De andre kerner bliver i opstartsmenuen, så du stadig kan vælge en manuelt, hvis den nye standard giver dig problemer.

I terminalen:

- `omarchy kernel` viser den aktuelle standard.
- `omarchy kernel list` viser, hvad der er installeret.
- `omarchy kernel set <kernel>` skifter.
