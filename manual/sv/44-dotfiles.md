# Konfigurationsfiler (Dotfiles)

Nästan allt i Omarchy anges i vanliga textfiler, och att ändra din konfiguration betyder att du redigerar en av dem. På Linux kallas de dotfiles, eftersom de ligger i dolda mappar vars namn börjar med en punkt. Det finns två platser att känna till:

- `~/.config` innehåller dina filer, för dina ändringar. Uppdateringar låter dem vara i fred, utom vid de sällsynta tillfällen då en uppdatering måste återställa en konfiguration till originalet, och då sparas din version bredvid den som en `.bak.<timestamp>`-fil.
- `/usr/share/omarchy` innehåller Omarchys egna standardvärden. Redigera inte dessa: de tillhör Omarchy-paketet, så dina ändringar skrivs helt enkelt över vid nästa uppdatering. Om du vill ändra ett standardvärde åsidosätter du i stället dess värde i `~/.config`.

Det enklaste sättet att komma in är via Omarchy-menyn (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ och _Setup > Config > [file]_ öppnar de viktigaste konfigurationsfilerna i din editor (Plain på nya installationer, Neovim på datorer som installerades före 4.6; ändra det under _Setup > Defaults > Editor_). När du redigerar en fil på det här sättet startas allt som behöver startas om automatiskt åt dig när du stänger editorn.

### De viktigaste filerna

| Fil | Syfte |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Den huvudsakliga Hyprland-konfigurationen. Läser in Omarchys standardvärden plus dina åsidosättningsfiler nedan. [Läs mer om Hyprland-konfigurationer](https://wiki.hypr.land/Configuring/). |
| `~/.config/hypr/bindings.lua` | Dina egna snabbtangenter och åsidosättningar av standardvärdena. |
| `~/.config/hypr/monitors.lua` | Bildskärmsinställningar som bildskärmspanelen inte täcker, som rotation, extra lägen eller att hålla en bildskärm avstängd. |
| `~/.config/hypr/input.lua` | Styr inställningarna för din tangentbordslayout, mus och styrplatta. |
| `~/.config/hypr/looknfeel.lua` | Styr mellanrum, kanter, animationer och resten av utseendet. |
| `~/.config/hypr/autostart.lua` | Styr extra processer som startas med sessionen. |
| `~/.config/omarchy/shell.json` | Styr Omarchy-skalet: fältets position, layout och widgetar, plus tider för skärmsläckare, lås och inaktivitet. |
| `~/.config/foot/foot.ini` | Styr din terminal (foot är standard). |
| `~/.XCompose` | Definierar dina emoji med snabbåtkomst och autokomplettering av namn och e-post. Se till att köra `omarchy restart xcompose` efter att du har gjort ändringar. |

Om du till slut gör många ändringar för att anpassa din egen konfiguration är det en bra idé att säkerhetskopiera alla dessa dotfiles. [Stow är ett utmärkt sätt att göra det](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Återställa till standardvärdena

Om du rör till din konfiguration finns det tre nivåer av ångra, från mild till drastisk:

| Vad | Hur | Vad den gör |
| --- | --- | --- |
| En konfiguration | _Update > Config_ i Omarchy-menyn | Återställer den konfiguration du väljer till Omarchys standardvärde |
| Alla konfigurationer | `omarchy reinstall configs` | Återställer varje konfiguration till standardvärdet |
| Konfigurationer och paket | `omarchy reinstall` | Installerar om alla Omarchys standardpaket, sätter dig på den stabila kanalen (edge på Apple Silicon), nedgraderar alla paket som är för nya och återställer alla konfigurationsfiler |

Alla tre skriver över dina egna ändringar i de konfigurationer de återställer, så kopiera allt du vill behålla först.

Om problemet kom från en uppdatering i stället för från dina egna redigeringar ska du i stället [rulla tillbaka till en ögonblicksbild](48-system-snapshots.md).

### Ändra en snabbtangent

Du kan ändra nästan varje standardvärde från `~/.config`, till exempel standardsnabbtangenterna. Redigera `~/.config/hypr/bindings.lua` för att, säg, ersätta [Obsidian](https://obsidian.md/) med [Joplin](https://joplinapp.org/) (installera med `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` tar bort den befintliga bindningen innan den lägger till ersättningen. Den tar samma argument som `o.bind`, inklusive hjälpfunktioner för start och bindningsalternativ. Använd `o.bind` för att lägga till en bindning, eller `hl.unbind` för att ta bort en utan att ersätta den.

### Starta dina egna appar med sessionen

Om du vill att något ska köras varje gång du loggar in, som en synkroniseringsdemon, en chattapp eller ditt eget skript, lägger du det i `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Det startar kommandot som en del av sessionen, så det städas upp ordentligt när du loggar ut igen.

### Lägga till dina egna exportvariabler, funktioner och alias i skalet

Omarchy levereras med en mängd ergonomiska alias och hjälpsamma funktioner, men det är mycket vanligt att vilja lägga till sina egna. Lägg till alias, funktioner och exportvariabler i `~/.bashrc`. Den här filen skrivs inte över vid uppdateringar. Om du vill ändra något av Omarchys standardvärden kan du också göra det säkert här.

### Ange miljövariabler för skrivbordet

Variabler som hela skrivbordet ska se, inklusive grafiska appar, hör hemma i filer under `~/.config/uwsm/env.d/`. Omarchys sessionshjälpare läser dessa Bash-filer innan Hyprland startas. Håll en fungerande terminal öppen medan du redigerar dem. Om du vill inaktivera en åsidosättning flyttar du den ut ur `env.d`. Se [återställning av inloggning](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) om en ändring hindrar inloggning.

### Lägga till dina egna menyposter

Omarchy-menyn (`Super + Space`) kan utökas med dina egna rader genom att du redigerar `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Poster nycklas med ett punktavgränsat id, och id:t är det som placerar dem i trädet, så `personal` visas på rotmenyn och `personal.notes` visas inuti den:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Återanvänd ett befintligt id så åsidosätter du den raden i stället för att lägga till en ny. Filen levereras med alla tillgängliga fält dokumenterade som kommentarer.

### Köra skript vid systemhändelser

Omarchy utlöser hooks vid en handfull tillfällen, och du kan hänga dina egna skript på dem. De ligger i `~/.config/omarchy/hooks/<event>.d/`, en katalog per händelse, och varje fil där som inte slutar på `.sample` körs med bash, som din användare, när händelsen inträffar:

| Händelse | När den körs |
| ----- | ------------ |
| `post-boot` | Direkt efter att skrivbordet har startat |
| `post-update` | Nära slutet av `omarchy update`, efter paket, migreringar och omstarter av tjänster, innan mise-verktyg uppdateras |
| `pre-refresh-pacman` | Efter att `omarchy refresh pacman` har synkroniserat om paketkonfigurationen, innan den uppdaterar paket; ett kanalbyte kör den under samma uppdateringssteg |
| `theme-set` | Efter en temaändring (temanamnet i `$1`) |
| `font-set` | Efter en teckensnittsändring (teckensnittsnamnet i `$1`) |
| `battery-low` | När batteriet blir lågt (procentandelen i `$1`) |

Var och en av dessa kataloger innehåller redan en `.sample`-fil som visar hur en hook ska se ut. Ta bort `.sample` från namnet för att sätta den i arbete. Om du vill installera ett skript som du har skrivit någon annanstans använder du `omarchy hook install post-boot ~/my-hook`, vilket kopierar in det och gör det körbart.

Två saker att notera om pakethookarna:

- `pre-refresh-pacman` är platsen där anpassade paketförråd eller `IgnorePkg`-rader hör hemma, eftersom den körs före pakettransaktionen.
- En hook som använder `sudo` kommer inte att be om ditt lösenord igen: `post-update` körs medan sudo-behörigheten från `omarchy update` fortfarande är aktuell, och `pre-refresh-pacman` körs direkt efter att `omarchy refresh pacman` själv har använt sudo.

### Hacka på själva Omarchy

Hör här, det här är din dator. Du kan göra vad du vill med den. Men om du insisterar på att ändra Omarchys interna filer ska du inte redigera `/usr/share/omarchy`. Byt i stället till dev-kanalen via _Update > Channel > Dev_. Det länkar Omarchy till en git-utcheckning av källkoden i `~/omarchy`, som du fritt kan ändra så mycket du vill. Det finns ingen här som ska tala om för dig vad du ska göra!
