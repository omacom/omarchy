# Uppdateringar

Omarchy och dina paket hålls uppdaterade via _Update > Omarchy_ i Omarchy-menyn (`Super + Space`).

Omarchy självt installeras som vanliga pacman-paket från [Omarchy-paketförrådet](https://github.com/omacom-io/omarchy-pkgs), så en uppdatering installerar [den senaste Omarchy-versionen](https://github.com/omacom/omarchy/releases), kör alla väntande migrationer för att få ditt system i synk med det senaste, och uppdaterar alla systempaket från [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) och [AUR](https://aur.archlinux.org/) (om du har installerat några AUR-paket).

När nya versioner släpps visas en ikon med en cirkelpil till höger om din klocka. Klicka på den så startar uppdateringsprocessen.

![update-available](images/update-available.webp)

### Fyra kanaler

Omarchy uppdateras längs fyra kanaler: stable, RC, edge och dev. Nya installationer börjar på stable-kanalen (edge på Apple Silicon, där du kan välja stable under _Update > Channel_), som följer de [officiella versionerna](https://github.com/omacom/omarchy/releases/), liksom den [stabila Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) som ligger en månad bakom det senaste, så att vi kan fånga upp nya inkompatibiliteter som kräver konfigurationsändringar innan de ställer till problem för folk.

Men om du vill hjälpa till att upptäcka de potentiella problemen kan du köra på edge-kanalen. Då fortsätter dina Omarchy-paket att följa de senaste utvecklingsbyggena, och du kan uppdatera till de senaste Arch-paketen så fort de blir tillgängliga. Du ska bara göra detta om du är erfaren med Linux och vet hur du återställer ett system som har problem.

Inför varje ny större version gör vi slutvalidering med RC-kanalen. Om du är intresserad av att hjälpa till med den sista finputsningen, kom och häng i #omarchy-release-candidates på Discord.

Till sist finns dev-kanalen, som länkar Omarchy direkt till en git-utcheckning av källkoden i `~/omarchy`, kombinerat med edge-paketen. Du ska bara använda den här kanalen om du är en erfaren Linux-användare, arbetar direkt med Omarchy och är beredd att stå ut med att saker går sönder.

Du kan byta mellan kanaler med _Update > Channel_ från Omarchy-menyn (eller `omarchy channel set <stable|rc|edge|dev>` i terminalen, med `omarchy channel current` för att se var du är).

### Byta kärna

Omarchy startar med sin egen `linux-omarchy`-kärna, men du kan ha andra installerade bredvid den, som Archs standardkärna `linux` eller ett experimentellt bygge som du testar. När det finns mer än en listar _Update > Kernel_ i Omarchy-menyn dem med en bock bredvid den som startar som standard. Välj en annan, ange ditt lösenord en gång, så startar den efter nästa omstart. De andra kärnorna stannar kvar i startmenyn, så du kan fortfarande välja en för hand om den nya standardkärnan ger dig problem. I terminalen är det `omarchy kernel` för att se den aktuella standardkärnan, `omarchy kernel list` för att se vad som är installerat, och `omarchy kernel set <kernel>` för att byta.

### Firmware-uppdateringar

Dina paket är inte det enda som blir föråldrat. Många bärbara datorer och kringutrustning levererar BIOS-, SSD- och dockningsfirmware via Linux Vendor Firmware Service, och _Update > Firmware_ i Omarchy-menyn hämtar och installerar allt som din hårdvara har som väntar. Det installerar `fwupd` första gången du kör det. Massor av firmware kan bara skrivas under en omstart, så bli inte förvånad om du blir ombedd att göra en.

När du behöver ändra en inställning i själva BIOS håller du `Alt` i systemmenyn (`Super + Escape`) så förvandlas _Reboot_ till _Reboot to BIOS_, som startar om direkt till firmware-inställningarna utan att du behöver fånga rätt tangent vid start. Från terminalen är det `omarchy system firmware`.

### Varning för direkta pacman/yay-uppdateringar

Om du redan är bekant med Arch kanske du frestas att bara köra `pacman -Syu` eller `yay -Syu` själv, men om du gör det missar du snapshotet, migrationerna och konfigurationsuppdateringarna som Omarchy kör tillsammans med nya paket. Därför stoppar Omarchy faktiskt en direkt systemuppgradering och pekar dig till `omarchy update` i stället. (Om du verkligen vet vad du gör talar skyddet om hur du kringgår det för en enstaka transaktion.)

### Rulla tillbaka dåliga uppdateringar

Om du någon gång får problem efter att ha gjort en uppdatering kan du rulla tillbaka ditt system till det snapshot som togs före uppdateringen. På nya installationer väljer du _System > Snapshots_ i Omarchy-menyn, eller håller `Space` medan maskinen startar, och väljer snapshotet från före uppdateringen. På äldre installationer som startar med Limine trycker du på valfri tangent när Limine startar och väljer snapshotet där. Se [systemsnapshots](47-system-snapshots.md) för hur du gör ett snapshot till ditt system igen.

![bootloader](images/bootloader.webp)

Om dina konfigurationsfiler på något sätt har skadats kan du också göra en ominstallation av Omarchy med `omarchy reinstall` i terminalen. Det installerar om alla Omarchys standardpaket, sätter dig på stable (edge på Apple Silicon) och nedgraderar alla paket som är för nya, och återställer alla konfigurationsfiler. Observera att alla dina egna konfigurationsändringar av Omarchys standardinställningar skrivs över när du gör detta!
