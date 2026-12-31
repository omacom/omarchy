# Konfigurationsfiler (Dotfiles)

Næsten alt ved Omarchy indstilles i almindelige tekstfiler, og hvis du vil ændre din opsætning, skal du redigere en af dem. På Linux kaldes de dotfiles, fordi de ligger i skjulte mapper, hvis navne starter med et punktum. Der er to steder, du skal kende:

- `~/.config` indeholder dine filer til dine ændringer. Opdateringer lader dem være i fred, undtagen i de sjældne tilfælde hvor en opdatering er nødt til at gendanne en konfiguration til originalen, og så gemmes din version ved siden af den som en `.bak.<timestamp>`-fil.
- `/usr/share/omarchy` indeholder Omarchys egne standardindstillinger. Lad være med at redigere dem: de tilhører Omarchy-pakken, så dine ændringer bliver ganske enkelt overskrevet ved næste opdatering. Hvis du vil ændre en standardindstilling, skal du i stedet tilsidesætte dens værdi i `~/.config`.

Den nemmeste vej ind er Omarchy-menuen (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_ og _Setup > Config > [file]_ åbner de vigtigste konfigurationer i din editor (Plain på nye installationer, Neovim på maskiner installeret før 4.6; skift den under _Setup > Defaults > Editor_). Når du redigerer en fil på denne måde, bliver alt det, der skal genstartes, genstartet for dig, når du lukker editoren.

### De vigtigste filer

| Fil | Formål |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Den primære Hyprland-konfiguration. Indlæser Omarchys standardindstillinger plus dine tilsidesættelsesfiler nedenfor. [Lær mere om Hyprland-konfigurationer](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Dine egne genvejstaster og tilsidesættelser af standardindstillingerne. |
| `~/.config/hypr/monitors.lua` | Skærmindstillinger, som skærmpanelet ikke dækker, f.eks. rotation, ekstra tilstande eller at holde en skærm slukket. |
| `~/.config/hypr/input.lua` | Styrer indstillingerne for dit tastaturlayout, din mus og din trackpad. |
| `~/.config/hypr/looknfeel.lua` | Styrer mellemrum, kanter, animationer og resten af udseendet. |
| `~/.config/hypr/autostart.lua` | Styrer ekstra processer, der startes med sessionen. |
| `~/.config/omarchy/shell.json` | Styrer Omarchy-shellen: bjælkens placering, layout og widgets plus tidspunkter for pauseskærm, lås og inaktivitet. |
| `~/.config/foot/foot.ini` | Styrer din terminal (foot er standarden). |
| `~/.XCompose` | Definerer dine emojier med hurtig adgang og autoudfyldning af navn/e-mail. Husk at køre `omarchy restart xcompose`, efter du har foretaget ændringer. |

Hvis du ender med at foretage mange ændringer for at tilpasse din egen opsætning, er det en god idé at sikkerhedskopiere alle disse dotfiles. [Stow er en fantastisk måde at gøre det på](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Nulstilling til standardindstillingerne

Hvis du roder din konfiguration til, findes der tre niveauer af fortrydelse, fra det milde til det drastiske:

| Hvad | Hvordan | Hvad den gør |
| --- | --- | --- |
| Én konfiguration | _Update > Config_ i Omarchy-menuen | Nulstiller den konfiguration, du vælger, til Omarchys standardindstilling |
| Alle konfigurationer | `omarchy reinstall configs` | Nulstiller alle konfigurationer til standardindstillingen |
| Konfigurationer og pakker | `omarchy reinstall` | Geninstallerer alle Omarchys standardpakker, sætter dig på den stabile kanal (edge på Apple Silicon), nedgraderer alle pakker, der er for nye, og nulstiller alle konfigurationsfilerne |

Alle tre overskriver dine egne ændringer i de konfigurationer, de nulstiller, så kopiér først alt det, du vil beholde.

Hvis problemet skyldtes en opdatering frem for dine egne redigeringer, skal du i stedet [rulle tilbage til et snapshot](48-system-snapshots.md).

### Ændring af en genvejstast

Du kan ændre næsten alle standardindstillinger fra `~/.config`, f.eks. standardgenvejstasterne. Redigér `~/.config/hypr/bindings.lua` for f.eks. at erstatte [Obsidian](https://obsidian.md/) med [Joplin](https://joplinapp.org/) (installér med `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` fjerner den eksisterende binding, før den tilføjer erstatningen. Den tager de samme argumenter som `o.bind`, herunder starthjælpere og bindingsindstillinger. Brug `o.bind` til at tilføje en binding eller `hl.unbind` til at fjerne en uden at erstatte den.

### Start af dine egne apps med sessionen

Hvis du vil have noget til at køre, hver gang du logger ind, f.eks. en synkroniseringsdæmon, en chatapp eller dit eget script, skal du sætte det i `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Det starter kommandoen som en del af sessionen, så der bliver ryddet ordentligt op, når du logger ud igen.

### Tilføj dine egne shell-eksporter, funktioner og aliasser

Omarchy leveres med en masse ergonomiske aliasser og nyttige funktioner, men det er meget almindeligt at ville tilføje sine egne. Tilføj aliasser, funktioner og eksporter i `~/.bashrc`. Denne fil bliver ikke overskrevet ved opdateringer. Hvis du vil ændre nogen af Omarchys standardindstillinger, kan du også trygt gøre det her.

### Indstilling af miljøvariabler for skrivebordet

Variabler, som hele skrivebordet skal kunne se, herunder grafiske apps, hører hjemme i filer under `~/.config/uwsm/env.d/`. Omarchys sessionshjælper læser disse Bash-filer, før Hyprland startes. Hold en fungerende terminal åben, mens du redigerer dem. For at deaktivere en tilsidesættelse skal du flytte den ud af `env.d`. Se [gendannelse af login](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), hvis en ændring forhindrer login.

### Tilføj dine egne menupunkter

Omarchy-menuen (`Super + Space`) kan udvides med dine egne rækker ved at redigere `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Punkterne er nøglet med et id med punktummer, og det er id'et, der placerer dem i træet, så `personal` vises i rodmenuen, og `personal.notes` vises inde i den:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Genbruger du et eksisterende id, tilsidesætter du den række i stedet for at tilføje en ny. Filen leveres med alle de tilgængelige felter dokumenteret som kommentarer.

### Kørsel af scripts ved systemhændelser

Omarchy udløser hooks på en håndfuld tidspunkter, og du kan hænge dine egne scripts på dem. De ligger i `~/.config/omarchy/hooks/<event>.d/`, én mappe pr. hændelse, og hver fil derinde, som ikke slutter på `.sample`, køres med bash som din bruger, når hændelsen indtræffer:

| Hændelse | Hvornår den kører |
| ----- | ------------ |
| `post-boot` | Lige efter skrivebordet er startet |
| `post-update` | Nær slutningen af `omarchy update`, efter pakker, migrationer og genstart af tjenester, før mise-værktøjer opdateres |
| `pre-refresh-pacman` | Efter `omarchy refresh pacman` har synkroniseret pakkekonfigurationen igen, før den opdaterer pakker; et kanalskift kører den under det samme genopfriskningstrin |
| `theme-set` | Efter et temaskift (temanavn i `$1`) |
| `font-set` | Efter et skrifttypeskift (skrifttypenavn i `$1`) |
| `battery-low` | Når batteriet bliver lavt (procentdel i `$1`) |

Hver af disse mapper indeholder allerede en `.sample`-fil, som viser formen på et hook. Fjern `.sample` fra navnet for at tage det i brug. For at installere et script, du har skrevet et andet sted, skal du bruge `omarchy hook install post-boot ~/my-hook`, som kopierer det ind og gør det eksekverbart.

To bemærkninger om pakkehooksene:

- `pre-refresh-pacman` er stedet, hvor brugerdefinerede pakkearkiver eller `IgnorePkg`-linjer hører hjemme, da det kører før pakketransaktionen.
- Et hook, der bruger `sudo`, vil ikke bede om din adgangskode igen: `post-update` kører, mens `omarchy update`s sudo-godkendelse stadig er frisk, og `pre-refresh-pacman` kører lige efter, at `omarchy refresh pacman` selv har brugt sudo.

### Sådan ændrer du i selve Omarchy

Hør her, det er din computer. Du kan gøre med den, hvad du vil. Men hvis du insisterer på at ændre Omarchys interne filer, skal du ikke redigere `/usr/share/omarchy`. Skift i stedet til dev-kanalen via _Update > Channel > Dev_. Det linker Omarchy til et git-checkout af kildekoden i `~/omarchy`, som du frit kan ændre, lige så meget du lyster. Der er ingen her, der skal fortælle dig, hvad du skal gøre!
