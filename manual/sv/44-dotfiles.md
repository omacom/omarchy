# Konfigurationsfiler (dotfiles)

Nästan allt i Omarchy styrs av vanliga textfiler, och att ändra din installation innebär att du redigerar en av dem. I Linux kallas de dotfiles, eftersom de ligger i dolda mappar vars namn börjar med en punkt. Det finns två platser du behöver känna till:

- `~/.config` innehåller dina filer, för dina ändringar. Uppdateringar rör dem inte, utom i de sällsynta fall då en uppdatering måste återställa en konfiguration till originalet, och då sparas din version bredvid den som en `.bak.<timestamp>`-fil.
- `/usr/share/omarchy` innehåller Omarchys egna standardvärden. Redigera inte dem: de tillhör Omarchy-paketet, så dina ändringar skrivs helt enkelt över vid nästa uppdatering. Om du vill ändra ett standardvärde åsidosätter du i stället dess värde i `~/.config`.

Enklaste vägen in är Omarchy-menyn (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_ och _Setup > Config > [file]_ öppnar de viktigaste konfigurationsfilerna i din editor (Plain på nya installationer, Neovim på maskiner som installerades före 4.6; du ändrar det under _Setup > Defaults > Editor_). När du redigerar en fil på det här sättet startar allt som behöver startas om automatiskt om åt dig när du stänger editorn.

### De viktigaste filerna

| Fil | Syfte |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Den huvudsakliga Hyprland-konfigurationen. Läser in Omarchys standardvärden plus dina override-filer nedan. [Läs mer om Hyprland-konfigurationer](https://wiki.hypr.land/Configuring/). |
| `~/.config/hypr/bindings.lua` | Dina egna snabbtangenter och åsidosättningar av standardvärdena. |
| `~/.config/hypr/monitors.lua` | Skärminställningar som skärmpanelen inte täcker, som rotation, extra lägen eller att hålla en skärm avstängd. |
| `~/.config/hypr/input.lua` | Styr din tangentbordslayout, mus och inställningar för styrplattan. |
| `~/.config/hypr/looknfeel.lua` | Styr mellanrum, ramar, animationer och resten av utseendet. |
| `~/.config/hypr/autostart.lua` | Styr extra processer som startas med sessionen. |
| `~/.config/omarchy/shell.json` | Styr Omarchy-skalet: panelens position, layout och widgetar, plus tider för skärmsläckare, låsning och inaktivitet. |
| `~/.config/foot/foot.ini` | Styr din terminal (foot är standard). |
| `~/.XCompose` | Definierar dina emoji för snabbåtkomst och autokomplettering av namn/e-post. Se till att köra `omarchy restart xcompose` efter att du har gjort ändringar. |

Om du till slut gör många ändringar för att anpassa din egen installation är det en bra idé att säkerhetskopiera alla dessa dotfiles. [Stow är ett utmärkt sätt att göra det på](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Återställ till standardvärdena

Om du rör till din konfiguration finns det tre nivåer av ångra, från mild till drastisk:

| Vad | Hur | Vad det gör |
| --- | --- | --- |
| En konfiguration | _Update > Config_ i Omarchy-menyn | Återställer konfigurationen du väljer till Omarchys standardvärde |
| Alla konfigurationer | `omarchy reinstall configs` | Återställer varje konfiguration till standardvärdet |
| Konfigurationer och paket | `omarchy reinstall` | Installerar om alla Omarchys standardpaket, placerar dig på stable-kanalen (edge på Apple Silicon), nedgraderar eventuella paket som är för nya och återställer alla konfigurationsfiler |

Alla tre skriver över dina egna ändringar i de konfigurationer de återställer, så kopiera allt du vill behålla först.

Om problemet kom från en uppdatering snarare än från dina egna redigeringar, [rulla tillbaka till en snapshot](48-system-snapshots.md) i stället.

### Ändra en snabbtangent

Du kan ändra nästan varje standardvärde från `~/.config`, som standard-snabbtangenterna. Redigera `~/.config/hypr/bindings.lua` för att till exempel ersätta [Obsidian](https://obsidian.md/) med [Joplin](https://joplinapp.org/) (installera med `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` tar bort den befintliga bindningen innan den lägger till ersättningen. Den tar samma argument som `o.bind`, inklusive launch-hjälpare och bindningsalternativ. Använd `o.bind` för att lägga till en bindning, eller `hl.unbind` för att ta bort en utan att ersätta den.

### Starta dina egna appar med sessionen

Om du vill att något ska köras varje gång du loggar in, som en synkdaemon, en chattapp eller ditt eget skript, lägger du det i `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Det startar kommandot som en del av sessionen, så det städas upp ordentligt när du loggar ut igen.

### Lägg till dina egna shell-exporter, funktioner och alias

Omarchy levereras med en mängd ergonomiska alias och hjälpsamma funktioner, men det är mycket vanligt att vilja lägga till sina egna. Lägg till alias, funktioner och exporter i `~/.bashrc`. Den här filen skrivs inte över vid uppdateringar. Om du vill ändra något av Omarchys standardvärden kan du också göra det säkert här.

### Ange miljövariabler för skrivbordet

Variabler som hela skrivbordet ska se, inklusive grafiska appar, hör hemma i filer under `~/.config/uwsm/env.d/`. Omarchys sessionshjälpare läser dessa Bash-filer innan Hyprland startas. Håll en fungerande terminal öppen medan du redigerar dem. För att inaktivera en override flyttar du den ut ur `env.d`. Se [återställning av inloggning](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) om en ändring hindrar dig från att logga in.

### Lägg till dina egna menyposter

Omarchy-menyn (`Super + Space`) kan utökas med dina egna rader genom att du redigerar `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Poster nycklas med ett punktseparerat id, och det är id:t som placerar dem i trädet, så `personal` visas på rotmenyn och `personal.notes` visas inuti den:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Återanvänd ett befintligt id så åsidosätter du den raden i stället för att lägga till en ny. Filen levereras med alla tillgängliga fält dokumenterade som kommentarer.

### Kör skript vid systemhändelser

Omarchy triggar hooks vid en handfull tillfällen, och du kan hänga dina egna skript på dem. De ligger i `~/.config/omarchy/hooks/<event>.d/`, en katalog per händelse, och varje fil där som inte slutar med `.sample` körs med bash, som din användare, när händelsen inträffar:

| Händelse | När den körs |
| ----- | ------------ |
| `post-boot` | Direkt efter att skrivbordet har startat |
| `post-update` | Nära slutet av `omarchy update`, efter paket, migrationer och omstarter av tjänster, innan mise-verktyg uppdateras |
| `pre-refresh-pacman` | Efter att `omarchy refresh pacman` har synkat om paketkonfigurationen, innan den uppdaterar paket; ett kanalbyte kör den under samma refresh-steg |
| `theme-set` | Efter ett temabyte (temanamn i `$1`) |
| `font-set` | Efter ett teckensnittsbyte (teckensnittsnamn i `$1`) |
| `battery-low` | När batteriet börjar bli lågt (procent i `$1`) |

Var och en av de katalogerna innehåller redan en `.sample`-fil som visar hur en hook ska se ut. Ta bort `.sample` från namnet för att sätta den i arbete. För att installera ett skript du har skrivit någon annanstans använder du `omarchy hook install post-boot ~/my-hook`, som kopierar in det och gör det körbart.

Två saker att notera för pakethookarna:

- `pre-refresh-pacman` är platsen där anpassade repositories eller `IgnorePkg`-rader hör hemma, eftersom den körs före pakettransaktionen.
- En hook som använder `sudo` kommer inte att fråga efter ditt lösenord igen: `post-update` körs medan sudo-behörigheten för `omarchy update` fortfarande är färsk, och `pre-refresh-pacman` körs direkt efter att `omarchy refresh pacman` själv har använt sudo.

### Hacka på själva Omarchy

Lyssna, det här är din dator. Du kan göra vad du vill med den. Men om du insisterar på att ändra Omarchys interna filer, redigera inte `/usr/share/omarchy`. Byt till dev-kanalen via _Update > Channel > Dev_ i stället. Det länkar Omarchy till en git-checkout av källkoden i `~/omarchy`, som du fritt kan ändra så mycket du vill. Det finns ingen här som ska tala om för dig vad du ska göra!
