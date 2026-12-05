# Dotfiles

Omarchy konfigureras i första hand genom de så kallade dotfiles som finns i `~/.config`. De betraktas som dina filer för dina ändringar. Filerna som finns i `/usr/share/omarchy` tillhör Omarchy självt, och du ska inte mixtra med dem. Om du behöver ändra något i `/usr/share/omarchy` ska du i stället åsidosätta värdet i `~/.config`.

De viktigaste konfigurationerna kan redigeras direkt från Omarchy-menyn (`Super + Space`), som _Setup > Keyboard > Keybindings_, _Setup > Input_ och _Setup > Config > [file]_. När du gör det på det sättet startas alla processer som behöver startas om efter konfigurationsändringar automatiskt om när du stänger editorn (Plain på nya installationer, Neovim på maskiner installerade före 4.6; ändra det via _Setup > Defaults > Editor_).

Här är en lista över de viktigaste filerna i `~/.config` och vad de styr:

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Huvudkonfigurationen för Hyprland. Läser in Omarchys standardvärden plus dina åsidosättande filer nedan. [Läs mer om Hyprland-konfigurationer](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Dina egna tangentbindningar och åsidosättningar av standardvärdena. |
| `~/.config/hypr/monitors.lua` | Skärminställningar som skärmpanelen inte täcker, som rotation, extra lägen eller att hålla en skärm avstängd. |
| `~/.config/hypr/input.lua` | Styr din tangentbordslayout, dina mus- och styrplatteinställningar. |
| `~/.config/hypr/looknfeel.lua` | Styr mellanrum, kanter, animationer och resten av utseendet. |
| `~/.config/hypr/autostart.lua` | Styr extra processer som startas med sessionen. |
| `~/.config/omarchy/shell.json` | Styr Omarchy-skalet: fältets position, layout och widgetar, plus tidsgränser för skärmsläckare, lås och inaktivitet. |
| `~/.config/foot/foot.ini` | Styr din terminal (foot är standard). |
| `~/.XCompose` | Definierar dina snabbåtkomst-emojier och automatisk komplettering av namn/e-post. Se till att köra `omarchy-restart-xcompose` efter att du gjort ändringar. |

Om du gör många ändringar för att finjustera din egen installation är det en bra idé att säkerhetskopiera alla dessa dotfiles. [Stow är ett utmärkt sätt att göra det på](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Starting your own apps with the session

Om du vill att något ska köras varje gång du loggar in — en synkroniseringsdaemon, en chattapp, ditt eget skript — lägger du det i `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Det startar kommandot som en del av sessionen, så det städas upp ordentligt när du loggar ut igen.

### Running scripts on system events

Omarchy utlöser hooks vid en handfull tillfällen, och du kan hänga på dina egna skript på dem. De finns i `~/.config/omarchy/hooks/<event>.d/`, en katalog per händelse, och varje fil där som inte slutar på `.sample` körs med bash när händelsen inträffar:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Direkt efter att skrivbordet har startat |
| `post-update` | Nära slutet av `omarchy update`, efter paket, migreringar och omstarter av tjänster, innan mise tools uppdateras |
| `pre-refresh-pacman` | Efter att `omarchy refresh pacman` synkroniserar om paketkonfigurationen, innan den uppdaterar paket; ett kanalbyte kör den under samma refresh-steg |
| `theme-set` | Efter ett temabyte (temanamn i `$1`) |
| `font-set` | Efter ett typsnittsbyte (typsnittsnamn i `$1`) |
| `battery-low` | När batteriet blir lågt (procent i `$1`) |

Hooken `pre-refresh-pacman` är där anpassade förråd eller `IgnorePkg`-rader hör hemma, eftersom den körs före pakettransaktionen. Båda körs som din användare. `post-update` körs medan sudo-auktoriseringen för `omarchy update` fortfarande är aktuell, så en hook som använder `sudo` kommer inte att fråga efter ditt lösenord igen; `pre-refresh-pacman` körs direkt efter att `omarchy refresh pacman` själv har använt sudo.

Var och en av de katalogerna innehåller redan en `.sample`-fil som visar hur en hook ska se ut — ta bort `.sample` från namnet för att börja använda den. För att installera ett skript som du har skrivit någon annanstans använder du `omarchy hook install post-boot ~/my-hook`, som kopierar in det och gör det körbart.

### Adding your own menu entries

Omarchy-menyn (`Super + Space`) kan utökas med dina egna rader genom att redigera `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Poster nycklas med ett punktavgränsat id, och det är id:t som placerar dem i trädet, så `personal` dyker upp på rotmenyn och `personal.notes` dyker upp inuti den:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Återanvänder du ett befintligt id åsidosätter du den raden i stället för att lägga till en ny. Filen levereras med alla tillgängliga fält dokumenterade som kommentarer.

### Adding your own shell exports, functions, and aliases

Omarchy levereras med en mängd ergonomiska alias och hjälpsamma funktioner, men det är väldigt vanligt att vilja lägga till egna. Du ska lägga till både alias, funktioner och exporter i `~/.bashrc`. Den filen skrivs inte över vid uppdateringar. Om du vill ändra någon av Omarchys standardinställningar kan du också tryggt lägga till dem här.

### Setting environment variables for the desktop

Exporter för skrivbordssessionen hör hemma i `~/.config/uwsm/env.d/`. De filerna körs innan ditt skrivbord startar, så ett shell-fel kan skicka dig tillbaka till inloggningsskärmen. Håll en fungerande terminal öppen medan du redigerar dem. För att inaktivera en åsidosättning flyttar du den ut ur `env.d`. Se [återställning av inloggning](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) om en ändring förhindrar inloggning.

### Changing internal Omarchy files

Hör här, det här är din dator. Du kan göra vad du vill med den, men jag avråder från att ändra filerna i `/usr/share/omarchy` direkt. De tillhör Omarchys pacman-paket, så dina ändringar skrivs helt enkelt över vid nästa uppdatering. Det är bättre att bara åsidosätta de standardvärden du inte gillar i mappen `~/.config/*` i stället.

Du kan ändra nästan allt på det sättet, som standardtangentbindningarna. Redigera bara `~/.config/hypr/bindings.lua` för att, säg, ersätta [Obsidian](https://obsidian.md/) med [Joplin](https://joplinapp.org/) (installera med `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` tar bort den befintliga bindningen innan den lägger till ersättningen. Den tar samma argument som `o.bind`, inklusive starhjälpare och bindningsalternativ. Använd `o.bind` för att lägga till en bindning, eller `hl.unbind` för att ta bort en utan att ersätta den.

Om du insisterar på att hacka på de interna Omarchy-filerna byter du till dev-kanalen via _Update > Channel > Dev_. Det länkar Omarchy till en git-utcheckning av källkoden i `~/omarchy`, som du kan ändra precis så mycket du vill. Det finns ingen här som ska tala om för dig vad du ska göra!

### Resetting any changes

Om du råkar röra till konfigurationerna kan du alltid återställa dem till standardvärdena via _Update > Config_ i Omarchy-menyn. Eller genom att köra `omarchy reinstall configs` för att återställa allt.
