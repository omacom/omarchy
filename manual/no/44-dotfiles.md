# Konfigurasjonsfiler (dotfiles)

Nesten alt ved Omarchy er satt i vanlige tekstfiler, og å endre oppsettet ditt betyr å redigere en av dem. På Linux kalles disse dotfiles, fordi de ligger i skjulte mapper der navnet starter med et punktum. Det er to steder du må kjenne til:

- `~/.config` inneholder filene dine, for endringene dine. Oppdateringer lar dem være i fred, bortsett fra ved de sjeldne tilfellene der en oppdatering må gjenopprette en konfigurering til originalen, og da blir versjonen din beholdt ved siden av den som en `.bak.<timestamp>`-fil.
- `/usr/share/omarchy` inneholder Omarchys egne standardinnstillinger. Ikke rediger disse: de tilhører Omarchy-pakken, så endringene dine blir rett og slett overskrevet ved neste oppdatering. For å endre en standardinnstilling overstyrer du i stedet verdien i `~/.config`.

Den enkleste veien inn er Omarchy-menyen (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_ og _Setup > Config > [file]_ åpner de viktigste konfigureringene i editoren din (Plain på nye installasjoner, Neovim på maskiner installert før 4.6; endre den under _Setup > Defaults > Editor_). Når du redigerer en fil på denne måten, blir alt som må startes på nytt startet på nytt for deg når du lukker editoren.

### De viktigste filene

| Fil | Formål |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hovedkonfigureringen for Hyprland. Laster Omarchys standardinnstillinger pluss overstyringsfilene dine nedenfor. [Lær mer om Hyprland-konfigureringer](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Dine egne hurtigtaster og overstyringer av standardinnstillingene. |
| `~/.config/hypr/monitors.lua` | Skjerminnstillinger som skjermpanelet ikke dekker, som rotasjon, ekstra moduser eller å holde en skjerm av. |
| `~/.config/hypr/input.lua` | Styrer tastaturoppsettet, musen og styreflateinnstillingene dine. |
| `~/.config/hypr/looknfeel.lua` | Styrer mellomrom, kanter, animasjoner og resten av utseendet. |
| `~/.config/hypr/autostart.lua` | Styrer ekstra prosesser som startes med økten. |
| `~/.config/omarchy/shell.json` | Styrer Omarchy-skallet: posisjon på linjen, oppsett og widgets, pluss tidspunkter for skjermsparer, lås og inaktivitet. |
| `~/.config/foot/foot.ini` | Styrer terminalen din (foot er standarden). |
| `~/.XCompose` | Definerer emoji med hurtigtilgang og autofullføringen av navn/e-post. Pass på å kjøre `omarchy restart xcompose` etter at du har gjort endringer. |

Hvis du ender opp med å gjøre mange endringer for å tilpasse ditt eget oppsett, er det lurt å sikkerhetskopiere alle disse dotfiles. [Stow er en flott måte å gjøre det på](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Tilbakestille til standardinnstillingene

Hvis du roter til konfigureringen din, finnes det tre nivåer av angre, fra mildt til drastisk:

| Hva | Hvordan | Hva det gjør |
| --- | --- | --- |
| Én konfigurering | _Update > Config_ i Omarchy-menyen | Tilbakestiller konfigureringen du velger til Omarchys standard |
| Alle konfigureringer | `omarchy reinstall configs` | Tilbakestiller alle konfigureringer til standarden |
| Konfigureringer og pakker | `omarchy reinstall` | Reinstallerer alle standardpakkene i Omarchy, setter deg på stable-kanalen (edge på Apple Silicon), nedgraderer eventuelle pakker som er for nye, og tilbakestiller alle konfigurasjonsfilene |

Alle tre overskriver dine egne endringer i konfigureringene de tilbakestiller, så kopier alt du vil beholde først.

Hvis problemet kom fra en oppdatering i stedet for fra dine egne redigeringer, [rull tilbake til et øyeblikksbilde](48-system-snapshots.md) i stedet.

### Endre en hurtigtast

Du kan endre nesten alle standardinnstillinger fra `~/.config`, som standardhurtigtastene. Rediger `~/.config/hypr/bindings.lua` for å for eksempel erstatte [Obsidian](https://obsidian.md/) med [Joplin](https://joplinapp.org/) (installer med `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` fjerner den eksisterende bindingen før den legger til erstatningen. Den tar de samme argumentene som `o.bind`, inkludert oppstartshjelpere og bindingsalternativer. Bruk `o.bind` for å legge til en binding, eller `hl.unbind` for å fjerne én uten å erstatte den.

### Starte dine egne apper med økten

Hvis du vil at noe skal kjøre hver gang du logger inn, som en synkroniseringstjeneste, en chat-app eller ditt eget skript, legger du det i `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Det starter kommandoen som en del av økten, så den blir ryddet ordentlig opp når du logger ut igjen.

### Legge til dine egne shell-eksporter, funksjoner og aliaser

Omarchy leveres med en haug av ergonomiske aliaser og nyttige funksjoner, men det er veldig vanlig å ville legge til sine egne. Legg til aliaser, funksjoner og eksporter i `~/.bashrc`. Denne filen blir ikke overskrevet ved oppdateringer. Hvis du vil endre noen av Omarchys standardinnstillinger, kan du også trygt gjøre det her.

### Sette miljøvariabler for skrivebordet

Variabler som hele skrivebordet skal se, inkludert grafiske apper, hører hjemme i filer under `~/.config/uwsm/env.d/`. Hjelperen for Omarchy-økter leser disse Bash-filene før den starter Hyprland. Hold en terminal som fungerer åpen mens du redigerer dem. For å deaktivere en overstyring flytter du den ut av `env.d`. Se [gjenoppretting av pålogging](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) hvis en endring hindrer deg i å logge inn.

### Legge til dine egne menyelementer

Omarchy-menyen (`Super + Space`) kan utvides med dine egne rader ved å redigere `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Elementene er nøklet med en prikket id, og det er id-en som plasserer dem i treet, så `personal` vises på rotmenyen og `personal.notes` vises inni den:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Gjenbruker du en eksisterende id, overstyrer du den raden i stedet for å legge til en ny. Filen leveres med alle tilgjengelige felt dokumentert som kommentarer.

### Kjøre skript ved systemhendelser

Omarchy fyrer av hooks ved en håndfull øyeblikk, og du kan henge dine egne skript på dem. De ligger i `~/.config/omarchy/hooks/<event>.d/`, én mappe per hendelse, og alle filer der inne som ikke slutter på `.sample` kjøres med bash, som brukeren din, når hendelsen inntreffer:

| Hendelse | Når den kjører |
| ----- | ------------ |
| `post-boot` | Rett etter at skrivebordet har startet |
| `post-update` | Mot slutten av `omarchy update`, etter pakker, migreringer og omstarter av tjenester, før mise-verktøy oppdateres |
| `pre-refresh-pacman` | Etter at `omarchy refresh pacman` har synkronisert pakkekonfigureringen på nytt, før den oppdaterer pakker; et kanalbytte kjører den under det samme refresh-steget |
| `theme-set` | Etter en temabytte (temanavn i `$1`) |
| `font-set` | Etter en fontbytte (fontnavn i `$1`) |
| `battery-low` | Når batteriet blir lavt (prosent i `$1`) |

Hver av de mappene inneholder allerede en `.sample`-fil som viser formen til en hook. Slipp `.sample` fra navnet for å sette den i arbeid. For å installere et skript du har skrevet et annet sted bruker du `omarchy hook install post-boot ~/my-hook`, som kopierer det inn og gjør det kjørbart.

To merknader om pakke-hooks:

- `pre-refresh-pacman` er der egendefinerte pakkebrønner eller `IgnorePkg`-linjer hører hjemme, siden den kjører før pakketransaksjonen.
- En hook som bruker `sudo` vil ikke be om passordet ditt igjen: `post-update` kjører mens sudo-autoriseringen fra `omarchy update` fortsatt er fersk, og `pre-refresh-pacman` kjører rett etter at `omarchy refresh pacman` selv har brukt sudo.

### Hakke på selve Omarchy

Hør her, dette er datamaskinen din. Du kan gjøre akkurat hva du vil med den. Men hvis du insisterer på å endre de interne Omarchy-filene, ikke rediger `/usr/share/omarchy`. Bytt i stedet til dev-kanalen via _Update > Channel > Dev_. Det kobler Omarchy til en git-utsjekking av kildekoden i `~/omarchy`, som du fritt kan endre så mye hjertet lyster. Det er ingen her som skal fortelle deg hva du skal gjøre!
