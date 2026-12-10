# Strøm, slumretilstand og dvale

Dette kapitel dækker, hvordan din maskine sparer strøm: den strømprofil, den kører med, slumretilstand (hvile, hvor din session bliver i hukommelsen) og dvale (din session gemmes på disken, og maskinen slukkes). Slumretilstand er slået til som standard. Dvale kræver én kommando at sætte op. Hvis en af dem opfører sig dårligt på din hardware, kan du slå den fra.

### Strømprofiler

En strømprofil er et kompromis mellem ydeevne og batterilevetid. På en bærbar husker Omarchy din profil separat for tilsluttet strøm og batteridrift og skifter mellem de to, når du sætter strøm til eller tager det fra. Fra start betyder det ydeevne på AC og balanceret på batteri.

Den hurtigste måde at ændre den på er strømpanelet i den øverste linje (`Super + Ctrl + P`), som viser de profiler, din maskine tilbyder. På understøttede bærbare kan du også indstille en opladningsgrænse med en opfyldning til 100 % til, når du skal ud at rejse.

![Strømpanelet, der viser batteriopladning, tilstand, en dags batterihistorik og de tre strømprofiler](images/power-panel.webp)

Fra terminalen:

| Command | What it does |
| --- | --- |
| `omarchy powerprofiles list` | Viser de profiler, din maskine tilbyder |
| `omarchy powerprofiles set autodetect power-saver` | Indstiller profilen for den tilstand, du er i lige nu |
| `omarchy powerprofiles set battery power-saver` | Indstiller profilen for en tilstand ved navn, uden at tage strømmen fra noget |

Uanset hvad du vælger, er det det, du får igen, næste gang du er i den tilstand.

På en maskine med meget lidt hukommelse, eller en, der skal give alt, hvad den har, til ét enkelt job, kan du køre Omarchy helt uden den øverste linje, paneler og animationer. Se [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Slå slumretilstand til/fra

Slumretilstand findes i systemmenuen under _System_ i Omarchy-menuen eller på `Super + Esc`. Lukker du låget på en bærbar på batteri, går den også i slumretilstand (se [skærme](34-monitors.md#extending-and-mirroring-laptop-displays) for, hvad låget gør, når du har strøm tilsluttet).

Hvis slumretilstand ikke virker konsekvent på din maskine, så kør `omarchy toggle suspend` i terminalen for at skjule muligheden i systemmenuen. Samme kommando bringer den tilbage.

### Slå dvale til/fra

Dvale er ikke sat op, før du beder om det:

1. Sørg for, at du har diskpladsen. Dvale opretter en `/swap`-diskenhed på dit bootdrev på størrelse med din RAM, så på en 32GB-maskine skal du altid have 32GB+ ledig plads til den.
2. Kør `omarchy hibernation setup` i terminalen.
3. Kig efter dvalemuligheden i systemmenuen (_System_ eller `Super + Esc`), og se, om den virker konsekvent på dit system.

Hvis den ikke gør, så fjern den igen med `omarchy hibernation remove`.

Dvale virker med begge bootloadere (systemd-boot eller Limine), men ikke mens [Secure Boot](49-security.md#secure-boot) er slået til, og den er ikke tilgængelig på Apple Silicon Macs.

### NVIDIA DGX Spark og andre GB10-maskiner

På NVIDIA GB10-maskiner som DGX Spark og ASUS Ascent GX10 er slumretilstand og dvale slået fra, ligesom de er i NVIDIA's DGX OS, fordi hvile endnu ikke har vist sig at virke på den hardware. Knappen til at slå slumretilstand til/fra og opsætningen af dvale gælder ikke dér.

Hvis du vil slå hvile til igen alligevel, så fjern `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` med `sudo rm`. Så vender slumretilstand tilbage til menuen, og dvale kan sættes op som på andre maskiner. Kører du `sudo omarchy apply hardware --install-user "$USER"`, kommer filen tilbage.
