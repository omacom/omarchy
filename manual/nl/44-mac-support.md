# Mac-ondersteuning

## Omarchy voor Apple Silicon

Omarchy voor Apple Silicon is een officiële Omacom-oplossing, voor het eerst uitgebracht met Omarchy 4.5. Het installeert naast macOS, en je kiest tussen de twee wanneer je Mac opstart.

Kreeg je een melding over Omarchy Mac? Ga naar [Kom je van Omarchy Mac](#coming-from-omarchy-mac).

Het draait op deze Macs:

| Mac | Chips |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 en nieuwere Macs worden nog niet ondersteund. M4-ondersteuning wordt getest op het edge-kanaal en komt als volgende. De installer controleert je Mac voordat hij iets verandert.

Op elke Apple Silicon Mac, inclusief M4 en nieuwer, kun je Omarchy in een virtual machine draaien met [Try Omarchy](https://github.com/omacom/try-omarchy).

### Wat je nodig hebt

- macOS 15 Sequoia of nieuwer, en een beheerdersaccount
- Vrije schijfruimte voor Omarchy. De installer stelt een grootte voor en laat je die wijzigen.
- Een back-up van je Mac, stroom en een internetverbinding. De installatie downloadt meerdere gigabytes.

### Installeren

Je installeert vanuit macOS. Installeer de Omarchy Installer met [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

Of download de Omarchy Installer van [omarchy.org](https://omarchy.org/#install) en open hem.

De installer controleert je Mac, toont je het plan en maakt ruimte voor Omarchy door de macOS-partitie te verkleinen. macOS blijft op de schijf staan en er is geen USB-station nodig. Wanneer de eerste fase klaar is, begeleidt hij je bij het afronden van de installatie in macOS Recovery: schakel uit, houd de aan/uit-knop ingedrukt totdat "Loading startup options" verschijnt, kies Omarchy en volg de stappen.

Bij de eerste keer opstarten vraagt Omarchy om een wachtwoord dat zijn schijf versleutelt. Er is geen herstelsleutel: als je het wachtwoord vergeet, kunnen je Omarchy-bestanden niet worden hersteld.

Om later tussen Omarchy en macOS te wisselen, schakel je uit, houd je vervolgens de aan/uit-knop ingedrukt totdat de opstartopties verschijnen en kies je er een.

### Kom je van Omarchy Mac

Omarchy Mac is nu onderdeel van Omarchy voor Apple Silicon, en elke Mac die het draaide wordt ondersteund. Je huidige installatie blijft draaien, en de systeempakketten worden nog steeds bijgewerkt, maar hij krijgt geen Omarchy-updates meer. Er is geen deadline en geen in-place upgrade: je maakt een back-up, verwijdert de oude installatie, installeert vers en zet terug. Stap 2 tot en met 5 gebeurt in macOS, dus open deze pagina op je telefoon voordat je opnieuw opstart.

1. **Maak een back-up vanuit Omarchy, buiten de Mac.** Het verwijderen van de oude installatie wist hem, en macOS kan de Omarchy-schijf niet lezen. Kopieer je thuismap naar een externe schijf of een andere computer, inclusief SSH- en GPG-sleutels, browserprofielen en niet-gepusht werk. Sla je pakketlijst op met `pacman -Qqe > ~/packages.txt`. Maak ook een back-up van macOS, omdat zowel verwijderen als installeren de schijf ervan verkleint of vergroot.
2. **Start je Mac in macOS.** Schakel uit, houd de aan/uit-knop ingedrukt totdat de opstartopties verschijnen, en kies macOS.
3. **Installeer de Omarchy Installer** zoals getoond in [Installeren](#installing).
4. **Verwijder de oude installatie.** Open de Omarchy Installer en kies Installation > Remove Omarchy. Hij toont wat hij zal verwijderen en geeft de ruimte terug aan macOS. Als hij je installatie niet herkent, stopt hij zonder de schijf te wijzigen. Vraag om hulp in [Discord](https://discord.gg/tXFUdasqhY) in plaats van partities handmatig te verwijderen, wat macOS kan wissen.
5. **Installeer Omarchy voor Apple Silicon** met de installer.
6. **Zet je bestanden terug.** Breng je instellingen stukje bij beetje terug in plaats van heel `~/.config` over de nieuwe standaardinstellingen te kopiëren, omdat oude instellingen die kunnen overschrijven.

### Goed om te weten

- Op M1- en M2-MacBooks haal je hem uit de slaapstand door het deksel te openen of op de aan/uit-knop te drukken.
- Vragen of problemen: vraag het in onze [Discord](https://discord.gg/tXFUdasqhY).

De [README van de installer](https://github.com/omacom/omarchy-mac-installer#readme) behandelt releasekanalen, het bijwerken van de installer en het verwijderen van Omarchy.

## Intel-Macs

In een eenvoudige test behaalden we 36% prestatiewinst op een MacBook Pro uit 2019, alleen door Omarchy te installeren.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Omarchy installeren op een Mac

Omarchy ondersteunt op dit moment alleen dat het het **enige** geïnstalleerde OS is. Tijdens de installatie wordt de schijf gewist en is MacOS niet langer opstartbaar.

Je kunt het later alsnog herstellen via Internet Recovery als je dat wilt.

Voor dit deel gaan we ervan uit dat je [Aan de slag](02-getting-started.md) al hebt doorgenomen en je USB-station klaar hebt. Als je dat niet hebt gedaan, doe dat dan nu.

#### Secure Boot uitschakelen

Het is noodzakelijk om Apple's Secure Boot uit te schakelen om de opstartbare USB te kunnen starten, net als het OS. Om het uit te schakelen, doe je het volgende:

1. Schakel je Mac uit
2. Schakel hem in en druk _onmiddellijk_ op Command-R en houd die ingedrukt totdat je het laadscherm ziet verschijnen
3. Selecteer je gebruiker en voer je wachtwoord in als daarom wordt gevraagd
4. Kies, eenmaal in het herstelscherm, **Utilities > Startup Security Utility** in de menubalk
5. Voer je wachtwoord in wanneer daarom wordt gevraagd om te authenticeren
6. Kies "No Security" bij de Secure Boot-opties
7. Kies "Allow booting from external or removable media" bij de External Boot-opties

#### De installatie starten

1. Steek het USB-station erin
2. Start je Mac opnieuw op en druk _onmiddellijk_ op Option en houd die ingedrukt totdat je een scherm met opstartapparaten ziet
3. Selecteer het oranje EFI Boot-apparaat
4. Ga verder met de [installatie zoals normaal](02-getting-started.md)

De installer detecteert Mac-hardware en past de benodigde fixes automatisch toe: Broadcom Wi-Fi-drivers en -firmware, de FaceTime HD-cameradriver op machines met een Broadcom 1570 (de firmware ervan wordt van Apple gedownload zodra de Mac online is, omdat de installer offline werkt), de SPI-toetsenborddriver op de MacBook-modellen die hem nodig hebben, en een NVMe-suspend-fix voor diezelfde modellen.

### Bekende beperkingen

Leden van de community werken voortdurend aan oplossingen voor deze uitdagingen, dus als deze voor jou problematisch zijn, kom dan naar #omarchy-on-other in onze [Discord](https://discord.gg/tXFUdasqhY) en kijk of er actuele methoden zijn om ze op te lossen.

#### FaceTime HD Camera

De cameradriver laat de machine vastlopen als hij geladen is wanneer de Mac in winterslaap gaat, dus wordt hij eerst uitgeladen. Hij kan niet worden uitgeladen terwijl een app de camera open heeft, dus wordt de winterslaap geannuleerd met een melding waarin de app wordt genoemd: sluit die en ga opnieuw in winterslaap. Dat geldt ook voor automatisch in winterslaap gaan bij een kritieke batterij, en voor suspend-then-hibernate, wat wordt geweigerd voordat hij suspendt. Gewone suspend wordt door de driver zelf geweigerd terwijl de camera openstaat, zonder melding.

De firmware van de camera wordt gedownload van Apple, dus de camera werkt pas zodra de Mac online is geweest. De download start bij het opstarten en wordt elke 15 minuten opnieuw geprobeerd zolang het netwerk het probleem is; als Apple's bestand is veranderd, stopt hij en wacht hij op een Omarchy-update. Als de camera niet verschijnt, zegt `journalctl -u facetimehd-firmware-fetcher` waarom, probeert `sudo systemctl restart facetimehd-firmware-fetcher` het opnieuw, en laadt een herstart de driver als de download is voltooid maar de camera er nog steeds niet is.

#### Apparaten met T1-chip

De Apple T1-chip werd eind 2016 geïntroduceerd en uitsluitend gebruikt in de MacBook Pro-modellen van de eerste generatie met Touch Bar.
- MacBook Pro 13-inch (2016, twee Thunderbolt 3-poorten) – Model: A1706
- MacBook Pro 13-inch (2016, vier Thunderbolt 3-poorten) – Model: A1708
- MacBook Pro 15-inch (2016) – Model: A1707

#### Bekende problemen

- Touch Bar werkt niet
- Geluid werkt niet

#### Apparaten met T2-chip

De Apple T2 Security Chip werd in 2017 geïntroduceerd. De T2-chip werd stopgezet met de overgang naar Apple silicon (M-serie chips) vanaf 2020.

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13-inch (2018, vier Thunderbolt 3-poorten) – Model: A1989
- MacBook Pro 15-inch (2018) – Model: A1990
- MacBook Air (Retina, 13-inch, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13-inch (2019, twee Thunderbolt 3-poorten) – Model: A2159
- MacBook Pro 13-inch (2019, vier Thunderbolt 3-poorten) – Model: A2178
- MacBook Pro 15-inch (2019) – Model: A1990
- iMac (Retina 5K, 27-inch, 2020) – Model: A2115 (iMac20,1 en iMac20,2)
- MacBook Pro 13-inch (2020, twee Thunderbolt 3-poorten) – Model: A2265
- MacBook Pro 15-inch (2020) – Model: A1990

Op deze modellen stelt de installer automatisch de gepatchte `linux-t2`-kernel in, de T2-audioconfiguratie, Apple's Broadcom Wi-Fi/Bluetooth-firmware, en ventilatorregeling via `t2fanrd`. De Touch Bar draait op de ingebouwde Boot Camp-achtige ondersteuning van de kernel.

#### iMac Retina 5K (2017)

De 27-inch iMac uit 2017 heeft geen T2-chip, dus de installer stelt hem in zoals de andere Intel-Macs.

- iMac (Retina 5K, 27-inch, 2017) – Model: A1419

#### Bekende problemen

- Het scherm draait niet op zijn native 5120×2880: het paneel bestaat uit twee tegels, en de standaarddriver verlicht er slechts één
- Geluid werkt niet
- De helderheidsregeling heeft geen effect
- Slaapstand laat de machine vastlopen; alleen een power cycle herstelt hem

Een community-patcher voor dit model fixt het scherm, geluid en helderheid: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
