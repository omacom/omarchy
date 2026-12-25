# Installera Omarchy

På en Apple Silicon Mac installerar du i stället från macOS, utan ISO eller USB-minne. Se [Omarchy för Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

På andra maskiner som stöds installeras Omarchy från ett USB-minne på under en minut på de snabbaste moderna maskinerna och på högst 5 minuter även på en äldre dator. Installationen är alltid helt krypterad, och en installation på hela disken raderar den valda disken, så se till att ta en säkerhetskopia innan du använder en befintlig disk!

1. [Ladda ner Omarchy ISO](https://omarchy.org/) för din maskin (se [vilken ISO](#which-iso) nedan).
2. Lägg den på ett USB-minne. Använd [Rufus](https://rufus.ie/) på Windows, [balenaEtcher](https://etcher.balena.io/) på Mac eller [caligula](https://github.com/ifd3f/caligula) på Linux.
3. Stäng av **Secure Boot** i dina UEFI-inställningar (firmwareskärmen som äldre PC kallar BIOS), men låt **TPM 2.0** vara på. Omarchy stöder Secure Boot, men själva USB-minnet kan ännu inte starta med det påslaget, så du [ställer in det](49-security.md#secure-boot) när Omarchy väl är installerat.
4. Starta från minnet.
5. Svara på konfigurationsfrågorna och bekräfta dem så här:

![Installationsprogrammets granskningstabell med dina svar, med Ja och "Nej, ändra det" nedanför](images/install-config.webp)

6. Välj en disk för installationen, luta dig tillbaka och titta på installationsshowen.

![Installationsprogrammet rapporterar att Omarchy installerades på 2.51 sekunder, med en knapp för Starta om nu](images/install-done.webp)

Nu är du redo för Omarchy!

Inte redo att installera? Tryck på `Space` på installationsprogrammets välkomstskärm för att prova hela Omarchy-skrivbordet utan att röra dina diskar. Din maskins hårdvara och drivrutiner ställs in för sessionen, så du kan testa Wi-Fi, ljud, teman och appar på riktigt.

### Vilken ISO

Det finns tre ISO:er, så välj den för din maskin:

- **x86** för PC med en Intel- eller AMD-processor.
- **ARM** för NVIDIA DGX Spark, RTX Spark-laptops från ASUS och Dell och Raspberry Pi 4.
- **Snapdragon** för laptops med en Qualcomm Snapdragon-processor.

I Fastlandskina laddar du i stället ner Kinautgåvans ISO:er från [omarchy.cn](https://omarchy.cn/).

### Hel disk eller dual boot

Installationsprogrammet erbjuder två sorters installation:

- En **installation på hela disken** tar över hela disken och raderar den.
- En **installation i ledigt utrymme** lägger Omarchy i det oallokerade utrymmet på en disk. Det är så du dual-bootar tillsammans med Windows eller ett annat OS. Du måste först stänga av BitLocker i Windows. Se [dual boot-installation](04-dual-boot-install.md).

### Använd ett trådbundet tangentbord eller ett med 2.4ghz!

Krypteringen av hela disken låter dig inte ange lösenordet från ett Bluetooth-tangentbord vid start, precis som du inte kan använda ett Bluetooth-tangentbord för att komma in i BIOS på en PC. Du behöver ett tangentbord som antingen använder en 2.4ghz-dongel eller en kabel (vilket ändå är mycket trevligare för latensen!). Själv älskar jag [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installera för en annan ägare

Om du ställer in en maskin åt någon annan (en familjemedlem, en ny anställd, en köpare) ska du inte svara på de personliga frågorna åt dem. Tryck `Ctrl + C` på installationsprogrammets allra första skärm (tangentbordsvalet), så erbjuder Omarchy att i stället förbereda maskinen för en annan ägare.

Systemet installeras direkt, men all personlig inställning (tangentbordslayout, användarnamn, lösenord) skjuts upp tills maskinen startar för första gången. Disken är fortfarande krypterad, och lösenordet som den nya ägaren väljer vid den första starten blir också krypteringslösenordet.

En maskin som du redan har använt kan också överlämnas utan ominstallation. Se [återställa datorn](49-security.md).

### Obevakade installationer

ISO:n kan också installera helt på egen hand, utan tangentbord och utan guide, när den får sin konfiguration på en andra disk. Det är sättet att behandla Omarchy som en basavbildning för VM:ar och maskinparker. Se [obevakade installationer](06-unattended-installs.md).

### Kryptering

Det finns inget alternativ att installera utan kryptering. Det är det säkra, ansvarsfulla valet för varje dator som kan tappas bort eller bli stulen. Du vill inte att någon med tillgång till din hårdvara ska kunna komma åt dina data!

För en maskin som måste starta utan att någon är där och skriver disklösenordet, som en fjärrmaskin eller en du har överlämnat till en agent, slå i stället på [Lösenordsfri inloggning](49-security.md#passwordless-login).

### Språk

Omarchy talar 50 språk, samma uppsättning som omarchy.org, och engelska är standard. För att byta öppnar du Omarchy-menyn och går till _Inställningar > Region > Språk_, eller kör `omarchy language <code>` i en terminal (`omarchy language list` visar koderna). Menyn, skrivbordet och Omarchys egna aviseringar byter språk omedelbart, och varje app du öppnar efteråt följer också med. Appar som redan var öppna byter när du startar om dem.

![Omarchy-menyn växlar mellan engelska, katalanska, grekiska, polska och singalesiska](images/language-menu.webp)

För att behålla språket men skriva datum, tider, tal, pengar, enheter och pappersstorlekar så som en annan region gör (engelska med europeiska datum och 24-timmarsklocka, till exempel) väljer du en region under _Inställningar > Region > Format_, där varje val visar ett exempel, eller kör `omarchy region formats <code>` (`omarchy region formats list` visar koderna). _Samma som språk_ går tillbaka till språkets egna format. Precis som ett språkbyte når det apparna du öppnar efteråt.

Omarchy finns i två utgåvor. Kinautgåvan har Omarchys spegelservrar i Kina (servrarna som uppdateringar laddas ner från) och appar som fungerar i Fastlandskina i stället för blockerade sådana, med deras snabbtangenter. Den globala utgåvan är allt annat. Installationsprogrammet väljer Kinautgåvan utifrån en tidszon i Fastlandskina.

För att byta väljer du _Kina_ eller _Global_ under _Inställningar > Region > Utgåva_, eller kör `omarchy region set cn` eller `omarchy region set global`. Det lägger till utgåvans appar och snabbtangenter och uppdaterar systemet från dess spegelservrar direkt; utvecklarverktyg som npm, pip och Go följer efter din nästa omstart.

### Hjälp om du kör fast

Om du kör fast kan du vanligtvis hitta någon som vill hjälpa till i kanalen _#omarchy-help_ på [community-Discorden](https://omarchy.org/discord).
