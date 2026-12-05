# Dotfiles

Omarchy er primært konfigurert gjennom de såkalte dotfilene som ligger i `~/.config`. De regnes som dine filer for dine endringer. Filene som ligger i `/usr/share/omarchy`, tilhører Omarchy selv, og dem bør du ikke rote med. Hvis du trenger å endre noe i `/usr/share/omarchy`, bør du i stedet overskrive verdien i `~/.config`.

Nøkkelkonfigurasjonene kan redigeres rett fra Omarchy-menyen (`Super + Space`), som _Oppsett > Tastatur > Tastaturbindinger_, _Oppsett > Inndata_ og _Oppsett > Konfigurasjon > [file]_. Når du gjør det på denne måten, vil enhver prosess som må startes på nytt etter konfigurasjonsendringer, automatisk bli det etter at du lukker redigeringsprogrammet (Plain på nye installasjoner, Neovim på maskiner installert før 4.6; endre det via _Oppsett > Standarder > Redigeringsprogram_).

Her er en liste over nøkkelfilene i `~/.config` og hva de styrer:

| Fil | Formål |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hovedkonfigurasjonen for Hyprland. Laster Omarchy-standardene pluss overstyringsfilene dine nedenfor. [Lær mer om Hyprland-konfigurasjoner](https://wiki.hypr.land/Configuring/). |
| `~/.config/hypr/bindings.lua` | Dine egne tastaturbindinger og overstyringer av standardene. |
| `~/.config/hypr/monitors.lua` | Skjerminnstillinger som skjermpanelet ikke dekker, som rotasjon, ekstra moduser eller å holde en skjerm avskrudd. |
| `~/.config/hypr/input.lua` | Styrer tastaturoppsettet, musen og styreflateinnstillingene dine. |
| `~/.config/hypr/looknfeel.lua` | Styrer mellomrom, kanter, animasjoner og resten av utseendet. |
| `~/.config/hypr/autostart.lua` | Styrer ekstra prosesser som startes med økten. |
| `~/.config/omarchy/shell.json` | Styrer Omarchy-shellet: barens plassering, oppsett og widgeter, pluss tidspunkter for skjermsparer, lås og inaktivitet. |
| `~/.config/foot/foot.ini` | Styrer terminalen din (foot er standarden). |
| `~/.XCompose` | Definerer hurtigtilgangs-emojiene dine og autoutfylling av navn/e-post. Sørg for å kjøre `omarchy-restart-xcompose` etter at du har gjort endringer. |

Hvis du ender opp med å gjøre mange endringer for å tilpasse ditt eget oppsett, er det en god idé å sikkerhetskopiere alle disse dotfilene. [Stow er en flott måte å gjøre det på](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Starte dine egne apper sammen med økten

Hvis du vil at noe skal kjøre hver gang du logger inn — en synkroniseringsdaemon, en chat-app, ditt eget skript — legger du det i `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Det starter kommandoen som en del av økten, så den ryddes ordentlig opp når du logger ut igjen.

### Kjøre skript ved systemhendelser

Omarchy utløser hooks på en håndfull tidspunkter, og du kan henge dine egne skript på dem. De ligger i `~/.config/omarchy/hooks/<event>.d/`, én mappe per hendelse, og hver fil der inne som ikke slutter på `.sample`, kjører med bash når hendelsen inntreffer:

| Hendelse | Når den kjører |
| ----- | ------------ |
| `post-boot` | Rett etter at skrivebordet har startet |
| `post-update` | Nær slutten av `omarchy update`, etter pakker, migreringer og omstart av tjenester, før mise-verktøy oppdateres |
| `pre-refresh-pacman` | Etter at `omarchy refresh pacman` har synkronisert pakkekonfigurasjonen på nytt, før den oppdaterer pakker; et kanalbytte kjører den under det samme oppdateringstrinnet |
| `theme-set` | Etter en temaendring (temanavn i `$1`) |
| `font-set` | Etter en skriftendring (skriftnavn i `$1`) |
| `battery-low` | Når batteriet blir lavt (prosent i `$1`) |

`pre-refresh-pacman`-hooken er stedet der egendefinerte repository-er eller `IgnorePkg`-linjer hører hjemme, siden den kjører før pakketransaksjonen. Begge kjører som brukeren din. `post-update` kjører mens sudo-autorisasjonen fra `omarchy update` fortsatt er fersk, så en hook som bruker `sudo`, vil ikke be om passordet ditt igjen; `pre-refresh-pacman` kjører rett etter at `omarchy refresh pacman` selv har brukt sudo.

Hver av disse mappene inneholder allerede en `.sample`-fil som viser formen på en hook — fjern `.sample` fra navnet for å ta den i bruk. For å installere et skript du har skrevet et annet sted, bruker du `omarchy hook install post-boot ~/my-hook`, som kopierer det inn og gjør det kjørbart.

### Legge til dine egne menyelementer

Omarchy-menyen (`Super + Space`) kan utvides med dine egne rader ved å redigere `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Oppføringer er nøklet med en punktdelt id, og det er id-en som plasserer dem i treet, så `personal` vises på rotmenyen og `personal.notes` vises inni den:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Gjenbruker du en eksisterende id, overstyrer du den raden i stedet for å legge til en ny. Filen leveres med alle tilgjengelige felt dokumentert som kommentarer.

### Legge til dine egne shell-eksporter, funksjoner og aliaser

Omarchy leveres med en haug ergonomiske aliaser og nyttige funksjoner, men det er svært vanlig å ville legge til sine egne. Du bør legge til både aliaser, funksjoner og eksporter i `~/.bashrc`. Denne filen vil ikke bli overskrevet ved oppdateringer. Hvis du vil endre noen av Omarchy-standardene, kan du også trygt legge dem til her.

### Angi miljøvariabler for skrivebordet

Eksporter for skrivebordsøkten hører hjemme i `~/.config/uwsm/env.d/`. Disse filene kjører før skrivebordet ditt starter, så en shell-feil kan sende deg tilbake til innloggingsskjermen. Hold en fungerende terminal åpen mens du redigerer dem. For å deaktivere en overstyring flytter du den ut av `env.d`. Se [innloggingsgjenoppretting](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) hvis en endring hindrer innlogging.

### Endre interne Omarchy-filer

Hør her, dette er datamaskinen din. Du kan gjøre hva du vil med den, men jeg vil fraråde å gjøre endringer direkte i filene i `/usr/share/omarchy`. De tilhører Omarchy pacman-pakken, så endringene dine vil ganske enkelt bli overskrevet ved neste oppdatering. Du har det bedre med å bare overskrive eventuelle standardverdier du ikke liker, i `~/.config/*`-mappen i stedet.

Du kan endre nesten alt på den måten, som standardtastaturbindingene. Bare rediger `~/.config/hypr/bindings.lua` for for eksempel å erstatte [Obsidian](https://obsidian.md/) med [Joplin](https://joplinapp.org/) (installer med `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` fjerner den eksisterende bindingen før den legger til erstatningen. Den tar de samme argumentene som `o.bind`, inkludert oppstartshjelpere og bindingsalternativer. Bruk `o.bind` for å legge til en binding, eller `hl.unbind` for å fjerne en uten å erstatte den.

Hvis du insisterer på å hacke på de interne Omarchy-filene, bytter du til dev-kanalen via _Oppdater > Kanal > Dev_. Det lenker Omarchy til en git-utsjekking av kildekoden i `~/omarchy`, som du fritt kan endre så mye du vil. Ingen her skal fortelle deg hva du skal gjøre!

### Tilbakestille eventuelle endringer

Hvis du ender opp med å rote til konfigurasjonene, kan du alltid tilbakestille dem til standardene via _Oppdater > Konfigurasjon_ i Omarchy-menyen. Eller ved å kjøre `omarchy reinstall configs` for å tilbakestille alt.
