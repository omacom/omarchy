# Oppdateringer

Omarchy og pakkene dine holdes oppdatert via _Oppdater > Omarchy_ i Omarchy-menyen (`Super + Space`).

Omarchy selv installeres som vanlige pacman-pakker fra [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs), så en oppdatering installerer [den nyeste Omarchy-utgivelsen](https://github.com/omacom/omarchy/releases), kjører eventuelle ventende migrasjoner for å få systemet ditt i samsvar med det nyeste, og oppdaterer alle systempakker fra [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) og [AUR](https://aur.archlinux.org/) (hvis du har installert noen AUR-pakker).

Når nye utgivelser kommer, vises et sirkelpil-ikon til høyre for klokken din. Klikk på det, så starter oppdateringsprosessen.

![update-available](images/update-available.webp)

### Fire kanaler

Omarchy oppdateres langs fire kanaler: stable, RC, edge og dev. Nye installasjoner starter på stable-kanalen (edge på Apple Silicon, der du kan velge stable under _Oppdater > Kanal_), som følger de [offisielle utgivelsene](https://github.com/omacom/omarchy/releases/), samt [stable Omarchy Arch mirror](https://github.com/omacom-io/omarchy-mirror) som ligger én måned bak det nyeste, slik at vi kan fange opp eventuelle nye inkompatibiliteter som krever konfigurasjonsendringer før de skaper problemer for folk.

Men hvis du vil hjelpe til med å oppdage de potensielle problemene, kan du kjøre på edge-kanalen. Da vil Omarchy-pakkene dine følge de nyeste utviklingsbyggene, og du kan oppdatere til de nyeste Arch-pakkene så snart de er tilgjengelige. Du bør bare gjøre dette hvis du er erfaren med Linux og vet hvordan du gjenoppretter et system som har problemer.

Før hver ny større utgivelse gjør vi den endelige valideringen på RC-kanalen. Hvis du er interessert i å hjelpe til med den siste finpussen, kan du henge med i #omarchy-release-candidates på Discord.

Til slutt finnes dev-kanalen, som kobler Omarchy direkte til en git-utsjekk av kildekoden i `~/omarchy`, kombinert med edge-pakkene. Du bør bare bruke denne kanalen hvis du er en erfaren Linux-bruker, jobber direkte på Omarchy og er villig til å tåle at ting går i stykker.

Du kan bytte mellom kanaler med _Oppdater > Kanal_ i Omarchy-menyen (eller `omarchy channel set <stable|rc|edge|dev>` i terminalen, med `omarchy channel current` for å se hvor du er).

### Bytte kjerne

Omarchy starter med sin egen `linux-omarchy`-kjerne, men du kan ha andre installert ved siden av den, som standard Arch-kjernen `linux` eller et eksperimentelt bygg du tester. Når det finnes mer enn én, lister _Oppdater > Kjerne_ i Omarchy-menyen dem med en hake ved siden av den som starter som standard. Velg en annen, skriv inn passordet ditt én gang, så starter den etter neste omstart. De andre kjernene blir værende i oppstartsmenyen, så du kan fortsatt velge én manuelt hvis den nye standarden gir deg problemer. I terminalen bruker du `omarchy kernel` for å se gjeldende standard, `omarchy kernel list` for hva som er installert, og `omarchy kernel set <kernel>` for å bytte.

### Fastvareoppdateringer

Pakkene dine er ikke det eneste som blir utdatert. Mange bærbare datamaskiner og mye ekstrautstyr leverer BIOS-, SSD- og dokking-fastvare gjennom Linux Vendor Firmware Service, og _Oppdater > Fastvare_ i Omarchy-menyen henter og installerer det maskinvaren din venter på. Den installerer `fwupd` første gang du kjører den. Mye fastvare kan bare skrives under en omstart, så ikke bli overrasket hvis du blir bedt om en.

Når du må endre en innstilling i selve BIOS-en, holder du `Alt` inne i systemmenyen (`Super + Escape`), og _Start på nytt_ blir til _Start på nytt til BIOS_, som starter rett på nytt inn i fastvareoppsettet uten at du må treffe riktig tast ved oppstart. Fra terminalen bruker du `omarchy system firmware`.

### Advarsel om direkte pacman/yay-oppdateringer

Hvis du allerede kjenner Arch, kan du bli fristet til å bare kjøre `pacman -Syu` eller `yay -Syu` selv, men hvis du gjør det, går du glipp av øyeblikksbildet, migrasjonene og konfigurasjonsoppdateringene som Omarchy kjører sammen med nye pakker. Derfor vil Omarchy faktisk stoppe en direkte systemoppgradering og vise deg til `omarchy update` i stedet. (Hvis du virkelig vet hva du gjør, forteller vakten deg hvordan du omgår den for én enkelt transaksjon.)

### Rulle tilbake dårlige oppdateringer

Hvis du noen gang får et problem etter en oppdatering, kan du rulle tilbake systemet ditt til øyeblikksbildet som ble tatt før oppdateringen. På nye installasjoner velger du _System > Øyeblikksbilder_ i Omarchy-menyen, eller holder `Space` inne mens maskinen starter, og velger øyeblikksbildet fra før oppdateringen. På eldre installasjoner som starter med Limine, trykker du på en hvilken som helst tast når Limine starter og velger øyeblikksbildet der. Se [systemøyeblikksbilder](47-system-snapshots.md) for å gjøre et øyeblikksbilde til systemet ditt igjen.

![bootloader](images/bootloader.webp)

Hvis konfigurasjonsfilene dine på en eller annen måte har blitt ødelagt, kan du også installere Omarchy på nytt med `omarchy reinstall` i terminalen. Dette installerer alle standard Omarchy-pakkene på nytt, setter deg på stable (edge på Apple Silicon) og nedgraderer eventuelle pakker som er for nye, og tilbakestiller alle konfigurasjonsfilene. Merk at alle brukerendringene dine til Omarchy-standardene blir overskrevet når du gjør dette!
