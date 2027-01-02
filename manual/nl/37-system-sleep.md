# Energie, slaapstand en sluimerstand

Dit hoofdstuk behandelt hoe je machine energie bespaart: het energieprofiel waarin ze draait, de slaapstand (slapen, waarbij je sessie in het geheugen blijft staan) en de sluimerstand (je sessie wordt op schijf opgeslagen en de machine wordt uitgeschakeld). De slaapstand staat standaard aan. De sluimerstand stel je in met één commando. Werkt een van beide niet goed op jouw hardware, dan kun je die uitschakelen.

### Energieprofielen

Een energieprofiel weegt prestaties af tegen de batterijduur. Op een laptop onthoudt Omarchy je profiel afzonderlijk voor aangesloten op netstroom en werken op de batterij, en schakelt het tussen de twee zodra je de stekker aansluit of loskoppelt. Standaard betekent dat prestaties op netstroom en gebalanceerd op de batterij.

De snelste manier om het te wijzigen is het energiepaneel in de bovenste balk (`Super + Ctrl + P`), dat de profielen toont die je machine aanbiedt. Heeft je laptop een prestatietoets, dan doorloopt die ze een voor een. Op ondersteunde laptops stelt het ook een laadlimiet in, met bijladen tot 100% voor wanneer je reist.

![Het energiepaneel met de batterijlading, de gezondheid, een dag aan batterijgeschiedenis en de drie energieprofielen](images/power-panel.webp)

Vanaf de terminal:

| Commando | Wat het doet |
| --- | --- |
| `omarchy powerprofiles list` | Toont de profielen die je machine aanbiedt |
| `omarchy powerprofiles set autodetect power-saver` | Stelt het profiel in voor de toestand waarin je je nu bevindt |
| `omarchy powerprofiles set battery power-saver` | Stelt het profiel in voor een toestand op naam, zonder iets los te koppelen |

Wat je ook kiest, dat krijg je de volgende keer dat je in die toestand bent weer terug.

Op een machine met erg weinig geheugen, of een die alles wat ze heeft aan één taak moet geven, kun je Omarchy helemaal zonder de bovenste balk, panelen en animaties draaien. Zie [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Slaapstand in- of uitschakelen

De slaapstand staat in het systeemmenu, onder _System_ in het Omarchy-menu of met `Super + Esc`. Het deksel van een laptop sluiten terwijl je op de batterij werkt, zet haar ook in de slaapstand (zie [beeldschermen](34-monitors.md#extending-and-mirroring-laptop-displays) voor wat het deksel doet wanneer je op netstroom bent aangesloten).

Werkt de slaapstand op jouw machine niet betrouwbaar, voer dan `omarchy toggle suspend` uit in de terminal om de optie uit het systeemmenu te verbergen. Met hetzelfde commando haal je haar weer terug.

### Sluimerstand in- of uitschakelen

De sluimerstand is pas ingesteld zodra je erom vraagt:

1. Zorg dat je voldoende schijfruimte hebt. De sluimerstand maakt een `/swap`-volume aan op je opstartschijf ter grootte van je RAM, dus op een machine met 32GB heb je er altijd 32GB+ vrij voor nodig.
2. Voer `omarchy hibernation setup` uit in de terminal.
3. Zoek de optie voor de sluimerstand in het systeemmenu (_System_ of `Super + Esc`) en kijk of ze op jouw systeem betrouwbaar werkt.

Zo niet, verwijder haar dan weer met `omarchy hibernation remove`.

De sluimerstand werkt met beide bootloaders (systemd-boot of Limine), maar niet zolang [Secure Boot](49-security.md#secure-boot) aanstaat, en ze is niet beschikbaar op Apple Silicon-Macs.

### NVIDIA DGX Spark en andere GB10-machines

Op NVIDIA GB10-machines, zoals de DGX Spark en de ASUS Ascent GX10, zijn de slaapstand en de sluimerstand uitgeschakeld, net als in NVIDIA's DGX OS, omdat nog niet is aangetoond dat slapen op die hardware werkt. De schakelaar voor de slaapstand en het instellen van de sluimerstand zijn daar niet van toepassing.

Wil je slapen toch weer inschakelen, verwijder dan `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` met `sudo rm`. De slaapstand keert dan terug in het menu en de sluimerstand kan worden ingesteld zoals op andere machines. Met het uitvoeren van `sudo omarchy apply hardware --install-user "$USER"` zet je het bestand weer terug.
