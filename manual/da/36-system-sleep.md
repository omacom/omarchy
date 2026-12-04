# Systemsøvn

Omarchy aktiverer hvile som standard, og dvale, når den er sat op, men hvis du har problemer med en af delene på din maskine, kan du slå dem fra.

På NVIDIA GB10-maskiner, såsom DGX Spark og ASUS Ascent GX10, er hvile og dvale slået fra, ligesom i NVIDIA's DGX OS, fordi søvn endnu ikke er vist at virke på den hardware. Kontakten til hvile og opsætningen af dvale gælder ikke der. For at slå søvn til igen skal du fjerne `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` med `sudo rm`; Hvile vender derefter tilbage til menuen, og dvale kan sættes op som på andre maskiner. Kørsel af `sudo omarchy apply hardware --install-user "$USER"` sætter filen tilbage.

### Strømprofiler

På en bærbar husker Omarchy din strømprofil separat for tilsluttet strøm og kørsel på batteri og skifter mellem de to, når du sætter stikket i og tager det ud. Fra start betyder det performance på AC og balanced på batteri.

Den hurtigste måde at ændre den på er strømpanelet i den øverste bjælke (`Super + Ctrl + P`), som viser de profiler, din maskine tilbyder. På understøttede bærbare indstiller den også en opladningsgrænse med en opladning til 100% til, når du rejser.

Du kan se, hvad din maskine tilbyder, med `omarchy powerprofiles list` og indstille den, du ønsker for den tilstand, du aktuelt er i, med `omarchy powerprofiles set autodetect power-saver`. For at indstille den anden tilstand uden at tage stikket ud skal du navngive den direkte: `omarchy powerprofiles set battery power-saver`. Uanset hvad du vælger, er det det, du får tilbage, næste gang du er i den tilstand.

### Slå hvile til/fra

Du slår hvile til/fra ved at køre `omarchy toggle suspend` fra terminalen. Det viser/skjuler blot indstillingen under _System_ (eller `Super + Esc`), og derefter kan du se, om den virker konsekvent på dit system. Hvis ikke, kan du skjule den igen med den samme kommando.

### Slå dvale til/fra

Du sætter dvale op ved at køre `omarchy hibernation setup` fra terminalen (den er ikke tilgængelig på Apple Silicon Macs). Dvale opretter et /swap-undervolumen på dit opstartsdrev på størrelse med din fysiske RAM-allokering, så sørg for, at du har rigeligt med plads til overs. På en 32GB-maskine skal du altid have 32GB+ ledig plads til dette volumen. Dvale virker med både systemd-boot og Limine, men ikke, mens [Secure Boot](48-security.md#secure-boot) er slået til.

Når den er sat op, vil du se dvaleindstillingen under _System_ (eller `Super + Esc`), og derefter kan du se, om den virker konsekvent på dit system. Hvis ikke, kan du fjerne den igen ved at køre `omarchy hibernation remove`.
