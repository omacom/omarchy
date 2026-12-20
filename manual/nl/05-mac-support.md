# Mac-ondersteuning

Omarchy draait op beide soorten Mac, maar de twee installaties hebben weinig met elkaar gemeen:

- **[Apple Silicon-Macs](#omarchy-for-apple-silicon)** (M1, M2, M3 en de MacBook Neo) installeren vanuit macOS, en Omarchy leeft naast macOS.
- **[Intel-Macs](#intel-macs)** installeren vanaf een USB-stick zoals een PC, en Omarchy vervangt macOS.

Heb je een melding gekregen over Omarchy Mac? Ga naar [Afkomstig van Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy voor Apple Silicon

Omarchy voor Apple Silicon is een officiële oplossing van Omacom. Het wordt geïnstalleerd naast macOS, en je kiest tussen de twee wanneer je Mac opstart.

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

Macs met M4 en nieuwer worden nog niet ondersteund. Ondersteuning voor M4 wordt getest op het edge-kanaal en komt als volgende. Het installatieprogramma controleert je Mac voordat het iets verandert.

Op elke Apple Silicon-Mac, inclusief M4 en nieuwer, kun je Omarchy draaien in een virtuele machine met [Try Omarchy](https://github.com/omacom/try-omarchy).

### Wat je nodig hebt

- macOS 15 Sequoia of later, en een beheerdersaccount
- Vrije schijfruimte voor Omarchy. Het installatieprogramma stelt een grootte voor en laat je die wijzigen.
- Een back-up van je Mac, stroom en een internetverbinding. De installatie downloadt meerdere gigabytes.

### Installeren

Je installeert vanuit macOS. macOS blijft op de schijf staan en er is geen USB-station nodig.

1. Haal de Omarchy Installer. Installeer deze met [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Of download deze van [omarchy.org](https://omarchy.org/#install) en open deze.

2. Voer het installatieprogramma uit. Het controleert je Mac, toont je het plan en maakt ruimte voor Omarchy door de macOS-partitie te verkleinen.
3. Wanneer de eerste fase klaar is, voltooi je de installatie in macOS Recovery, zoals het installatieprogramma je begeleidt: sluit af, houd de aan/uit-knop ingedrukt totdat "Loading startup options" verschijnt, kies Omarchy en volg de stappen.
4. Kies bij de eerste opstart het wachtwoord dat de schijf van Omarchy versleutelt. Er is geen herstelsleutel: als je het wachtwoord vergeet, kunnen je Omarchy-bestanden niet worden hersteld.

### Schakelen tussen Omarchy en macOS

Sluit af, houd vervolgens de aan/uit-knop ingedrukt totdat de opstartopties verschijnen en kies er een.

### Goed om te weten

- Wek M1- en M2-MacBooks uit de slaapstand door het deksel te openen of op de aan/uit-knop te drukken.
- Nieuwe installaties starten op het edge-[kanaal](47-updates.md#four-channels). Er is een stabiel kanaal zoals op elke andere Omarchy-machine: schakel onder _Update > Channel_ in het Omarchy-menu.
- Hibernatie en Secure Boot zijn niet beschikbaar op Apple Silicon-Macs.
- Vragen of problemen: stel ze in de [Discord](https://discord.gg/tXFUdasqhY).

De [README van het installatieprogramma](https://github.com/omacom/omarchy-mac-installer#readme) behandelt releasekanalen, het bijwerken van het installatieprogramma en het verwijderen van Omarchy.

## Intel-Macs

In een eenvoudige test werd een MacBook Pro uit 2019 alleen al door Omarchy te installeren 36% sneller.

![Dezelfde testsuite die in 396 seconden eindigt op macOS en in 253 seconden op Omarchy](images/macbook-omarchy.webp)

Op een Intel-Mac moet Omarchy het **enige** geïnstalleerde OS zijn. Tijdens de installatie wordt het station gewist en zal macOS niet meer opstartbaar zijn. Je kunt macOS later nog steeds herstellen via Internet Recovery als je dat wilt.

### Installeren op een Intel-Mac

Lees eerst [Omarchy installeren](02-getting-started.md) en houd je USB-stick met de x86-ISO klaar. Dan zijn er twee Mac-specifieke onderdelen: de Mac laten opstarten vanaf USB, en starten vanaf de stick.

#### 1. Secure Boot uitschakelen

Secure Boot van Apple moet uit staan om zowel de USB-stick als Omarchy zelf op te starten:

1. Zet je Mac uit.
2. Zet hem aan en druk _onmiddellijk_ `Cmd + R` in en houd dit ingedrukt totdat je het laadscherm ziet verschijnen.
3. Selecteer je gebruiker en voer je wachtwoord in als daarom wordt gevraagd.
4. Kies eenmaal in het herstelscherm _Utilities > Startup Security Utility_ in de menubalk.
5. Voer je wachtwoord in wanneer daarom wordt gevraagd om te authenticeren.
6. Kies **No Security** bij de Secure Boot-opties.
7. Kies **Allow booting from external or removable media** bij de External Boot-opties.

#### 2. Start de installatie

1. Steek de USB-stick in.
2. Herstart je Mac en druk _onmiddellijk_ `Option` in en houd dit ingedrukt totdat je een scherm met opstartapparaten ziet.
3. Selecteer het oranje EFI Boot-apparaat.
4. Ga verder met de [installatie zoals normaal](02-getting-started.md).

Het installatieprogramma detecteert Mac-hardware en past de benodigde correcties automatisch toe:

- Broadcom Wi-Fi-stuurprogramma's en firmware.
- Het FaceTime HD-camerastuurprogramma op machines met een Broadcom 1570. De firmware ervan wordt gedownload van Apple zodra de Mac online is, aangezien het installatieprogramma offline werkt.
- Het SPI-toetsenbordstuurprogramma op de MacBook-modellen die het nodig hebben, en een NVMe-suspendcorrectie voor diezelfde modellen.

### Welke Intel-Macs werken, en hoe goed

Wat werkt hangt vooral af van welke beveiligingschip van Apple de Mac heeft.

| Mac | Model | Chip | Wat je kunt verwachten |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar en geluid werken niet |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar en geluid werken niet |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar en geluid werken niet |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | None | Zie [hieronder](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Wordt automatisch ingesteld |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Wordt automatisch ingesteld |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Wordt automatisch ingesteld |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Wordt automatisch ingesteld |
| Mac mini (2018) | A1998 | T2 | Wordt automatisch ingesteld |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Wordt automatisch ingesteld |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Wordt automatisch ingesteld |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Wordt automatisch ingesteld |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Wordt automatisch ingesteld |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Wordt automatisch ingesteld |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Wordt automatisch ingesteld |

De T1-chip werd alleen gebruikt in de MacBook Pro-modellen van de eerste generatie met Touch Bar, vanaf eind 2016. De T2-chip volgde in 2017 en bleef tot de overstap naar Apple Silicon in 2020.

Op T2-modellen stelt het installatieprogramma automatisch de gepatchte `linux-t2`-kernel, de T2-audioconfiguratie, de Broadcom Wi-Fi/Bluetooth-firmware van Apple en ventilatorregeling via `t2fanrd` in. De Touch Bar draait op de ingebouwde Boot Camp-achtige ondersteuning van de kernel.

De community werkt voortdurend aan de resterende gaten, dus als er een voor jou een probleem is, sluit je dan aan bij #omarchy-on-other in de [Discord](https://discord.gg/tXFUdasqhY) en kijk of er een actuele oplossing is.

#### iMac Retina 5K (2017)

De 27-inch iMac uit 2017 heeft geen T2-chip, dus het installatieprogramma stelt hem in zoals de andere Intel-Macs. Hij heeft deze bekende problemen:

- Het scherm draait niet op zijn native 5120×2880: het paneel bestaat uit twee tegels, en het standaardstuurprogramma verlicht er slechts één.
- Geluid werkt niet.
- De helderheidsregeling heeft geen effect.
- Slaapstand laat de machine vastlopen, en alleen uit- en weer aanzetten herstelt hem.

Een community-patcher voor dit model herstelt het scherm, het geluid en de helderheid: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### De FaceTime HD-camera

Twee dingen die je moet weten over de ingebouwde camera op Intel-Macs:

**Hij werkt pas zodra de Mac online is geweest.** De firmware van de camera wordt gedownload van Apple. De download start bij het opstarten en wordt elke 15 minuten opnieuw geprobeerd zolang het netwerk het probleem is; als het bestand van Apple is veranderd, stopt hij en wacht hij op een Omarchy-update. Als de camera niet verschijnt:

| Commando | Wat het doet |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Geeft aan waarom de download is mislukt |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Probeert de download opnieuw |

Als de download is voltooid maar de camera er nog steeds niet is, herstart je om het stuurprogramma te laden.

**Sluit camera-apps voordat je hiberneert.** Het camerastuurprogramma laat de machine vastlopen als het geladen is wanneer de Mac hiberneert, dus Omarchy ontlaadt het eerst, en het kan niet worden ontladen terwijl een app de camera open heeft. In dat geval wordt hibernatie geannuleerd met een melding die de app noemt: sluit deze en hiberneer opnieuw. Dat omvat automatisch hiberneren bij een kritieke batterij, en suspend-then-hibernate, dat wordt geweigerd voordat het suspendeert. Gewone suspend wordt door het stuurprogramma zelf geweigerd terwijl de camera open is, zonder melding.

## Afkomstig van Omarchy Mac

Omarchy Mac, de eerdere Omarchy voor Apple Silicon-Macs, maakt nu deel uit van Omarchy voor Apple Silicon, en elke Mac die het draaide wordt ondersteund. Je huidige installatie blijft draaien, en de systeempakketten ervan worden nog steeds bijgewerkt, maar hij krijgt geen Omarchy-updates meer.

Er is geen deadline en geen in-place upgrade: je maakt een back-up, verwijdert de oude installatie, installeert vers en herstelt. Stappen 2 tot en met 5 gebeuren in macOS, dus open deze pagina op je telefoon voordat je herstart.

1. **Maak een back-up vanuit Omarchy, buiten de Mac.** Het verwijderen van de oude installatie wist deze, en macOS kan de Omarchy-schijf niet lezen. Kopieer je thuismap naar een extern station of een andere computer, inclusief SSH- en GPG-sleutels, browserprofielen en niet-gepusht werk. Sla je pakketlijst op met `pacman -Qqe > ~/packages.txt`. Maak ook een back-up van macOS, aangezien zowel verwijderen als installeren de grootte van zijn schijf wijzigen.
2. **Start je Mac in macOS.** Sluit af, houd de aan/uit-knop ingedrukt totdat de opstartopties verschijnen, en kies macOS.
3. **Installeer de Omarchy Installer** zoals weergegeven in [Installeren](#installing).
4. **Verwijder de oude installatie.** Open de Omarchy Installer en kies _Installation > Remove Omarchy_. Het toont wat het zal verwijderen en geeft de ruimte terug aan macOS. Als het je installatie niet herkent, stopt het zonder de schijf te wijzigen. Vraag om hulp in [Discord](https://discord.gg/tXFUdasqhY) in plaats van partities handmatig te verwijderen, wat macOS kan wissen.
5. **Installeer Omarchy voor Apple Silicon** met het installatieprogramma.
6. **Herstel je bestanden.** Breng je instellingen stukje bij beetje terug in plaats van heel `~/.config` over de nieuwe standaardwaarden te kopiëren, aangezien oude instellingen deze kunnen overschrijven.
