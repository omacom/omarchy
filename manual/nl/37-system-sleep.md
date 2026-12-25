# Energie, slaapstand & sluimerstand

Dit hoofdstuk behandelt hoe je machine energie bespaart: het energieprofiel waarin hij draait, de slaapstand (slapen, waarbij je sessie in het geheugen bewaard blijft) en de sluimerstand (je sessie op schijf opgeslagen en de machine uitgeschakeld). De slaapstand staat standaard aan. De sluimerstand stel je in met één commando. Als een van beide op jouw hardware niet goed werkt, kun je het uitzetten.

### Energieprofielen

Een energieprofiel wisselt prestaties in tegen batterijduur. Op een laptop onthoudt Omarchy je profiel afzonderlijk voor aangesloten op netstroom en draaiend op de batterij, en wisselt het tussen de twee zodra je de stekker aansluit of loskoppelt. Standaard betekent dat performance op netstroom en balanced op de batterij.

De snelste manier om het te wijzigen is het energiepaneel in de bovenbalk (`Super + Ctrl + P`), dat de profielen toont die je machine aanbiedt. Op ondersteunde laptops stelt het ook een laadlimiet in, met bijladen tot 100% voor wanneer je op reis gaat.

![Het energiepaneel met batterijlading, gezondheid, een dag batterijgeschiedenis en de drie energieprofielen](images/power-panel.webp)

Vanuit de terminal:

| Command | Wat het doet |
| --- | --- |
| `omarchy powerprofiles list` | Toont de profielen die je machine aanbiedt |
| `omarchy powerprofiles set autodetect power-saver` | Stelt het profiel in voor de toestand waarin je je momenteel bevindt |
| `omarchy powerprofiles set battery power-saver` | Stelt het profiel voor een toestand in op naam, zonder iets los te koppelen |

Wat je ook kiest, dat krijg je de volgende keer dat je in die toestand zit weer terug.

Op een machine met erg weinig geheugen, of een die alles wat hij heeft aan één taak moet geven, kun je Omarchy helemaal zonder de bovenbalk, panelen en animaties draaien. Zie [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Slaapstand aan-/uitzetten

De slaapstand staat in het systeemmenu, onder _System_ in het Omarchy-menu of met `Super + Esc`. Het sluiten van het deksel van een laptop op de batterij zet hem ook in de slaapstand (zie [beeldschermen](34-monitors.md#extending-and-mirroring-laptop-displays) voor wat het deksel doet wanneer je op netstroom bent aangesloten).

Als de slaapstand op jouw machine niet consistent werkt, voer dan `omarchy toggle suspend` uit in de terminal om de optie uit het systeemmenu te verbergen. Met hetzelfde commando haal je hem terug.

### Sluimerstand aan-/uitzetten

De sluimerstand is pas ingesteld als je erom vraagt:

1. Zorg dat je de schijfruimte hebt. De sluimerstand maakt een `/swap`-volume aan op je opstartschijf ter grootte van je RAM, dus op een machine met 32GB heb je er altijd 32GB+ vrij voor nodig.
2. Voer `omarchy hibernation setup` uit in de terminal.
3. Zoek de optie voor de sluimerstand in het systeemmenu (_System_ of `Super + Esc`) en kijk of die consistent werkt op jouw systeem.

Als dat niet zo is, verwijder hem dan weer met `omarchy hibernation remove`.

De sluimerstand werkt met beide bootloaders (systemd-boot of Limine), maar niet zolang [Secure Boot](49-security.md#secure-boot) aanstaat, en hij is niet beschikbaar op Apple Silicon Macs.

### NVIDIA DGX Spark en andere GB10-machines

Op NVIDIA GB10-machines, zoals de DGX Spark en de ASUS Ascent GX10, zijn de slaapstand en de sluimerstand uitgeschakeld, net als in NVIDIA's DGX OS, omdat nog niet is aangetoond dat slapen op die hardware werkt. De schakelaar voor de slaapstand en het instellen van de sluimerstand zijn daar niet van toepassing.

Om slapen toch weer aan te zetten, verwijder je `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` met `sudo rm`. De slaapstand keert dan terug in het menu, en de sluimerstand kan worden ingesteld zoals op andere machines. Door `sudo omarchy apply hardware --install-user "$USER"` uit te voeren, zet je het bestand terug.
