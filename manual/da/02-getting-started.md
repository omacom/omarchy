# Kom godt i gang

Omarchy installeres ved hjælp af en ISO. Du kan vælge mellem en installation på hele disken, som overtager hele drevet, eller en installation i ledig plads, som placerer Omarchy i den ikke-allokerede plads på et drev — det er sådan, du dual booter sammen med Windows eller et andet OS (se [installation med dual boot](50-dual-boot-install.md) — bemærk, at du først skal slå BitLocker fra i Windows). Uanset hvad er installationen altid fuldt krypteret, og muligheden med hele disken vil slette det valgte drev, så sørg for at tage en backup, før du bruger et eksisterende drev!

På en Apple Silicon Mac installerer du i stedet fra macOS, uden ISO eller USB-nøgle. Se [Omarchy til Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Download Omarchy-ISO'en](https://omarchy.org/) først, læg den på en USB-nøgle (brug [Rufus](https://rufus.ie/) på Windows, [balenaEtcher](https://etcher.balena.io/) på Mac eller [caligula](https://github.com/ifd3f/caligula) på Linux), og boot fra nøglen.

Der er tre ISO'er, så vælg den, der passer til din maskine:

- **x86** til pc'er med en Intel- eller AMD-processor.
- **ARM** til NVIDIA DGX Spark, RTX Spark-bærbare fra ASUS og Dell og Raspberry Pi 4.
- **Snapdragon** til bærbare med en Qualcomm Snapdragon-processor.

I det kinesiske fastland skal du i stedet downloade Kina-udgavens ISO'er fra [omarchy.cn](https://omarchy.cn/).

Omarchy understøtter Secure Boot, og du [sætter det op](48-security.md#secure-boot), når Omarchy er installeret. Selve USB-nøglen kan endnu ikke starte med det slået til, så slå **Secure Boot** fra i dine UEFI-indstillinger, før du booter fra nøglen, men lad **TPM 2.0** være slået til.

Er du ikke klar til at installere? Tryk på `Space` på installatørens velkomstskærm for at prøve det fulde Omarchy-skrivebord uden at røre ved dine diske. Din maskines hardware og drivere sættes op til sessionen, så du kan teste Wi-Fi, lyd, temaer og apps for alvor.

Besvar derefter konfigurationsspørgsmålene, og bekræft dem sådan her:

 ![install-config](images/install-config.webp)

Vælg derefter et drev til din installation, og læn dig tilbage og se installationsshowet. Det kan være færdigt på under et minut på de hurtigste moderne maskiner, men det bør ikke tage mere end 5 minutter, selv på en ældre computer.

 ![install-done](images/install-done.webp)

Nu er du klar til Omarchy!

### Brug et kablet tastatur eller et tastatur med 2.4ghz!

Krypteringen af hele disken vil ikke lade dig indtaste adgangskoden fra et Bluetooth-tastatur ved opstart. Ligesom du ikke kan bruge et Bluetooth-tastatur til at komme ind i BIOS på en pc. Du skal bruge et tastatur, der enten bruger en 2.4ghz-dongle eller et kabel (hvilket alligevel er meget rarere for latensen!). Jeg elsker personligt [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installation til en anden ejer

Hvis du sætter en maskine op til en anden — et familiemedlem, en ny medarbejder, en køber — bør du ikke besvare de personlige spørgsmål på deres vegne. Tryk på `Ctrl + C` på installatørens allerførste skærm (tastaturvalget), og Omarchy vil i stedet tilbyde at gøre maskinen klar til en anden ejer. Systemet installeres med det samme, men al den personlige opsætning — tastaturlayout, brugernavn, adgangskode — udskydes, indtil maskinen booter for første gang. Drevet er stadig krypteret, og den adgangskode, den nye ejer vælger ved den første boot, bliver også krypteringsadgangskoden. (En maskine, du allerede har brugt, kan også overdrages uden en geninstallation — se [nulstilling af computeren](48-security.md).)

### Uovervågede installationer

ISO'en kan også installere helt på egen hånd — intet tastatur, ingen guide — når den får sin konfiguration på et andet drev. Det er måden at behandle Omarchy som et basisimage til VM'er og flådemaskiner på. Se [uovervågede installationer](51-unattended-installs.md).

### Kryptering

Omarchy installeres altid med kryptering. Det er det sikre, ansvarlige valg for enhver computer, der overhovedet kan blive væk eller stjålet. Du vil ikke have, at nogen med adgang til din hardware skal kunne få fat i dine data!

Til en maskine, der skal boote, uden at nogen er der til at indtaste diskadgangskoden, som en fjernmaskine eller en, du har overladt til en agent, skal du i stedet slå [login uden adgangskode](48-security.md#passwordless-login) til.

### Sprog

Omarchy taler 50 sprog — det samme sæt som omarchy.org — og engelsk er standarden. For at skifte skal du åbne Omarchy-menuen og gå til _Opsætning > Region > Sprog_ eller køre `omarchy language <code>` i en terminal (`omarchy language list` viser koderne). Menuen, skrivebordet og Omarchys egne notifikationer skifter sprog med det samme, og alle programmer, du åbner bagefter, følger også med. Apps, der allerede var åbne, skifter, når du genstarter dem.

For at beholde sproget, men skrive datoer, tider, tal, penge, enheder og papirstørrelser på den måde, en anden region gør (engelsk med europæiske datoer og et 24-timers ur, for eksempel), skal du vælge en region under _Opsætning > Region > Formater_, hvor hvert valg viser et eksempel, eller køre `omarchy region formats <code>` (`omarchy region formats list` viser koderne). _Samme som sprog_ går tilbage til sprogets egne formater. Ligesom et sprogskift når det frem til de apps, du åbner bagefter.

Omarchy findes i to udgaver. Kina-udgaven har Omarchys Kina-spejle og apps, der virker i det kinesiske fastland i stedet for blokerede apps, med deres genvejstaster; den globale udgave er alt det andet. Installatøren vælger Kina-udgaven ud fra en tidszone i det kinesiske fastland. For at skifte skal du vælge _Kina_ eller _Global_ under _Opsætning > Region > Udgave_ eller køre `omarchy region set cn` eller `omarchy region set global`. Det tilføjer udgavens apps og genvejstaster og opdaterer systemet fra dens spejle med det samme; udviklerværktøjer som npm, pip og Go følger efter din næste genstart.

### Hjælp, hvis du sidder fast

Hvis du sidder fast, kan du som regel finde nogen, der er villig til at hjælpe, i kanalen _#omarchy-help_ på [fællesskabets Discord](https://omarchy.org/discord).
