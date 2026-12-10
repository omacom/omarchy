# Konfigurasjonsfiler (Dotfiles)

Nesten alt ved Omarchy er angitt i rene tekstfiler, og å endre oppsettet ditt betyr å redigere en av dem. På Linux kalles disse dotfiles, fordi de ligger i skjulte mapper som har navn som starter med et punktum. Det er to steder du må kjenne til:

- `~/.config` inneholder filene dine, for endringene dine. Oppdateringer lar dem være i fred, bortsett fra i de sjeldne tilfellene der en oppdatering må gjenopprette en konfigurasjon til originalen, og da beholdes din versjon ved siden av den som en `.bak.<timestamp>`-fil.
- `/usr/share/omarchy` inneholder Omarchys egne standardinnstillinger. Ikke rediger disse: de tilhører Omarchy-pakken, så endringene dine blir rett og slett overskrevet ved neste oppdatering. For å endre en standardinnstilling, overstyr verdien i `~/.config` i stedet.

Den enkleste veien inn er Omarchy-menyen (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ og _Setup > Config > [file]_ åpner de viktigste konfigurasjonene i redigeringsprogrammet ditt (Plain på nye installasjoner, Neovim på maskiner installert før 4.6; endre det under _Setup > Defaults > Editor_). Når du redigerer en fil på denne måten, startes alt som trenger omstart, på nytt for deg når du lukker redigeringsprogrammet.

### De viktigste filene

| Fil | Formål |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hovedkonfigurasjonen for Hyprland. Laster standardinnstillingene fra Omarchy pluss overstyringsfilene dine nedenfor. [Les mer om Hyprland-konfigurasjoner](https://wiki.hypr.land/Configuring/). |
| `~/.config/hypr/bindings.lua` | Dine egne hurtigtaster og overstyringer av standardinnstillingene. |
| `~/.config/hypr/monitors.lua` | Skjerminnstillinger som skjermpanelet ikke dekker, som rotasjon, ekstra moduser eller å holde en skjerm avskrudd. |
| `~/.config/hypr/input.lua` | Styrer tastaturoppsettet, musen og styreflateinnstillingene dine. |
| `~/.config/hypr/looknfeel.lua` | Styrer mellomrom, kanter, animasjoner og resten av utseendet. |
| `~/.config/hypr/autostart.lua` | Styrer ekstra prosesser som startes med økten. |
| `~/.config/omarchy/shell.json` | Styrer Omarchy-skallet: posisjon og oppsett for linjen og widgeter, pluss tidspunkter for skjermsparer, lås og inaktivitet. |
| `~/.config/foot/foot.ini` | Styrer terminalen din (foot er standarden). |
| `~/.XCompose` | Definerer emoji med hurtigtilgang og autofullføring av navn/e-post. Sørg for å kjøre `omarchy restart xcompose` etter at du har gjort endringer. |

Hvis du ender opp med å gjøre mange endringer for å finjustere ditt eget oppsett, er det lurt å sikkerhetskopiere alle disse dotfilene. [Stow er en flott måte å gjøre det på](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Tilbakestilling til standardinnstillingene

Hvis du roter til konfigurasjonen din, finnes det tre nivåer av angre, fra mildt til drastisk:

| Hva | Hvordan | Hva den gjør |
| --- | --- | --- |
| Én konfigurasjon | _Update > Config_ i Omarchy-menyen | Tilbakestiller konfigurasjonen du velger, til Omarchys standard |
| Alle konfigurasjoner | `omarchy reinstall configs` | Tilbakestiller alle konfigurasjoner til standarden |
| Konfigurasjoner og pakker | `omarchy reinstall` | Installerer alle standardpakkene fra Omarchy på nytt, setter deg på stable-kanalen (edge på Apple Silicon), nedgraderer eventuelle pakker som er for nye, og tilbakestiller alle konfigurasjonsfilene |

Alle tre overskriver dine egne endringer i konfigurasjonene de tilbakestiller, så kopier alt du vil beholde, først.

Hvis problemet kom fra en oppdatering i stedet for dine egne redigeringer, [rull tilbake til et øyeblikksbilde](48-system-snapshots.md) i stedet.

### Endre en hurtigtast

Du kan endre nesten alle standardinnstillinger fra `~/.config`, som standardhurtigtastene. Rediger `~/.config/hypr/bindings.lua` for for eksempel å erstatte [Obsidian](https://obsidian.md/) med [Joplin](https://joplinapp.org/) (installer med `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` fjerner den eksisterende bindingen før den legger til erstatningen. Den tar de samme argumentene som `o.bind`, inkludert oppstartshjelpere og bindingsalternativer. Bruk `o.bind` for å legge til en binding, eller `hl.unbind` for å fjerne en uten å erstatte den.

### Starte dine egne apper med økten

Hvis du vil at noe skal kjøre hver gang du logger inn, som en synkroniseringsdaemon, en chat-app eller ditt eget skript, legger du det i `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Det starter kommandoen som en del av økten, så den ryddes ordentlig opp når du logger ut igjen.

### Legge til dine egne shell-eksporter, funksjoner og aliaser

Omarchy leveres med en haug ergonomiske aliaser og nyttige funksjoner, men det er svært vanlig å ville legge til dine egne. Legg til aliaser, funksjoner og eksporter i `~/.bashrc`. Denne filen blir ikke overskrevet ved oppdateringer. Hvis du vil endre noen av Omarchys standardinnstillinger, kan du også trygt gjøre det her.

### Angi miljøvariabler for skrivebordet

Variabler som hele skrivebordet skal se, ikke bare terminalen din, hører hjemme i filer under `~/.config/uwsm/env.d/` (UWSM er øktbehandleren som starter skrivebordet). Disse filene kjøres før skrivebordet ditt starter, så en shell-feil i en av dem kan sende deg tilbake til innloggingsskjermen. Hold en terminal som fungerer, åpen mens du redigerer dem. For å deaktivere en overstyring, flytt den ut av `env.d`. Se [gjenoppretting av innlogging](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) hvis en endring hindrer innlogging.

### Legge til dine egne menyoppføringer

Omarchy-menyen (`Super + Space`) kan utvides med dine egne rader ved å redigere `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Oppføringer nøkles med en punktdelt id, og det er id-en som plasserer dem i treet, så `personal` vises på rotmenyen og `personal.notes` vises inni den:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Bruker du en eksisterende id på nytt, overstyrer du den raden i stedet for å legge til en ny. Filen leveres med alle de tilgjengelige feltene dokumentert som kommentarer.

### Kjøre skript ved systemhendelser

Omarchy utløser hooks ved en håndfull anledninger, og du kan henge dine egne skript på dem. De ligger i `~/.config/omarchy/hooks/<event>.d/`, én mappe per hendelse, og hver fil der som ikke ender på `.sample`, kjøres med bash, som din bruker, når hendelsen inntreffer:

| Hendelse | Når den kjøres |
| ----- | ------------ |
| `post-boot` | Rett etter at skrivebordet har startet |
| `post-update` | Mot slutten av `omarchy update`, etter pakker, migreringer og omstart av tjenester, før mise-verktøy oppdateres |
| `pre-refresh-pacman` | Etter at `omarchy refresh pacman` har synkronisert pakkekonfigurasjonen på nytt, før den oppdaterer pakker; et kanalbytte kjører den under det samme oppfriskningstrinnet |
| `theme-set` | Etter et temaskifte (temanavn i `$1`) |
| `font-set` | Etter et fontskifte (fontnavn i `$1`) |
| `battery-low` | Når batteriet blir lavt (prosentandel i `$1`) |

Hver av disse mappene inneholder allerede en `.sample`-fil som viser formen til en hook. Fjern `.sample` fra navnet for å sette den i arbeid. For å installere et skript du har skrevet et annet sted, bruker du `omarchy hook install post-boot ~/my-hook`, som kopierer det inn og gjør det kjørbart.

To merknader om pakke-hookene:

- `pre-refresh-pacman` er stedet der egendefinerte pakkebrønner eller `IgnorePkg`-linjer hører hjemme, siden den kjøres før pakketransaksjonen.
- En hook som bruker `sudo`, vil ikke be om passordet ditt igjen: `post-update` kjøres mens sudo-autorisasjonen til `omarchy update` fortsatt er fersk, og `pre-refresh-pacman` kjøres rett etter at `omarchy refresh pacman` selv har brukt sudo.

### Hakke på selve Omarchy

Hør her, dette er din datamaskin. Du kan gjøre hva du vil med den. Men hvis du insisterer på å endre de interne Omarchy-filene, ikke rediger `/usr/share/omarchy`. Bytt til dev-kanalen via _Update > Channel > Dev_ i stedet. Det lenker Omarchy til en git-utsjekking av kildekoden i `~/omarchy`, som du fritt kan endre så mye hjertet ditt begjærer. Det er ingen her som skal fortelle deg hva du skal gjøre!
