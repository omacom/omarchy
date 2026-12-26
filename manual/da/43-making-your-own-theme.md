# Lav dit eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Dets hjerte er én fil med farver, `colors.toml`, som Omarchy forvandler til matchende konfigurationer til hver app, den giver tema til. Så længe dit tema ligger i den mappe, er det med i menuen til valg af tema.

Der er tre måder at lave et på:

- **Med en agent.** Vælg _Vibe Studios > Tema_ i agentpanelet, åbn Theme Studio fra appstarteren, eller kør `omarchy studio theme`, og beskriv et udseende, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord, mens din agent arbejder på det. Klik på skrivebordet for at se baggrunden uden vinduer, ændr selv enhver farve eller baggrund, og tryk på _Anvend tema_, når du kan lide det.
- **I hånden.** Kopier et af de eksisterende temaer som udgangspunkt (se i `/usr/share/omarchy/themes`), og justér det derefter til din store fornøjelse.
- **Med Aether.** Den medfølgende Aether-applikation lader dig oprette et nyt tema med en dejlig GUI, hvor du kan lege med farver og søge efter baggrunde. Start den fra appgitteret med `Super + Alt + Space`.

### Hvad colors.toml sætter tema for

Den vigtigste fil, du skal justere, er `colors.toml`. Den definerer det farvesæt, der bruges til at generere konfigurationer til:

- Hele Omarchy-skallen (øverste bjælke, menu, notifikationer, OSD og låseskærm) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-browsere
- Neovim, Helix, VSCode og Obsidian
- Qt-apps, appikonerne, inputmetoden og skærmdelingsvælgeren
- Tastaturbaggrundsbelysningen
- Flere AI-værktøjer (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys tilstand

Hvis du laver et tema med lys tilstand, skal du sætte `mode = "light"` øverst i din `colors.toml`. Så bliver det automatisk parret med lys tilstand for alle apps. (Det virker også at smide en tom fil ved navn `light.mode` i roden af dit tema.)

### Opstarts- og loginskærme

Skærmen, der beder om adgangskoden til drevet ved opstart, og loginskærmen tegner Omarchy-logoet i dit temas `accent`-farve på dets `background`, med adgangskodefeltet i dets `foreground` og `red` ved en forkert adgangskode. Der er ikke noget ekstra, du skal levere til dem, og et temas `unlock.png` eller `preview-unlock.png` bruges ikke. På Apple Silicon-Macs beholder skærmen til adgangskode til drevet Omarchys standardudseende, uanset temaet.

### Sådan giver du tema til apps, som Omarchy ikke dækker

Hvis du bruger en app, der ikke er på listen ovenfor, kan du selv lære Omarchy at give den tema med en skabelon. Smid en fil i `~/.config/omarchy/themed/` opkaldt efter den konfiguration, den genererer, plus en `.tpl`-endelse, og skriv konfigurationen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}` og resten af paletten som pladsholdere. Hver gang du skifter tema, bliver filen genereret igen med det temas farver.

Der ligger en fuldt kommenteret `alacritty.toml.tpl.sample` i den mappe, du kan kopiere fra. Den viser hver variabel, du kan bruge, plus modifikatorerne `_strip` og `_rgb` til apps, der vil have deres farver uden `#` eller som decimal RGB. Dine skabeloner har forrang frem for Omarchys egne, så du kan også bruge dette til at tilsidesætte, hvordan en indbygget app får tema.

### Sådan distribuerer du dit tema

For at dele dit tema skal du lægge det på en offentlig git-server, såsom GitHub. Så kan folk installere det med _Udseende > Tema > Installer_ i Omarchy-menuen (`Super + Space`) med den URL.

Kald repoet `omarchy-[themename]-theme`, så vises temaet korrekt som blot `[themename]` i menuen til valg af tema efter installation. Det `[themename]` bliver temaets mappenavn, så der er regler for det:

- Det skal starte med et bogstav, et ciffer eller en understreg.
- Resten må indeholde bogstaver, cifre, `.`, `_`, `+` og `-`.
- Store bogstaver konverteres til små bogstaver for dig.
- Alt andet, såsom et mellemrum, et anførselstegn eller et ikke-engelsk tegn, afvises ved installation.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` kan alle installeres uden problemer.

Du kan få dit tema føjet til [den ekstra temaside](https://omarchy.org/themes/) ved at sende et pull request til [omarchy-site-repoet](https://github.com/omacom-io/omarchy-site).

### Hvad et installeret tema må indeholde

At installere en andens tema skal ændre, hvordan dit skrivebord ser ud, aldrig hvad det kører. Så Omarchy behandler de to slags temaer forskelligt:

- **Et tema, du selv skriver** i `~/.config/omarchy/themes`, kan indeholde, hvad du har lyst til. Det er din maskine og din fil, og Omarchy anvender det hele.
- **Et tema installeret fra en andens repo** med `omarchy theme install` beholder alt, der er farve, og mister den håndfuld filer, der ville køre kode på din maskine.

Hvad der fjernes fra et installeret tema, og hvorfor:

| Fil | Hvorfor den fjernes |
| --- | --- |
| Enhver `.lua`-fil | Et temas `hyprland.lua` er Lua, som din compositor kører ved login |
| Terminalkonfigurationerne (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfiguration navngiver det program, din terminal starter |
| `vscode.json` | Den navngiver en VSCode-udvidelse, der skal installeres |

Alt andet virker stadig præcis, som temaets forfatter skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, baggrundene og forhåndsvisningerne bevares alle sammen. Kun det, der blev fjernet, bliver genereret igen fra `colors.toml` på din maskine. Så hvis du distribuerer et tema, skal du ikke bygge det op omkring de filer.

Omarchy skelner de to slags fra hinanden ved, om temaet har sit eget git-repo indeni, hvilket er det, `omarchy theme install` efterlader, når den kloner.
