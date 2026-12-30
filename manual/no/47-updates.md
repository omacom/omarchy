# Oppdateringer

Én menyoppføring holder alt oppdatert: _Oppdater > Omarchy_ i Omarchy-menyen (`Super + Space`), eller `omarchy update` i terminalen. Den oppdaterer selve Omarchy og alle pakkene på systemet, og tar først et [øyeblikksbilde](48-system-snapshots.md), så en dårlig oppdatering aldri er mer enn en omstart unna å bli angret.

Når en ny versjon er ute, vises et sirkelpilikon til høyre for klokken din. Klikk på det, så starter oppdateringsprosessen.

![Oppdateringsikonet ved siden av klokken i topplinjen](images/update-available.webp)

### Hva en oppdatering gjør

Selve Omarchy installeres som vanlige pacman-pakker (pacman er Archs pakkebehandler) fra [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs). En oppdatering:

1. Tar et øyeblikksbilde av systemet slik det er.
2. Installerer [den nyeste Omarchy-versjonen](https://github.com/omacom/omarchy/releases) og oppdaterer alle systempakkene fra [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Kjører eventuelle ventende migreringer, de små skriptene som bringer det eksisterende oppsettet ditt i tråd med den nye versjonen.
4. Oppdaterer pakker fra [AUR](https://aur.archlinux.org/), hvis du har installert noen derfra.

### Ikke oppdater direkte med pacman eller yay

Hvis du allerede kjenner Arch, fristes du kanskje til å bare kjøre `pacman -Syu` eller `yay -Syu` selv. Men da går du glipp av øyeblikksbildet, migreringene og konfigurasjonsoppdateringene som Omarchy kjører sammen med nye pakker. Derfor stopper Omarchy en direkte systemoppgradering og viser deg til `omarchy update` i stedet. (Hvis du virkelig vet hva du gjør, forteller sperren deg hvordan du omgår den for en enkelt transaksjon.)

### Å rulle tilbake dårlige oppdateringer

Hvis du får et problem etter en oppdatering, ruller du systemet tilbake til øyeblikksbildet som ble tatt rett før den. Velg _System > Øyeblikksbilder_ i Omarchy-menyen, eller hold inne `Space` mens maskinen starter, og velg øyeblikksbildet fra før oppdateringen. På eldre installasjoner som starter med Limine, trykker du en hvilken som helst tast mens Limine starter og velger øyeblikksbildet der. Se [systemøyeblikksbilder](48-system-snapshots.md) for hele fremgangsmåten, inkludert hva du gjør når maskinen ikke starter i det hele tatt.

Hvis det er konfigurasjonsfilene dine som er ødelagt, snarere enn oppdateringen, se [å tilbakestille til standardinnstillingene](44-dotfiles.md#resetting-to-the-defaults).

### Fastvareoppdateringer

Pakkene dine er ikke det eneste som blir utdatert. Mange bærbare datamaskiner og mye ekstrautstyr leverer BIOS-, SSD- og dokkingfastvare gjennom Linux Vendor Firmware Service, og _Oppdater > Fastvare_ i Omarchy-menyen henter og installerer det maskinvaren din venter på. Den installerer `fwupd` første gang du kjører den. Mye fastvare kan bare skrives under en omstart, så ikke bli overrasket om du blir bedt om en.

Når du må endre en innstilling i selve BIOS-en, holder du inne `Alt` i systemmenyen (`Super + Escape`), og _Start på nytt_ blir til _Start på nytt til BIOS_, som starter rett inn i fastvareoppsettet uten at du må treffe riktig tast ved oppstart. Fra terminalen er det `omarchy system firmware`.

### Fire kanaler

En kanal avgjør hvor ferske oppdateringene dine er. De fleste bør holde seg på stable.

| Kanal | Hva du får | Hvem den er for |
| --- | --- | --- |
| stable | [De offisielle versjonene](https://github.com/omacom/omarchy/releases/), pluss [stable Omarchy Arch mirror](https://github.com/omacom-io/omarchy-mirror), som ligger én måned bak de nyeste Arch-pakkene, så nye inkompatibiliteter oppdages før de skaper problemer for deg | Alle. Nye installasjoner starter her (edge på Apple Silicon, der du kan velge stable under _Oppdater > Kanal_). |
| RC | Utgivelseskandidaten til neste større versjon, for siste validering | Alle som vil hjelpe til med den siste finpussen. Kom og heng i #omarchy-release-candidates på Discord. |
| edge | De nyeste utviklingsbyggene av Omarchy, og de nyeste Arch-pakkene så snart de er tilgjengelige | Folk med erfaring med Linux som vet hvordan de gjenoppretter et system som har problemer, og som vil hjelpe til med å oppdage feil tidlig. |
| dev | Omarchy koblet direkte til en git-utsjekk av kildekoden i `~/omarchy`, kombinert med edge-pakkene | Erfarne Linux-brukere som jobber direkte på Omarchy, og som tåler at ting går i stykker. |

Bytt mellom kanaler med _Oppdater > Kanal_ fra Omarchy-menyen, eller `omarchy channel set <stable|rc|edge|dev>` i terminalen, med `omarchy channel current` for å se hvor du er.

### Å bytte kjerne

Kjernen er hjertet i Linux, den delen som snakker med maskinvaren din. Omarchy starter sin egen `linux-omarchy`-kjerne, men du kan ha andre installert ved siden av, som Archs standardkjerne `linux` eller et eksperimentelt bygg du tester.

Når det finnes mer enn én, viser _Oppdater > Kjerne_ i Omarchy-menyen dem med et hake ved den som starter som standard. Velg en annen, skriv inn passordet ditt én gang, så starter den etter neste omstart. De andre kjernene blir i oppstartsmenyen, så du kan fortsatt velge en manuelt hvis den nye standarden gir deg trøbbel.

I terminalen:

- `omarchy kernel` viser gjeldende standard.
- `omarchy kernel list` viser hva som er installert.
- `omarchy kernel set <kernel>` bytter.
