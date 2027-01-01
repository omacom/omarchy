# Mac-ondersteuning

Omarchy draait op beide soorten Mac, maar de twee installaties hebben weinig met elkaar gemeen:

- **[Apple Silicon-Macs](#omarchy-for-apple-silicon)** (M1, M2, M3 en de MacBook Neo) installeer je vanuit macOS, en Omarchy staat naast macOS.
- **[Intel-Macs](#intel-macs)** installeer je vanaf een USB-stick zoals een pc, en Omarchy vervangt macOS.

Kreeg je een melding over Omarchy Mac? Ga naar [Kom je van Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy voor Apple Silicon

Omarchy voor Apple Silicon is een officiële Omacom-oplossing. Het installeert naast macOS, en je kiest tussen de twee wanneer je Mac start.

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

M4 en nieuwere Macs worden nog niet ondersteund. Ondersteuning voor M4 wordt getest op het edge-kanaal en komt hierna. Het installatieprogramma controleert je Mac voordat het iets verandert.

Op elke Apple Silicon-Mac, inclusief M4 en nieuwer, kun je Omarchy in een virtuele machine draaien met [Try Omarchy](https://github.com/omacom/try-omarchy).

### Wat je nodig hebt

- macOS 15 Sequoia of later, en een beheerdersaccount
- Vrije schijfruimte voor Omarchy. Het installatieprogramma stelt een grootte voor en laat je die veranderen.
- Een back-up van je Mac, stroom en een internetverbinding. De installatie downloadt meerdere gigabytes.

### Installeren

Je installeert vanuit macOS. macOS blijft op de schijf staan en er is geen USB-station nodig.

1. Haal de Omarchy Installer. Installeer hem met [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Of download hem van [omarchy.org](https://omarchy.org/#install) en open hem.

2. Voer het installatieprogramma uit. Het controleert je Mac, laat je het plan zien en maakt ruimte voor Omarchy door de macOS-partitie te verkleinen.
3. Als de eerste fase klaar is, rond je de installatie af in macOS Recovery, zoals het installatieprogramma je stap voor stap uitlegt: zet uit, houd de aan/uit-knop ingedrukt totdat "Loading startup options" verschijnt, kies Omarchy en volg de stappen.
4. Kies bij de eerste keer opstarten het wachtwoord waarmee de schijf van Omarchy wordt versleuteld. Er is geen herstelsleutel: als je het wachtwoord vergeet, kunnen je Omarchy-bestanden niet worden hersteld.

### Schakelen tussen Omarchy en macOS

Zet uit, houd daarna de aan/uit-knop ingedrukt totdat de opstartopties verschijnen en kies er een.

### Goed om te weten

- Op M1- en M2-MacBooks wek je uit de slaapstand door het deksel te openen of op de aan/uit-knop te drukken.
- Nieuwe installaties beginnen op het edge-[kanaal](47-updates.md#four-channels). Er is een stabiel kanaal zoals op elke andere Omarchy-machine: wissel onder _Update > Channel_ in het Omarchy-menu.
- Sluimerstand en Secure Boot zijn niet beschikbaar op Apple Silicon-Macs.
- Vragen of problemen: stel ze in de [Discord](https://discord.gg/tXFUdasqhY).

De [README van het installatieprogramma](https://github.com/omacom/omarchy-mac-installer#readme) behandelt releasekanalen, het bijwerken van het installatieprogramma en het verwijderen van Omarchy.

## Intel-Macs

In een eenvoudige test werd een MacBook Pro uit 2019 36% sneller, alleen door Omarchy te installeren.

![Dezelfde testsuite die eindigt in 396 seconden op macOS en 253 seconden op Omarchy](images/macbook-omarchy.webp)

Op een Intel-Mac moet Omarchy het **enige** geïnstalleerde besturingssysteem zijn. Tijdens de installatie wordt het station gewist en is macOS daarna niet meer opstartbaar. Je kunt macOS later nog wel herstellen via Internet Recovery, als je dat wilt.

### Installeren op een Intel-Mac

Lees eerst [Omarchy installeren](02-getting-started.md) en zorg dat je USB-stick met de x86-ISO klaarligt. Daarna zijn er twee Mac-specifieke onderdelen: de Mac laten opstarten vanaf USB en starten vanaf de stick.

#### 1. Secure Boot uitschakelen

Secure Boot van Apple moet uit staan om zowel de USB-stick als Omarchy zelf op te starten:

1. Zet je Mac uit.
2. Zet hem aan en druk _meteen_ op `Cmd + R` en houd dit ingedrukt totdat je het laadscherm ziet verschijnen.
3. Selecteer je gebruiker en voer je wachtwoord in als daarom wordt gevraagd.
4. Kies in het herstelscherm in de menubalk voor _Utilities > Startup Security Utility_.
5. Voer je wachtwoord in wanneer daarom wordt gevraagd om te authenticeren.
6. Kies **No Security** bij de opties voor Secure Boot.
7. Kies **Allow booting from external or removable media** bij de opties voor External Boot.

#### 2. De installatie starten

1. Steek de USB-stick erin.
2. Herstart je Mac en druk _meteen_ op `Option` en houd dit ingedrukt totdat je een scherm met opstartapparaten ziet.
3. Selecteer het oranje EFI Boot-apparaat.
4. Ga verder met de [installatie zoals normaal](02-getting-started.md).

Het installatieprogramma detecteert Mac-hardware en past de benodigde fixes automatisch toe:

- Broadcom Wi-Fi-drivers en -firmware.
- De FaceTime HD-cameradriver op machines met een Broadcom 1570. De firmware daarvan wordt van Apple gedownload zodra de Mac online is, omdat het installatieprogramma offline werkt.
- De SPI-toetsenborddriver op de MacBook-modellen die hem nodig hebben, en een NVMe-fix voor de slaapstand voor diezelfde modellen.

### Welke Intel-Macs werken, en hoe goed

Wat werkt, hangt vooral af van welke beveiligingschip van Apple de Mac heeft.

| Mac | Model | Chip | Wat je kunt verwachten |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2011) | A1278 (MacBookPro8,1) | Geen | Wordt automatisch ingesteld |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar en geluid werken niet |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar en geluid werken niet |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar en geluid werken niet |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | Geen | Zie [hieronder](#imac-retina-5k-2017) |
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

De T1-chip werd alleen gebruikt in de eerste generatie MacBook Pro-modellen met Touch Bar, vanaf eind 2016. De T2-chip volgde in 2017 en bleef tot de overstap naar Apple Silicon in 2020.

Op T2-modellen stelt het installatieprogramma automatisch de gepatchte `linux-t2`-kernel, de T2-audioconfiguratie, de Broadcom Wi-Fi/Bluetooth-firmware van Apple en ventilatorregeling via `t2fanrd` in. De Touch Bar draait op de ingebouwde Boot Camp-achtige ondersteuning van de kernel.

De community werkt voortdurend aan de resterende tekortkomingen, dus als er een voor jou een probleem is, kom naar #omarchy-on-other in de [Discord](https://discord.gg/tXFUdasqhY) en kijk of er een actuele fix is.

#### iMac Retina 5K (2017)

De 27-inch iMac uit 2017 heeft geen T2-chip, dus het installatieprogramma stelt hem in zoals de andere Intel-Macs. Hij heeft deze bekende problemen:

- Het scherm draait niet op zijn native 5120×2880: het paneel bestaat uit twee tegels, en de standaarddriver stuurt er maar één aan.
- Geluid werkt niet.
- De helderheidsregeling heeft geen effect.
- De slaapstand laat de machine vastlopen, en alleen uit- en weer aanzetten herstelt hem.

Een community-patcher voor dit model herstelt het scherm, het geluid en de helderheid: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### De FaceTime HD-camera

Twee dingen die je moet weten over de ingebouwde camera op Intel-Macs:

**Hij werkt pas als de Mac online is geweest.** De firmware van de camera wordt van Apple gedownload. De download start bij het opstarten en wordt elke 15 minuten opnieuw geprobeerd zolang het netwerk het probleem is; als het bestand van Apple is veranderd, stopt hij en wacht hij op een Omarchy-update. Als de camera niet verschijnt:

| Commando | Wat het doet |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Zegt waarom de download is mislukt |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Probeert de download opnieuw |

Als de download klaar is maar de camera er nog steeds niet is, herstart je om de driver te laden.

**Sluit camera-apps voordat je in sluimerstand gaat.** De cameradriver laat de machine vastlopen als hij geladen is wanneer de Mac in sluimerstand gaat, dus Omarchy laadt hem eerst uit, en hij kan niet worden uitgeladen zolang een app de camera open heeft. In dat geval wordt de sluimerstand geannuleerd met een melding waarin de app wordt genoemd: sluit hem en ga opnieuw in sluimerstand. Dat geldt ook voor automatisch in sluimerstand gaan bij een kritiek lage batterij, en voor suspend-then-hibernate, dat wordt geweigerd voordat hij in slaapstand gaat. Gewone slaapstand wordt door de driver zelf geweigerd zolang de camera open is, zonder melding.

## Kom je van Omarchy Mac

Omarchy Mac, de eerdere Omarchy voor Apple Silicon-Macs, is nu onderdeel van Omarchy voor Apple Silicon, en elke Mac die hem draaide, wordt ondersteund. Je huidige installatie blijft draaien en de systeempakketten ervan worden nog bijgewerkt, maar hij krijgt geen Omarchy-updates meer.

Er is geen deadline en geen in-place upgrade: je maakt een back-up, verwijdert de oude installatie, installeert vers en zet terug. Stap 2 tot en met 5 gebeuren in macOS, dus open deze pagina op je telefoon voordat je herstart.

1. **Maak een back-up vanuit Omarchy, buiten de Mac.** Het verwijderen van de oude installatie wist hem, en macOS kan de Omarchy-schijf niet lezen. Kopieer je thuismap naar een extern station of een andere computer, inclusief SSH- en GPG-sleutels, browserprofielen en werk dat nog niet is gepusht. Sla je pakketlijst op met `pacman -Qqe > ~/packages.txt`. Maak ook een back-up van macOS, aangezien zowel het verwijderen als het installeren de grootte van zijn schijf aanpast.
2. **Start je Mac in macOS.** Zet uit, houd de aan/uit-knop ingedrukt totdat de opstartopties verschijnen en kies macOS.
3. **Installeer de Omarchy Installer** zoals getoond in [Installeren](#installing).
4. **Verwijder de oude installatie.** Open de Omarchy Installer en kies _Installation > Remove Omarchy_. Hij laat zien wat hij zal verwijderen en geeft de ruimte terug aan macOS. Als hij je installatie niet herkent, stopt hij zonder de schijf te veranderen. Vraag om hulp in [Discord](https://discord.gg/tXFUdasqhY) in plaats van partities met de hand te verwijderen, wat macOS kan wissen.
5. **Installeer Omarchy voor Apple Silicon** met het installatieprogramma.
6. **Zet je bestanden terug.** Zet je instellingen stukje bij beetje terug in plaats van heel `~/.config` over de nieuwe standaardinstellingen te kopiëren, aangezien oude instellingen die kunnen overschrijven.
