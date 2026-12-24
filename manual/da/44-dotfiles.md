# Konfigurationsfiler (Dotfiles)

Næsten alt ved Omarchy er indstillet i almindelige tekstfiler, og det at ændre din opsætning betyder at redigere en af dem. På Linux kaldes de dotfiles, fordi de ligger i skjulte mapper, hvis navne starter med et punktum. Der er to steder at kende:

- `~/.config` rummer dine filer, til dine ændringer. Opdateringer lader dem være i fred, undtagen ved de sjældne lejligheder, hvor en opdatering er nødt til at gendanne en konfiguration til originalen, og så bliver din version bevaret ved siden af den som en `.bak.<timestamp>`-fil.
- `/usr/share/omarchy` rummer Omarchys egne standardindstillinger. Rediger ikke disse: de tilhører Omarchy-pakken, så dine ændringer bliver simpelthen overskrevet ved næste opdatering. Hvis du vil ændre en standardindstilling, skal du i stedet tilsidesætte dens værdi i `~/.config`.

Den nemmeste vej ind er Omarchy-menuen (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ og _Setup > Config > [file]_ åbner de vigtigste konfigurationer i din editor (Plain på nye installationer, Neovim på maskiner installeret før 4.6; skift det under _Setup > Defaults > Editor_). Når du redigerer en fil på denne måde, bliver alt det, der skal genstartes, genstartet for dig, når du lukker editoren.

### De vigtigste filer

| Fil                  | Formål              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hovedkonfigurationen til Hyprland. Indlæser Omarchys standardindstillinger plus dine tilsidesættelsesfiler nedenfor. [Få mere at vide om Hyprland-konfigurationer](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Dine egne genvejstaster og tilsidesættelser af standardindstillingerne. |
| `~/.config/hypr/monitors.lua` | Skærmindstillinger, som skærmpanelet ikke dækker, som rotation, ekstra tilstande eller at holde en skærm slukket. |
| `~/.config/hypr/input.lua` | Styrer dit tastaturlayout samt indstillinger for mus og pegefelt. |
| `~/.config/hypr/looknfeel.lua` | Styrer mellemrum, kanter, animationer og resten af udseendet. |
| `~/.config/hypr/autostart.lua` | Styrer ekstra processer, der startes med sessionen. |
| `~/.config/omarchy/shell.json` | Styrer Omarchy-skallen: bjælkens position, layout og widgets plus pauseskærm, lås og tider for inaktivitet. |
| `~/.config/foot/foot.ini` | Styrer din terminal (foot er standarden). |
| `~/.XCompose` | Definerer dine emojier med hurtig adgang og autofuldførelse af navn og e-mail. Sørg for at køre `omarchy restart xcompose`, efter du har lavet ændringer. |

Hvis du ender med at lave mange ændringer for at tilpasse din egen opsætning, er det en god idé at tage backup af alle disse dotfiles. [Stow er en fantastisk måde at gøre det på](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Nulstilling til standardindstillingerne

Hvis du laver rod i din konfiguration, er der tre niveauer af fortrydelse, fra mild til drastisk:

| Hvad | Hvordan | Hvad det gør |
| --- | --- | --- |
| Én konfiguration | _Update > Config_ i Omarchy-menuen | Nulstiller den konfiguration, du vælger, til Omarchys standardindstilling |
| Alle konfigurationer | `omarchy reinstall configs` | Nulstiller hver konfiguration til standardindstillingen |
| Konfigurationer og pakker | `omarchy reinstall` | Geninstallerer alle Omarchys standardpakker, sætter dig på den stabile kanal (edge på Apple Silicon), nedgraderer alle pakker, der er for nye, og nulstiller alle konfigurationsfilerne |

Alle tre overskriver dine egne ændringer i de konfigurationer, de nulstiller, så kopiér først alt det, du vil beholde.

Hvis problemet kom fra en opdatering i stedet for dine egne redigeringer, skal du i stedet [rulle tilbage til et snapshot](48-system-snapshots.md).

### Ændring af en genvejstast

Du kan ændre næsten enhver standardindstilling fra `~/.config`, som standardgenvejstasterne. Rediger `~/.config/hypr/bindings.lua` for for eksempel at erstatte [Obsidian](https://obsidian.md/) med [Joplin](https://joplinapp.org/) (installer med `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` fjerner den eksisterende binding, før den tilføjer dens erstatning. Den tager de samme argumenter som `o.bind`, inklusive start-hjælpere og bindingsindstillinger. Brug `o.bind` til at tilføje en binding, eller `hl.unbind` til at fjerne en uden at erstatte den.

### Start af dine egne apps med sessionen

Hvis du vil have noget til at køre, hver gang du logger ind, som en synkroniseringsdæmon, en chat-app eller dit eget script, så sæt det i `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Det starter kommandoen som en del af sessionen, så den bliver ryddet ordentligt op, når du logger ud igen.

### Tilføjelse af dine egne shell-exports, funktioner og aliaser

Omarchy leveres med en masse ergonomiske aliaser og nyttige funktioner, men det er meget almindeligt at ville tilføje sine egne. Tilføj aliaser, funktioner og exports i `~/.bashrc`. Denne fil bliver ikke overskrevet ved opdateringer. Hvis du vil ændre nogen af Omarchys standardindstillinger, kan du også sagtens gøre det her.

### Indstilling af miljøvariabler for skrivebordet

Variabler, som hele skrivebordet skal kunne se, inklusive grafiske apps, hører hjemme i filer under `~/.config/uwsm/env.d/`. Omarchys sessionshjælper læser disse Bash-filer, før den starter Hyprland. Hold en fungerende terminal åben, mens du redigerer dem. For at deaktivere en tilsidesættelse skal du flytte den ud af `env.d`. Se [gendannelse af login](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), hvis en ændring forhindrer login.

### Tilføjelse af dine egne menupunkter

Omarchy-menuen (`Super + Space`) kan udvides med dine egne rækker ved at redigere `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Punkter er nøglet med et id med punktummer, og det er id'et, der placerer dem i træet, så `personal` vises i rodmenuen, og `personal.notes` vises inde i den:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Genbrug et eksisterende id, og du tilsidesætter den række i stedet for at tilføje en ny. Filen leveres med alle de tilgængelige felter dokumenteret som kommentarer.

### Kørsel af scripts ved systemhændelser

Omarchy udløser hooks på en håndfuld tidspunkter, og du kan hænge dine egne scripts på dem. De ligger i `~/.config/omarchy/hooks/<event>.d/`, én mappe per hændelse, og hver fil derinde, som ikke ender på `.sample`, kører med bash, som din bruger, når hændelsen sker:

| Hændelse | Hvornår den kører |
| ----- | ------------ |
| `post-boot` | Lige efter skrivebordet er startet |
| `post-update` | Nær slutningen af `omarchy update`, efter pakker, migrationer og genstart af tjenester, før mise-værktøjer bliver opdateret |
| `pre-refresh-pacman` | Efter `omarchy refresh pacman` har synkroniseret pakkekonfigurationen igen, før den opdaterer pakker; et kanalskift kører den under det samme opdateringstrin |
| `theme-set` | Efter et temaskift (temanavn i `$1`) |
| `font-set` | Efter et skrifttypeskift (skrifttypenavn i `$1`) |
| `battery-low` | Når batteriet er lavt (procent i `$1`) |

Hver af disse mapper indeholder allerede en `.sample`-fil, der viser formen på et hook. Fjern `.sample` fra navnet for at tage den i brug. For at installere et script, du har skrevet et andet sted, skal du bruge `omarchy hook install post-boot ~/my-hook`, som kopierer det ind og gør det eksekverbart.

To noter om pakke-hookene:

- `pre-refresh-pacman` er der, hvor tilpassede repositories eller `IgnorePkg`-linjer hører hjemme, da den kører før pakketransaktionen.
- Et hook, der bruger `sudo`, vil ikke bede om din adgangskode igen: `post-update` kører, mens sudo-godkendelsen fra `omarchy update` stadig er frisk, og `pre-refresh-pacman` kører lige efter, at `omarchy refresh pacman` selv har brugt sudo.

### Hacking på selve Omarchy

Hør her, det er din computer. Du kan gøre lige, hvad du vil med den. Men hvis du insisterer på at ændre de interne Omarchy-filer, så rediger ikke `/usr/share/omarchy`. Skift i stedet til dev-kanalen via _Update > Channel > Dev_. Det linker Omarchy til en git-checkout af kildekoden i `~/omarchy`, som du frit kan ændre, lige så meget du har lyst til. Der er ingen her, der skal fortælle dig, hvad du skal gøre!
