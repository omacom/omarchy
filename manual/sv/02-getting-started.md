# Komma igång

Omarchy installeras med en ISO. Du kan välja mellan en fullständig diskinstallation, som tar över hela enheten, eller en installation på ledigt utrymme, som lägger Omarchy på det otilldelade utrymmet på en enhet — det är så du dual-bootar tillsammans med Windows eller ett annat OS (se [installation för dual boot](50-dual-boot-install.md) — observera att du först måste stänga av BitLocker i Windows). Oavsett vilket är installationen som standard helt krypterad, och alternativet för hela disken raderar den valda enheten, så se till att ta en säkerhetskopia innan du använder en befintlig enhet!

På en Mac med Apple Silicon installerar du i stället från macOS, utan ISO eller USB-minne. Se [Omarchy för Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Ladda ner Omarchy-ISO:n](https://omarchy.org/) först, lägg den på ett USB-minne (använd [Rufus](https://rufus.ie/) på Windows, [balenaEtcher](https://etcher.balena.io/) på Mac eller [caligula](https://github.com/ifd3f/caligula) på Linux) och starta från minnet.

_Du måste stänga av Secure Boot och/eller TPM i BIOS. Du måste stänga av dem för att kunna installera Omarchy. De är säkerhetssystem från Microsoft som är avsedda för Windows och Microsoft-anknutna Linux-distributioner._

Svara sedan på konfigurationsfrågorna och bekräfta dem så här:

 ![install-config](images/install-config.webp)

Välj sedan en enhet för installationen, luta dig tillbaka och titta på installationsshowen. Det kan vara klart på under en minut på de snabbaste moderna maskinerna, men det bör inte ta mer än 5 minuter ens på en äldre dator.

 ![install-done](images/install-done.webp)

Nu är du redo för Omarchy!

### Använd ett trådbundet tangentbord eller ett med 2.4ghz!

Den fullständiga diskkrypteringen låter dig inte ange lösenordet från ett Bluetooth-tangentbord vid start. Precis som du inte kan använda ett Bluetooth-tangentbord för att öppna BIOS på en PC. Du behöver ett tangentbord som antingen använder en 2.4ghz-dongel eller en kabel (vilket ändå är mycket trevligare för latens!). Jag älskar personligen [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installera åt en annan ägare

Om du sätter upp en maskin åt någon annan — en familjemedlem, en ny anställd, en köpare — ska du inte svara på de personliga frågorna åt dem. Tryck på `Ctrl + C` på installationsprogrammets allra första skärm (tangentbordsvalet), så erbjuder Omarchy i stället att förbereda maskinen för en annan ägare. Systemet installeras direkt, men all personlig konfiguration — tangentbordslayout, användarnamn, lösenord — skjuts upp tills maskinen startar för första gången. Enheten är fortfarande krypterad som standard, och lösenordet som den nya ägaren väljer vid den första starten blir också krypteringslösenordet. (En maskin som du redan har använt kan också överlämnas utan ominstallation — se [återställa datorn](48-security.md).)

### Obemannade installationer

ISO:n kan också installera helt på egen hand — inget tangentbord, ingen guide — när den får sin konfiguration på en andra enhet. Det är sättet att behandla Omarchy som en basavbildning för VMs och maskinparker. Se [obemannade installationer](51-unattended-installs.md).

### Kryptering

Omarchy installeras alltid med kryptering. Det är det säkra, ansvarsfulla valet för alla datorer som över huvud taget kan tappas bort eller stjälas. Du vill inte att någon med tillgång till din hårdvara ska kunna komma åt dina data!

För en maskin som måste starta utan att någon är där och skriver in disklösenordet, som en fjärrmaskin eller en som du har lämnat över till en agent, slå i stället på [Lösenordsfri inloggning](48-security.md#passwordless-login).

### Språk

Omarchy talar 50 språk — samma uppsättning som omarchy.org — och engelska är standard. För att byta öppnar du Omarchy-menyn och går till _Setup > Region > Language_, eller kör `omarchy language <code>` i en terminal (`omarchy language list` visar koderna). Menyn, skrivbordet och Omarchys egna aviseringar byter språk omedelbart, och alla program som du öppnar efteråt följer också med. Program som redan var öppna byter när du startar om dem.

För att behålla språket men skriva datum, tider, tal, pengar, enheter och pappersstorlekar på det sätt som en annan region gör (engelska med europeiska datum och en 24-timmarsklocka, till exempel), välj en region under _Setup > Region > Formats_, där varje val visar ett exempel, eller kör `omarchy region formats <code>` (`omarchy region formats list` visar koderna). _Same as language_ går tillbaka till språkets egna format. Precis som ett språkbyte når det de program som du öppnar efteråt.

Omarchy finns i två utgåvor. Kina-utgåvan har Omarchys Kina-speglar, och appar som fungerar i Fastlands-Kina i stället för blockerade sådana, med deras snabbtangenter; den globala utgåvan är allt annat. Installationsprogrammet väljer Kina-utgåvan utifrån en tidszon i Fastlands-Kina. För att byta väljer du _China_ eller _Global_ under _Setup > Region > Edition_, eller kör `omarchy region set cn` eller `omarchy region set global`. Det lägger till utgåvans appar och snabbtangenter och uppdaterar systemet från dess speglar direkt; utvecklarverktyg som npm, pip och Go följer efter vid din nästa omstart. På ARM-maskiner fortsätter systempaket att komma från de globala speglarna, eftersom Kinas bara innehåller x86-paket än så länge.

### Hjälp om du kör fast

Om du kör fast kan du vanligtvis hitta någon som vill hjälpa till i kanalen _#omarchy-help_ på [gemenskapens Discord](https://omarchy.org/discord).
