# Strøm, hvile og dvale

Dette kapitel dækker, hvordan din maskine sparer strøm: den strømprofil, den kører med, hvile (søvn, hvor din session bevares i hukommelsen) og dvale (hvor din session gemmes på disken, og maskinen slukkes). Hvile er slået til som standard. Dvale kræver én kommando at sætte op. Hvis en af dem opfører sig dårligt på din hardware, kan du slå den fra.

### Strømprofiler

En strømprofil afvejer ydeevne mod batteritid. På en bærbar husker Omarchy din profil separat for tilsluttet strøm og for kørsel på batteri, og skifter mellem de to, når du sætter strøm til og tager den fra. Fra start betyder det ydeevne på AC og balanceret på batteri.

Den hurtigste måde at ændre den på er strømpanelet i den øverste bjælke (`Super + Ctrl + P`), som viser de profiler, din maskine tilbyder. Hvis din bærbare har en ydeevnetast, bladrer den igennem dem. På understøttede bærbare indstiller det også en opladningsgrænse, med en opfyldning til 100% til, når du rejser.

![Strømpanelet, der viser batteriopladning, tilstand, en dags batterihistorik og de tre strømprofiler](images/power-panel.webp)

Fra terminalen:

| Kommando | Hvad den gør |
| --- | --- |
| `omarchy powerprofiles list` | Viser de profiler, din maskine tilbyder |
| `omarchy powerprofiles set autodetect power-saver` | Indstiller profilen for den tilstand, du er i lige nu |
| `omarchy powerprofiles set battery power-saver` | Indstiller profilen for en tilstand efter navn, uden at du skal trække noget ud |

Uanset hvad du vælger, er det det, du får igen, næste gang du er i den tilstand.

På en maskine med meget lidt hukommelse, eller en, der skal give alt, hvad den har, til et enkelt job, kan du køre Omarchy helt uden den øverste bjælke, paneler og animationer. Se [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Slå hvile til og fra

Hvile findes i systemmenuen under _System_ i Omarchy-menuen eller på `Super + Esc`. At lukke en bærbar computers låg, mens den kører på batteri, sætter den også i hvile (se [skærme](34-monitors.md#extending-and-mirroring-laptop-displays) for, hvad låget gør, når du er tilsluttet strøm).

Hvis hvile ikke virker pålideligt på din maskine, så kør `omarchy toggle suspend` i terminalen for at skjule valgmuligheden fra systemmenuen. Samme kommando bringer den tilbage.

### Slå dvale til og fra

Dvale er ikke sat op, før du beder om det:

1. Sørg for, at du har diskpladsen. Dvale opretter et `/swap`-volumen på dit bootdrev på størrelse med din RAM, så på en 32GB-maskine får du altid brug for 32GB+ ledig plads til den.
2. Kør `omarchy hibernation setup` i terminalen.
3. Se efter dvale-valgmuligheden i systemmenuen (_System_ eller `Super + Esc`), og se, om den virker pålideligt på dit system.

Hvis den ikke gør, så fjern den igen med `omarchy hibernation remove`.

Dvale virker med begge bootloadere (systemd-boot eller Limine), men ikke mens [Secure Boot](49-security.md#secure-boot) er slået til, og den er ikke tilgængelig på Apple Silicon Macs.

### NVIDIA DGX Spark og andre GB10-maskiner

På NVIDIA GB10-maskiner, såsom DGX Spark og ASUS Ascent GX10, er hvile og dvale slået fra, ligesom de er i NVIDIA's DGX OS, fordi søvn endnu ikke har vist sig at virke på den hardware. Kontakten til hvile og opsætningen af dvale gælder ikke dér.

For alligevel at slå søvn til igen skal du fjerne `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` med `sudo rm`. Derefter vender hvile tilbage til menuen, og dvale kan sættes op som på andre maskiner. At køre `sudo omarchy apply hardware --install-user "$USER"` lægger filen tilbage.
