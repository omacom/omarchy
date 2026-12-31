# Uppdateringar

Ett enda menyval håller allt aktuellt: _Uppdatera > Omarchy_ i Omarchy-menyn (`Super + Space`), eller `omarchy update` i terminalen. Det uppdaterar själva Omarchy och varje paket på systemet, och tar först en [ögonblicksbild](48-system-snapshots.md), så att en dålig uppdatering aldrig är mer än en omstart bort från att ångras.

När en ny release finns ute visas en ikon med en cirkelpil till höger om din klocka. Klicka på den så startar uppdateringsprocessen.

![Uppdateringsikonen bredvid klockan i den övre panelen](images/update-available.webp)

### Vad en uppdatering gör

Omarchy självt installeras som vanliga pacman-paket (pacman är Archs pakethanterare) från [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs). En uppdatering:

1. Tar en ögonblicksbild av systemet som det är.
2. Installerar [den senaste Omarchy-releasen](https://github.com/omacom/omarchy/releases) och uppdaterar alla systempaket från [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Kör eventuella väntande migrationer, de små skripten som för din befintliga installation i linje med den nya releasen.
4. Uppdaterar paket från [AUR](https://aur.archlinux.org/), om du har installerat några.

### Uppdatera inte med pacman eller yay direkt

Om du redan är bekant med Arch kanske du frestas att bara köra `pacman -Syu` eller `yay -Syu` själv. Men då skulle du missa ögonblicksbilden, migrationerna och konfigurationsuppdateringarna som Omarchy kör tillsammans med nya paket. Därför stoppar Omarchy en direkt systemuppgradering och pekar dig i stället mot `omarchy update`. (Om du verkligen vet vad du gör kommer skyddet att tala om för dig hur du kringgår det för en enda transaktion.)

### Rulla tillbaka dåliga uppdateringar

Om du får problem efter en uppdatering, rulla tillbaka systemet till ögonblicksbilden som togs precis innan den. Välj _System > Ögonblicksbilder_ i Omarchy-menyn, eller håll ned `Space` medan datorn startar, och välj ögonblicksbilden från före uppdateringen. På äldre installationer som startar med Limine, tryck på valfri tangent när Limine startar och välj ögonblicksbilden där. Se [systemögonblicksbilder](48-system-snapshots.md) för hela proceduren, inklusive vad du ska göra när datorn inte startar alls.

Om det är dina konfigurationsfiler som är trasiga snarare än uppdateringen, se [återställa till standardinställningarna](44-dotfiles.md#resetting-to-the-defaults).

### Firmware-uppdateringar

Dina paket är inte det enda som blir föråldrat. Många bärbara datorer och kringutrustning levererar BIOS-, SSD- och dockningsfirmware via Linux Vendor Firmware Service, och _Uppdatera > Firmware_ i Omarchy-menyn hämtar och installerar allt som din hårdvara har som väntar. Den installerar `fwupd` första gången du kör den. Mycket firmware kan bara skrivas under en omstart, så bli inte förvånad om du blir ombedd att starta om.

När du behöver ändra en inställning i själva BIOS, håll ned `Alt` i systemmenyn (`Super + Escape`) så förvandlas _Starta om_ till _Starta om till BIOS_, som startar om direkt till firmware-inställningarna utan att du behöver pricka rätt tangent vid start. Från terminalen är det `omarchy system firmware`.

### Fyra kanaler

En kanal avgör hur färska dina uppdateringar är. De flesta bör stanna på stable.

| Kanal | Vad du får | Vem den är för |
| --- | --- | --- |
| stable | De [officiella releaserna](https://github.com/omacom/omarchy/releases/), plus den [stabila Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror), som ligger en månad efter de senaste Arch-paketen så att nya inkompatibiliteter hinner upptäckas innan de orsakar problem för dig | Alla. Nya installationer börjar här (edge på Apple Silicon, där du kan välja stable under _Uppdatera > Kanal_). |
| RC | Release candidate för nästa större release, för slutlig validering | Alla som vill hjälpa till med den sista finputsningen. Kom och häng i #omarchy-release-candidates på Discord. |
| edge | De senaste utvecklingsbyggena av Omarchy, och de senaste Arch-paketen så snart de finns tillgängliga | Personer med erfarenhet av Linux som vet hur man återställer ett system som har problem, och som vill hjälpa till att upptäcka problem tidigt. |
| dev | Omarchy länkat direkt till en git-checkout av källkoden i `~/omarchy`, kombinerat med edge-paketen | Erfarna Linux-användare som arbetar direkt med Omarchy, och som är beredda att tolerera att saker går sönder. |

Byt mellan kanaler med _Uppdatera > Kanal_ i Omarchy-menyn, eller `omarchy channel set <stable|rc|edge|dev>` i terminalen, med `omarchy channel current` för att se var du befinner dig.

### Byta kärna

Kärnan är Linux kärna, den del som pratar med din hårdvara. Omarchy startar med sin egen `linux-omarchy`-kärna, men du kan ha andra installerade bredvid den, som Archs standardkärna `linux` eller ett experimentellt bygge som du testar.

När det finns fler än en listar _Uppdatera > Kärna_ i Omarchy-menyn dem med en bock bredvid den som startas som standard. Välj en annan, ange ditt lösenord en gång, så startar den efter nästa omstart. De andra kärnorna finns kvar i startmenyn, så du kan fortfarande välja en för hand om den nya standardkärnan ger dig problem.

I terminalen:

- `omarchy kernel` visar den aktuella standardkärnan.
- `omarchy kernel list` visar vad som är installerat.
- `omarchy kernel set <kernel>` byter.
