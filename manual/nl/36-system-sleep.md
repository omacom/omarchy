# Slaapstand van het systeem

Omarchy schakelt suspend standaard in, en hibernation zodra het is ingesteld, maar als je problemen hebt met een van beide op je machine, kun je ze uitschakelen.

Op NVIDIA GB10-machines, zoals de DGX Spark en de ASUS Ascent GX10, zijn suspend en hibernation uitgeschakeld, net als in NVIDIA's DGX OS, omdat nog niet is aangetoond dat slaapstand op die hardware werkt. De suspend-schakelaar en de hibernation-instelling zijn daar niet van toepassing. Om slaapstand weer in te schakelen, verwijder je `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` met `sudo rm`; Suspend verschijnt dan weer in het menu, en hibernation kan worden ingesteld zoals op andere machines. Door `sudo omarchy apply hardware --install-user "$USER"` uit te voeren, zet je het bestand terug.

### Energieprofielen

Op een laptop onthoudt Omarchy je energieprofiel afzonderlijk voor aangesloten op netstroom en werken op de batterij, en schakelt het tussen de twee zodra je de stekker aansluit of loskoppelt. Standaard betekent dat performance op AC en balanced op de batterij.

De snelste manier om het te wijzigen is het energiepaneel in de bovenbalk (`Super + Ctrl + P`), waarin de profielen staan die je machine aanbiedt. Op ondersteunde laptops stelt het ook een laadlimiet in, met een aanvulling tot 100% voor wanneer je op reis bent.

Je kunt zien wat je machine aanbiedt met `omarchy powerprofiles list`, en het profiel instellen dat je wilt voor de toestand waarin je je momenteel bevindt met `omarchy powerprofiles set autodetect power-saver`. Om de andere toestand in te stellen zonder iets los te koppelen, geef je die rechtstreeks op: `omarchy powerprofiles set battery power-saver`. Wat je ook kiest, dat krijg je de volgende keer dat je in die toestand bent weer terug.

### Suspend omschakelen

Je schakelt suspend om door `omarchy toggle suspend` uit te voeren vanuit de terminal. Dat toont/verbergt alleen de optie onder _System_ (of `Super + Esc`), waarna je kunt kijken of het consistent werkt op je systeem. Zo niet, dan kun je het met hetzelfde commando weer verbergen.

### Hibernation omschakelen

Je stelt hibernation in door `omarchy hibernation setup` uit te voeren vanuit de terminal (het is niet beschikbaar op Apple Silicon Macs). Hibernation maakt een /swap-subvolume aan op je opstartschijf ter grootte van je fysieke RAM-toewijzing, dus zorg ervoor dat je genoeg ruimte over hebt. Op een machine met 32GB heb je voor dit volume altijd 32GB+ vrij nodig. Hibernation werkt met zowel systemd-boot als Limine, maar niet terwijl [Secure Boot](48-security.md#secure-boot) aanstaat.

Eenmaal ingesteld zie je de hibernation-optie onder _System_ (of `Super + Esc`), waarna je kunt kijken of het consistent werkt op je systeem. Zo niet, dan kun je het weer verwijderen door `omarchy hibernation remove` uit te voeren.
