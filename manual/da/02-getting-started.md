# Installation af Omarchy

På en Apple Silicon Mac installerer du i stedet fra macOS, uden ISO eller USB-nøgle. Se [Omarchy til Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

På andre understøttede maskiner installeres Omarchy fra en USB-nøgle på under et minut på de hurtigste moderne maskiner og højst 5 minutter selv på en ældre computer. Installationen er altid fuldt krypteret, og en installation på hele disken sletter det valgte drev, så sørg for at tage en backup, før du bruger et eksisterende drev!

1. [Download Omarchy-ISO'en](https://omarchy.org/) til din maskine (se [hvilken ISO](#which-iso) nedenfor).
2. Læg den på en USB-nøgle. Brug [Rufus](https://rufus.ie/) på Windows, [balenaEtcher](https://etcher.balena.io/) på Mac eller [caligula](https://github.com/ifd3f/caligula) på Linux.
3. Slå **Secure Boot** fra i dine UEFI-indstillinger (den firmware-skærm, som ældre pc'er kalder BIOS), men lad **TPM 2.0** være slået til. Omarchy understøtter Secure Boot, men selve USB-nøglen kan bare ikke starte med det slået til endnu, så du [sætter det op](49-security.md#secure-boot), når Omarchy er installeret.
4. Start op fra nøglen.
5. Besvar konfigurationsspørgsmålene, og bekræft dem sådan her:

![Installationsprogrammets oversigtstabel over dine svar, med Ja og "Nej, ret det" nedenunder](images/install-config.webp)

6. Vælg et drev til din installation, og læn dig tilbage og se installationsshowet køre.

![Installationsprogrammet, der melder, at Omarchy blev installeret på 2.51 sekunder, med en Genstart nu-knap](images/install-done.webp)

Nu er du klar til Omarchy!

Er du ikke klar til at installere? Tryk på `Space` på installationsprogrammets velkomstskærm for at prøve hele Omarchy-skrivebordet uden at røre dine diske. Din maskines hardware og drivere sættes op til sessionen, så du kan teste Wi-Fi, lyd, temaer og apps for alvor.

### Hvilken ISO

Der findes tre ISO'er, så vælg den, der passer til din maskine:

- **x86** til pc'er med en Intel- eller AMD-processor.
- **ARM** til NVIDIA DGX Spark, RTX Spark-bærbare fra ASUS og Dell og Raspberry Pi 4.
- **Snapdragon** til bærbare med en Qualcomm Snapdragon-processor.

I Fastlandskina skal du i stedet downloade Kina-udgavens ISO'er fra [omarchy.cn](https://omarchy.cn/).

### Hele disken eller dual boot

Installationsprogrammet tilbyder to slags installation:

- En **installation på hele disken** overtager hele drevet og sletter det.
- En **installation i ledig plads** lægger Omarchy i den ikke-allokerede plads på et drev. Det er sådan, du dual booter ved siden af Windows eller et andet OS. Du skal først slå BitLocker fra i Windows. Se [dual-boot-installation](04-dual-boot-install.md).

### Brug et kablet eller 2.4ghz-tastatur!

Krypteringen af hele disken lader dig ikke indtaste adgangskoden fra et Bluetooth-tastatur ved opstart, ligesom du ikke kan bruge et Bluetooth-tastatur til at komme ind i BIOS på en pc. Du skal bruge et tastatur, der enten bruger en 2.4ghz-dongle eller et kabel (hvilket alligevel er meget rarere, når det gælder forsinkelse!). Jeg er personligt vild med [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installation til en anden ejer

Hvis du sætter en maskine op til en anden (et familiemedlem, en ny medarbejder, en køber), skal du ikke besvare de personlige spørgsmål på deres vegne. Tryk på `Ctrl + C` på installationsprogrammets allerførste skærm (tastaturvalget), og Omarchy vil i stedet tilbyde at forberede maskinen til en anden ejer.

Systemet installeres med det samme, men hele den personlige opsætning (tastaturlayout, brugernavn, adgangskode) udskydes, indtil maskinen starter for første gang. Drevet er stadig krypteret, og den adgangskode, den nye ejer vælger ved den første opstart, bliver også krypteringsadgangskoden.

En maskine, du allerede har brugt, kan også overdrages uden en geninstallation. Se [nulstilling af computeren](49-security.md).

### Uovervågede installationer

ISO'en kan også installere helt af sig selv, uden tastatur og uden guide, når den får sin konfiguration på et andet drev. Det er måden at behandle Omarchy som et basisimage til VM'er og maskinparker på. Se [uovervågede installationer](06-unattended-installs.md).

### Kryptering

Der er ingen mulighed for at installere uden kryptering. Det er det sikre, ansvarlige valg for enhver computer, der overhovedet kan blive væk eller stjålet. Du har ikke lyst til, at nogen med adgang til din hardware skal kunne få fat i dine data!

Til en maskine, der skal starte op, uden at nogen er der til at indtaste diskadgangskoden, som en fjernmaskine eller en, du har overladt til en agent, skal du i stedet slå [login uden adgangskode](49-security.md#passwordless-login) til.

### Sprog

Omarchy taler 50 sprog, det samme sæt som omarchy.org, og engelsk er standarden. For at skifte skal du åbne Omarchy-menuen og gå til _Opsætning > Region > Sprog_ eller køre `omarchy language <code>` i en terminal (`omarchy language list` viser koderne). Menuen, skrivebordet og Omarchys egne notifikationer skifter sprog med det samme, og alle apps, du åbner bagefter, følger også med. Apps, der allerede var åbne, skifter, når du genstarter dem.

![Omarchy-menuen, der skifter mellem engelsk, catalansk, græsk, polsk og singalesisk](images/language-menu.webp)

For at beholde sproget, men skrive datoer, tider, tal, penge, enheder og papirstørrelser, som en anden region gør det (engelsk med europæiske datoer og 24-timers ur, for eksempel), skal du vælge en region under _Opsætning > Region > Formater_, hvor hvert valg viser et eksempel, eller køre `omarchy region formats <code>` (`omarchy region formats list` viser koderne). _Samme som sprog_ går tilbage til sprogets egne formater. Ligesom et sprogskift når det frem til de apps, du åbner bagefter.

Omarchy findes i to udgaver. Kina-udgaven har Omarchys Kina-spejle (de servere, opdateringer downloades fra) og apps, der virker i Fastlandskina i stedet for blokerede, med deres genvejstaster. Den globale udgave er alt det andet. Installationsprogrammet vælger Kina-udgaven ud fra en fastlandskinesisk tidszone.

For at skifte skal du vælge _Kina_ eller _Global_ under _Opsætning > Region > Udgave_ eller køre `omarchy region set cn` eller `omarchy region set global`. Det tilføjer udgavens apps og genvejstaster og opdaterer systemet fra dens spejle med det samme; udviklerværktøjer som npm, pip og Go følger efter din næste genstart.

### Hjælp, hvis du sidder fast

Hvis du sidder fast, kan du som regel finde nogen, der vil hjælpe, i kanalen _#omarchy-help_ på [fællesskabets Discord](https://omarchy.org/discord).
