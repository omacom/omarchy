# Kom igång

Omarchy installeras med en ISO. Du kan välja mellan en fulldiskinstallation, som tar över hela disken, eller en installation i ledigt utrymme, som lägger Omarchy i det oallokerade utrymmet på en disk — det är så du dual-bootar tillsammans med Windows eller ett annat OS (se [installation för dual boot](50-dual-boot-install.md) — observera att du först måste stänga av BitLocker i Windows). Oavsett vilket är installationen alltid helt krypterad, och fulldiskalternativet raderar den valda disken, så se till att ta en säkerhetskopia innan du använder en befintlig disk!

På en Apple Silicon Mac installerar du från macOS i stället, utan ISO eller USB-minne. Se [Omarchy för Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Ladda ner Omarchy ISO:n](https://omarchy.org/) först, lägg den på ett USB-minne (använd [Rufus](https://rufus.ie/) i Windows, [balenaEtcher](https://etcher.balena.io/) på Mac eller [caligula](https://github.com/ifd3f/caligula) på Linux) och starta från minnet.

Det finns tre ISO:er, så välj den för din maskin:

- **x86** för PC-datorer med en Intel- eller AMD-processor.
- **ARM** för NVIDIA DGX Spark, RTX Spark-laptoppar från ASUS och Dell och Raspberry Pi 4.
- **Snapdragon** för laptoppar med en Qualcomm Snapdragon-processor.

I Fastlandskina laddar du i stället ner Kinautgåvans ISO:er från [omarchy.cn](https://omarchy.cn/).

Omarchy har stöd för Secure Boot, och du [ställer in det](48-security.md#secure-boot) när Omarchy väl är installerat. Själva USB-minnet kan ännu inte starta med det påslaget, så stäng av **Secure Boot** i dina UEFI-inställningar innan du startar från minnet, men låt **TPM 2.0** vara på.

Inte redo att installera? Tryck på `Space` på installerarens välkomstskärm för att prova hela Omarchy-skrivbordet utan att röra dina diskar. Din maskins hårdvara och drivrutiner ställs in för sessionen, så du kan testa Wi-Fi, ljud, teman och appar på riktigt.

Svara sedan på konfigurationsfrågorna och bekräfta dem så här:

 ![install-config](images/install-config.webp)

Välj sedan en disk för din installation, luta dig tillbaka och se installationsshowen dra igång. Det kan vara klart på under en minut på de snabbaste moderna maskinerna, men det bör inte ta mer än 5 minuter ens på en äldre dator.

 ![install-done](images/install-done.webp)

Nu är du redo för Omarchy!

### Använd ett trådbundet tangentbord eller ett med 2.4ghz!

Fulldiskkrypteringen låter dig inte ange lösenordet från ett Bluetooth-tangentbord vid start. Precis som du inte kan använda ett Bluetooth-tangentbord för att komma in i BIOS på en PC. Du behöver ett tangentbord som antingen använder en 2.4ghz-dongel eller en kabel (vilket ändå är mycket trevligare för latensen!). Jag älskar personligen [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installera för en annan ägare

Om du ställer in en maskin åt någon annan — en familjemedlem, en ny anställd, en köpare — ska du inte svara på de personliga frågorna åt dem. Tryck på `Ctrl + C` på installerarens allra första skärm (tangentbordsvalet), så erbjuder Omarchy att i stället förbereda maskinen för en annan ägare. Systemet installeras direkt, men all personlig konfiguration — tangentbordslayout, användarnamn, lösenord — skjuts upp tills maskinen startar för första gången. Disken är fortfarande krypterad, och lösenordet som den nya ägaren väljer vid den första starten blir också krypteringslösenordet. (En maskin som du redan har använt kan också lämnas över utan ominstallation — se [återställa datorn](48-security.md).)

### Installationer utan uppsikt

ISO:n kan också installera helt på egen hand — inget tangentbord, ingen guide — när den får sin konfiguration på en andra disk. Det är sättet att behandla Omarchy som en basavbildning för VM:er och maskinparker. Se [installationer utan uppsikt](51-unattended-installs.md).

### Kryptering

Omarchy installeras alltid med kryptering. Det är det säkra, ansvarsfulla valet för varje dator som över huvud taget kan tappas bort eller stjälas. Du vill inte att någon med tillgång till din hårdvara ska kunna komma åt dina data!

För en maskin som måste starta utan att någon är där och skriver disklösenordet, som en fjärrmaskin eller en som du har lämnat över till en agent, slå i stället på [Lösenordslös inloggning](48-security.md#passwordless-login).

### Språk

Omarchy talar 50 språk — samma uppsättning som omarchy.org — och engelska är standard. För att byta öppnar du Omarchy-menyn och går till _Inställningar > Region > Språk_, eller kör `omarchy language <code>` i en terminal (`omarchy language list` visar koderna). Menyn, skrivbordet och Omarchys egna aviseringar byter språk omedelbart, och varje applikation som du öppnar efteråt följer också med. Appar som redan var öppna byter när du startar om dem.

För att behålla språket men skriva datum, tider, tal, pengar, enheter och pappersstorlekar så som en annan region gör det (engelska med europeiska datum och 24-timmarsklocka, till exempel), välj en region under _Inställningar > Region > Format_, där varje val visar ett exempel, eller kör `omarchy region formats <code>` (`omarchy region formats list` visar koderna). _Samma som språk_ går tillbaka till språkets egna format. Precis som ett språkbyte når det apparna som du öppnar efteråt.

Omarchy finns i två utgåvor. Kinautgåvan har Omarchys kinesiska speglar, och appar som fungerar i Fastlandskina i stället för blockerade sådana, med deras snabbtangenter; den globala utgåvan är allt annat. Installeraren väljer Kinautgåvan utifrån en tidszon i Fastlandskina. För att byta väljer du _Kina_ eller _Global_ under _Inställningar > Region > Utgåva_, eller kör `omarchy region set cn` eller `omarchy region set global`. Det lägger till utgåvans appar och snabbtangenter och uppdaterar systemet från dess speglar direkt; utvecklarverktyg som npm, pip och Go följer efter din nästa omstart.

### Hjälp om du kör fast

Om du kör fast kan du oftast hitta någon som vill hjälpa till i kanalen _#omarchy-help_ på [gemenskapens Discord](https://omarchy.org/discord).
