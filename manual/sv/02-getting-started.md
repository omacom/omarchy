# Kom igång

Omarchy installeras med en ISO. Du kan välja mellan en installation på hela disken, som tar över hela enheten, eller en installation på ledigt utrymme, som placerar Omarchy i det oallokerade utrymmet på en enhet — det är så du dubbelstartar tillsammans med Windows eller ett annat OS (se [installation med dubbelstart](50-dual-boot-install.md) — observera att du först måste stänga av BitLocker i Windows). Oavsett vilket krypteras allt som standard, och alternativet för hela disken raderar den valda enheten, så se till att ta en säkerhetskopia innan du använder en befintlig enhet!

På en Apple Silicon Mac installerar du i stället från macOS, utan ISO eller USB-minne. Se [Omarchy för Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Ladda ner Omarchy-ISO:n](https://omarchy.org/) först, lägg den på ett USB-minne (använd [Rufus](https://rufus.ie/) på Windows, [balenaEtcher](https://etcher.balena.io/) på Mac eller [caligula](https://github.com/ifd3f/caligula) på Linux) och starta från minnet.

_Du måste stänga av Secure Boot och/eller TPM i BIOS. Du måste stänga av dem för att kunna installera Omarchy. De är Microsofts säkerhetssystem avsedda för Windows och Linux-distributioner som är knutna till Microsoft._

Besvara sedan konfigurationsfrågorna och bekräfta dem så här:

 ![install-config](images/install-config.webp)

Välj sedan en enhet för din installation, luta dig tillbaka och se installationsshowen rulla. Det kan vara klart på under en minut på de snabbaste moderna maskinerna, men det bör inte ta mer än 5 minuter ens på en äldre dator.

 ![install-done](images/install-done.webp)

Nu är du redo för Omarchy!

### Använd ett trådbundet tangentbord eller ett med 2.4ghz!

Med den fullständiga diskkrypteringen kan du inte ange lösenordet från ett Bluetooth-tangentbord vid start. Precis som du inte kan använda ett Bluetooth-tangentbord för att gå in i BIOS på en PC. Du behöver ett tangentbord som antingen använder en 2.4ghz-dongel eller en kabel (vilket ändå är mycket trevligare för latensen!). Själv älskar jag [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installera åt en annan ägare

Om du ställer in en maskin åt någon annan — en familjemedlem, en ny anställd, en köpare — ska du inte besvara de personliga frågorna åt dem. Tryck på `Ctrl + C` på installationsprogrammets allra första skärm (tangentbordsvalet), så erbjuder Omarchy i stället att förbereda maskinen åt en annan ägare. Systemet installeras direkt, men all personlig konfiguration — tangentbordslayout, användarnamn, lösenord — skjuts upp tills maskinen startar för första gången. Enheten krypteras fortfarande som standard, och lösenordet som den nya ägaren väljer vid den första starten blir också krypteringslösenordet. (En maskin som du redan har använt kan också överlämnas utan ominstallation — se [återställa datorn](48-security.md).)

### Obemannade installationer

ISO:n kan också installeras helt på egen hand — inget tangentbord, ingen guide — när den får sin konfiguration på en andra enhet. Det är så du ska behandla Omarchy som en basavbildning för VM och maskinparker. Se [obemannade installationer](51-unattended-installs.md).

### Kryptering

Omarchy installeras alltid med kryptering. Det är det säkra, ansvarsfulla valet för varje dator som över huvud taget kan tappas bort eller stjälas. Du vill inte att någon med tillgång till din hårdvara ska kunna komma åt dina data!

För en maskin som måste starta utan att någon är där och skriver in disklösenordet, som en fjärrmaskin eller en som du har lämnat över till en agent, aktiverar du i stället [Lösenordsfri inloggning](48-security.md#passwordless-login).

### Språk

Omarchy talar 50 språk — samma uppsättning som omarchy.org — och engelska är standard. För att byta öppnar du Omarchy-menyn och går till _Inställningar > Region > Språk_, eller kör `omarchy language <code>` i en terminal (`omarchy language list` visar koderna). Menyn, skrivbordet och Omarchys egna aviseringar byter språk omedelbart, och varje program du öppnar efteråt följer också med. Program som redan var öppna byter när du startar om dem.

Om du vill behålla språket men skriva datum, tider, tal, pengar, enheter och pappersstorlekar så som en annan region gör (engelska med europeiska datum och 24-timmarsklocka, till exempel), väljer du en region under _Inställningar > Region > Format_, där varje val visar ett exempel, eller kör `omarchy region formats <code>` (`omarchy region formats list` visar koderna). _Samma som språk_ går tillbaka till språkets egna format. Precis som ett språkbyte når det de program du öppnar efteråt.

### Hjälp om du kör fast

Om du kör fast kan du vanligtvis hitta någon som vill hjälpa till i kanalen _#omarchy-help_ på [communityts Discord](https://omarchy.org/discord).
