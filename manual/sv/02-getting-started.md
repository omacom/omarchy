# Komma igång

Omarchy installeras med en ISO. Du kan välja mellan en installation på hela disken, som tar över hela enheten, eller en installation på ledigt utrymme, som lägger Omarchy i det oallokerade utrymmet på en enhet — det är så du dual-bootar tillsammans med Windows eller ett annat OS (se [installation med dual boot](50-dual-boot-install.md) — observera att du först måste stänga av BitLocker i Windows). Oavsett vilket är full kryptering standard för installationen, och alternativet för hela disken kommer att radera den valda enheten, så se till att ta en säkerhetskopia innan du använder en befintlig!

På en Mac med Apple Silicon installerar du i stället från macOS, utan ISO eller USB-minne. Se [Omarchy för Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Ladda ner Omarchy ISO](https://omarchy.org/) först, lägg den på ett USB-minne (använd [Rufus](https://rufus.ie/) på Windows, [balenaEtcher](https://etcher.balena.io/) på Mac eller [caligula](https://github.com/ifd3f/caligula) på Linux) och starta från minnet.

_Du måste stänga av Secure Boot och/eller TPM i BIOS. Du måste stänga av dem för att kunna installera Omarchy. De är Microsofts säkerhetssystem avsedda för Windows och Microsoft-anslutna Linux-distributioner._

Svara sedan på konfigurationsfrågorna och bekräfta dem så här:

 ![install-config](images/install-config.webp)

Välj sedan en enhet för din installation och luta dig tillbaka och titta på installationsshowen. Det kan vara klart på under en minut på de snabbaste moderna maskinerna, men det bör inte ta mer än 5 minuter ens på en äldre dator.

 ![install-done](images/install-done.webp)

Nu är du redo för Omarchy!

### Använd ett trådbundet tangentbord eller ett med 2.4ghz!

Krypteringen av hela disken låter dig inte ange lösenordet från ett Bluetooth-tangentbord vid uppstart. Precis som du inte kan använda ett Bluetooth-tangentbord för att komma in i BIOS på en PC. Du behöver ett tangentbord som antingen använder en 2.4ghz-dongel eller en kabel (vilket ändå är mycket trevligare för latensen!). Jag älskar personligen [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installera för en annan ägare

Om du sätter upp en maskin åt någon annan — en familjemedlem, en ny anställd, en köpare — ska du inte svara på de personliga frågorna åt dem. Tryck på `Ctrl + C` på installationsprogrammets allra första skärm (tangentbordsvalet), så erbjuder Omarchy att i stället förbereda maskinen för en annan ägare. Systemet installeras direkt, men all personlig konfiguration — tangentbordslayout, användarnamn, lösenord — skjuts upp tills maskinen startar för första gången. Enheten är fortfarande krypterad som standard, och lösenordet som den nya ägaren väljer vid den första uppstarten blir också krypteringslösenordet. (En maskin som du redan har använt kan också lämnas över utan ominstallation — se [återställa datorn](48-security.md).)

### Obevakade installationer

ISO:n kan också installera helt på egen hand — inget tangentbord, ingen guide — när den får sin konfiguration på en andra enhet. Det är sättet att behandla Omarchy som en basavbildning för VM och maskinparker. Se [obevakade installationer](51-unattended-installs.md).

### Kryptering

Omarchy installeras alltid med kryptering. Det är det säkra, ansvarsfulla valet för varje dator som över huvud taget kan tappas bort eller stjälas. Du vill inte att någon med tillgång till din hårdvara ska kunna komma åt dina data!

För en maskin som måste starta utan att någon är där och skriver disklösenordet, som en fjärrmaskin eller en som du har lämnat över till en agent, slå i stället på [Lösenordslös inloggning](48-security.md#passwordless-login).

### Språk

Omarchy talar 50 språk — samma uppsättning som omarchy.org — och engelska är standard. För att byta öppnar du Omarchy-menyn och går till _Inställningar > Region > Språk_, eller kör `omarchy language <code>` i en terminal (`omarchy language list` visar koderna). Menyn, skrivbordet och Omarchys egna aviseringar byter språk direkt, och varje program som du öppnar efteråt följer också med. Program som redan var öppna byter när du startar om dem.

För att behålla språket men skriva datum, tider, tal, pengar, enheter och pappersstorlekar så som en annan region gör (engelska med europeiska datum och 24-timmarsklocka, till exempel), välj en region under _Inställningar > Region > Format_, där varje val visar ett exempel, eller kör `omarchy region formats <code>` (`omarchy region formats list` visar koderna). _Samma som språk_ går tillbaka till språkets egna format. Precis som ett språkbyte når det de program du öppnar efteråt.

Omarchy finns i två utgåvor. Kina-utgåvan har Omarchys Kina-speglar och program som fungerar i Fastlandskina i stället för blockerade sådana, med deras snabbtangenter; den globala utgåvan är allt annat. Installationsprogrammet väljer Kina-utgåvan utifrån en tidszon i Fastlandskina. För att byta väljer du _Kina_ eller _Global_ under _Inställningar > Region > Utgåva_, eller kör `omarchy region set cn` eller `omarchy region set global`. Det lägger till utgåvans program och snabbtangenter och uppdaterar systemet från dess speglar direkt; utvecklarverktyg som npm, pip och Go följer efter din nästa omstart. På Apple Silicon kommer Asahi-paketen fortfarande från GitHub, så uppdatering där kräver att GitHub går att nå.

### Hjälp om du kör fast

Om du kör fast kan du vanligtvis hitta någon som vill hjälpa till i kanalen _#omarchy-help_ på [communityts Discord](https://omarchy.org/discord).
