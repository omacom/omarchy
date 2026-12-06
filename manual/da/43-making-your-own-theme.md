# Lav dit eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Dets hjerte er én fil med farver, `colors.toml`, som Omarchy laver til matchende konfigurationer for alle de apps, den giver tema. Så længe dit tema er i den mappe, er det med i menuen til valg af tema.

Der er to måder at lave et på:

- **I hånden.** Kopiér et af de eksisterende temaer som udgangspunkt (kig i `/usr/share/omarchy/themes`), og justér det så efter hjertens lyst.
- **Med Aether.** Den medfølgende Aether-applikation lader dig oprette et nyt tema med en dejlig GUI, hvor du kan lege med farver og søge efter baggrunde. Start den fra app-oversigten på `Super + Alt + Space`.

### Hvad colors.toml sætter tema for

Den vigtigste fil, du skal justere, er `colors.toml`. Den definerer det farvesæt, der bruges til at generere konfigurationer til:

- Hele Omarchy-skallen (øverste bjælke, menu, notifikationer, OSD og låseskærm) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-browsere
- Neovim, Helix, VSCode og Obsidian
- Qt-apps, app-ikonerne, inputmetoden og vælgeren til skærmdeling
- Tastaturets baggrundsbelysning
- Flere AI-værktøjer (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys tilstand

Hvis du laver et tema i lys tilstand, så sæt `mode = "light"` øverst i din `colors.toml`. Så bliver det automatisk parret med lys tilstand for alle appsene. (Det virker også at smide en tom fil ved navn `light.mode` i roden af dit tema.)

### Opstarts- og loginskærme

Skærmen, der beder om adgangskoden til drevet ved opstart, og loginskærmen tegner Omarchy-logoet i dit temas `accent`-farve på dets `background`, med adgangskodefeltet i dets `foreground` og `red` ved en forkert adgangskode. Der er ikke noget ekstra, du skal levere til dem, og et temas `unlock.png` eller `preview-unlock.png` bliver ikke brugt. På Apple Silicon Macs beholder skærmen med adgangskoden til drevet Omarchys standardudseende uanset temaet.

### Tema til apps, som Omarchy ikke dækker

Hvis du bruger en app, der ikke er på listen ovenfor, kan du selv lære Omarchy at give den tema med en skabelon. Smid en fil i `~/.config/omarchy/themed/` opkaldt efter den konfiguration, den genererer, plus filendelsen `.tpl`, og skriv konfigurationen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}` og resten af paletten som pladsholdere. Hver gang du skifter tema, bliver filen genereret igen med det temas farver.

Der ligger en fuldt kommenteret `alacritty.toml.tpl.sample` i den mappe, du kan kopiere fra. Den lister alle de variabler, du kan bruge, plus modifikatorerne `_strip` og `_rgb` til apps, der vil have deres farver uden `#` eller som decimal RGB. Dine skabeloner har forrang frem for Omarchys egne, så du kan også bruge det til at tilsidesætte, hvordan en indbygget app får tema.

### Distribuér dit tema

For at dele dit tema skal du lægge det på en offentlig git-server, f.eks. GitHub. Så kan folk installere det med den URL via _Install > Style > Theme_ i Omarchy-menuen (`Super + Space`).

Navngiv repo'et `omarchy-[themename]-theme`, så vises temaet korrekt som blot `[themename]` i menuen til valg af tema efter installationen. Det `[themename]` bliver temaets mappenavn, så der gælder regler for det:

- Det skal starte med et bogstav, et ciffer eller en understreg.
- Resten må indeholde bogstaver, cifre, `.`, `_`, `+` og `-`.
- Store bogstaver bliver gjort til små bogstaver for dig.
- Alt andet, f.eks. et mellemrum, et anførselstegn eller et ikke-engelsk tegn, bliver afvist på installationstidspunktet.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` installerer alle uden problemer.

Du kan få dit tema føjet til [siden med ekstra temaer](https://omarchy.org/themes/) ved at sende en pull request til [omarchy-site-repo'et](https://github.com/omacom-io/omarchy-site).

### Hvad et installeret tema må indeholde

At installere en andens tema bør ændre, hvordan dit skrivebord ser ud, aldrig hvad det kører. Derfor behandler Omarchy de to slags temaer forskelligt:

- **Et tema, du selv skriver** i `~/.config/omarchy/themes`, må indeholde lige, hvad du har lyst til. Det er din maskine og din fil, og Omarchy anvender det hele.
- **Et tema installeret fra en andens repo** med `omarchy theme install` beholder alt, der er farve, og mister den håndfuld filer, der ville køre kode på din maskine.

Hvad der bliver fjernet fra et installeret tema, og hvorfor:

| Fil | Hvorfor den bliver fjernet |
| --- | --- |
| Enhver `.lua`-fil | Et temas `hyprland.lua` er Lua, som din compositor kører ved login |
| Terminalkonfigurationerne (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfiguration angiver det program, din terminal starter |
| `vscode.json` | Den angiver en VSCode-udvidelse, der skal installeres |

Alt andet virker stadig præcis, som temaets forfatter skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, baggrundene og forhåndsvisningerne bliver alle beholdt. Kun det, der blev fjernet, bliver genereret igen ud fra `colors.toml` på din maskine. Så hvis du distribuerer et tema, skal du ikke bygge det op omkring de filer.

Omarchy kender de to slags fra hinanden på, om temaet har sit eget git-repo indeni, hvilket er det, `omarchy theme install` efterlader, når det kloner.
