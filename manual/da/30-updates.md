# Opdateringer

Omarchy og dine pakker holdes opdaterede via _Update > Omarchy_ i Omarchy-menuen (`Super + Space`).

Selve Omarchy installeres som almindelige pacman-pakker fra [Omarchy-pakkelageret](https://github.com/omacom-io/omarchy-pkgs), så en opdatering installerer [den nyeste Omarchy-udgivelse](https://github.com/omacom/omarchy/releases), kører eventuelle ventende migrationer for at bringe dit system i overensstemmelse med det nyeste og opdaterer alle systempakker fra [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) og [AUR](https://aur.archlinux.org/) (hvis du har installeret nogen AUR-pakker).

Når der kommer nye udgivelser, vises et ikon med en cirkelpil til højre for dit ur. Klik på det, og opdateringsprocessen går i gang.

![update-available](images/update-available.webp)

### Fire kanaler

Omarchy opdateres via fire kanaler: stable, RC, edge og dev. Nye installationer starter på stable-kanalen (edge på Apple Silicon, hvor du kan vælge stable under _Update > Channel_), som følger de [officielle udgivelser](https://github.com/omacom/omarchy/releases/) samt [det stabile Omarchy Arch-spejl](https://github.com/omacom-io/omarchy-mirror), der ligger en måned bagefter det nyeste, så vi kan fange eventuelle nye inkompatibiliteter, der kræver konfigurationsændringer, før de skaber problemer for folk.

Men hvis du gerne vil hjælpe med at spotte de potentielle problemer, kan du køre på edge-kanalen. Det får dine Omarchy-pakker til at følge de nyeste udviklingsbuilds og lader dig opdatere til de nyeste Arch-pakker, så snart de er tilgængelige. Du bør kun gøre dette, hvis du har erfaring med Linux og ved, hvordan man redder et system, der har problemer.

Før hver ny større udgivelse foretager vi den endelige validering via RC-kanalen. Hvis du er interesseret i at hjælpe med den sidste finpudsning, så kom og hæng ud i #omarchy-release-candidates på Discord.

Til sidst er der dev-kanalen, som forbinder Omarchy direkte med en git-udcheckning af kildekoden i `~/omarchy`, kombineret med edge-pakkerne. Du bør kun bruge denne kanal, hvis du er en erfaren Linux-bruger, arbejder direkte på Omarchy og er villig til at tolerere nedbrud.

Du kan skifte mellem kanaler med _Update > Channel_ fra Omarchy-menuen (eller `omarchy channel set <stable|rc|edge|dev>` i terminalen, med `omarchy channel current` for at se, hvor du er).

### Skift af kerner

Omarchy starter med sin egen `linux-omarchy`-kerne, men du kan have andre installeret ved siden af, f.eks. Arch' standard-`linux`-kerne eller et eksperimentelt build, du tester. Når der er mere end én, viser _Update > Kernel_ i Omarchy-menuen dem med et flueben ud for den, der starter som standard. Vælg en anden, indtast din adgangskode én gang, og så starter den efter næste genstart. De andre kerner bliver i startmenuen, så du stadig kan vælge en manuelt, hvis den nye standard giver dig problemer. I terminalen er det `omarchy kernel` for at se den aktuelle standard, `omarchy kernel list` for det, der er installeret, og `omarchy kernel set <kernel>` for at skifte.

### Firmwareopdateringer

Det er ikke kun dine pakker, der bliver forældede. Mange bærbare computere og perifere enheder leverer BIOS-, SSD- og dockfirmware via Linux Vendor Firmware Service, og _Update > Firmware_ i Omarchy-menuen henter og installerer det, din hardware har ventende. Den installerer `fwupd`, første gang du kører den. En hel del firmware kan kun skrives under en genstart, så bliv ikke overrasket, hvis du bliver bedt om en.

Når du skal ændre en indstilling i selve BIOS'en, holder du `Alt` i systemmenuen (`Super + Escape`), og _Reboot_ bliver til _Reboot to BIOS_, som genstarter direkte til firmwareopsætningen, uden at du skal ramme den rigtige tast ved opstart. Fra terminalen er det `omarchy system firmware`.

### Advarsel om direkte pacman/yay-opdateringer

Hvis du allerede kender Arch, fristes du måske til bare selv at køre `pacman -Syu` eller `yay -Syu`, men gør du det, går du glip af det snapshot, de migrationer og de konfigurationsopdateringer, som Omarchy kører sammen med nye pakker. Derfor stopper Omarchy faktisk en direkte systemopgradering og henviser dig til `omarchy update` i stedet. (Hvis du virkelig ved, hvad du laver, fortæller vagten dig, hvordan du omgår den for en enkelt transaktion.)

### Tilbagerulning af dårlige opdateringer

Hvis du nogensinde får et problem efter en opdatering, kan du rulle dit system tilbage til det snapshot, der blev taget før opdateringen. På nye installationer vælger du _System > Snapshots_ i Omarchy-menuen eller holder `Space` nede, mens maskinen starter, og vælger det snapshot fra før opdateringen. På ældre installationer, der starter med Limine, trykker du på en vilkårlig tast, når Limine starter, og vælger snapshot der. Se [systemsnapshots](47-system-snapshots.md) for at gøre et snapshot til dit system igen.

![bootloader](images/bootloader.webp)

Hvis dine konfigurationsfiler på en eller anden måde er blevet ødelagt, kan du også foretage en Omarchy-geninstallation med `omarchy reinstall` i terminalen. Det geninstallerer alle Omarchy-standardpakkerne, sætter dig på stable (edge på Apple Silicon) og nedgraderer alle pakker, der er for nye, og nulstiller alle konfigurationsfilerne. Bemærk, at alle dine brugerændringer af Omarchy-standarderne bliver overskrevet, når du gør dette!
