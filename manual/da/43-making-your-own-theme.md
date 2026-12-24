# Lav dit eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Dets hjerte er én fil med farver, `colors.toml`, som Omarchy laver om til matchende konfigurationer til hver app, det sætter tema for. Så længe dit tema ligger i den mappe, er det med i menuen til valg af tema.

Der er tre måder at lave et på:

- **Med en agent.** Vælg _Lav noget fedt > Theme_ i agentpanelet, åbn Theme Studio fra appstarteren, eller kør `omarchy studio theme`, og beskriv et udseende, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord, mens din agent arbejder på det. Klik på skrivebordet for at se baggrunden uden vinduer, ændr selv en farve eller baggrund, og tryk på _Apply theme_, når du kan lide det.
- **I hånden.** Kopiér et af de eksisterende temaer som udgangspunkt (se i `/usr/share/omarchy/themes`), og justér derefter løs, til du er glad.
- **Med Aether.** Den medfølgende Aether-applikation lader dig oprette et nyt tema med en dejlig GUI, hvor du kan lege med farver og søge efter baggrunde. Start den fra appoversigten med `Super + Alt + Space`.

### Hvad colors.toml sætter tema for

Den vigtigste fil, du skal justere, er `colors.toml`. Den definerer det farvesæt, der bruges til at generere konfigurationer til:

- Hele Omarchy-skallen (øverste bjælke, menu, notifikationer, OSD og låseskærm) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-browsere
- Neovim, Helix, VSCode og Obsidian
- Qt-apps, appikonerne, inputmetoden og vælgeren til skærmdeling
- Tastaturets baggrundsbelysning
- Flere AI-værktøjer (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys tilstand

Hvis du laver et tema med lys tilstand, skal du sætte `mode = "light"` øverst i din `colors.toml`. Så bliver det automatisk parret med lys tilstand for alle appsene. (At lægge en tom fil med navnet `light.mode` i roden af dit tema virker også.)

### Opstarts- og loginskærme

Skærmen, der beder om drevets adgangskode ved opstart, og loginskærmen tegner Omarchy-logoet i dit temas `accent`-farve på dets `background`, med adgangskodefeltet i dets `foreground` og `red` ved en forkert adgangskode. Du skal ikke levere noget ekstra til dem, og et temas `unlock.png` eller `preview-unlock.png` bliver ikke brugt. På Apple Silicon Macs beholder skærmen til drevets adgangskode Omarchys standardudseende, uanset temaet.

### Sådan sætter du tema for apps, som Omarchy ikke dækker

Hvis du bruger en app, der ikke er på listen ovenfor, kan du selv lære Omarchy at sætte tema for den med en skabelon. Læg en fil i `~/.config/omarchy/themed/` opkaldt efter den konfiguration, den genererer, plus filendelsen `.tpl`, og skriv konfigurationen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til og med `{{ color15 }}` og resten af paletten som pladsholdere. Hver gang du skifter tema, bliver filen genereret igen med det temas farver.

Der ligger en fuldt kommenteret `alacritty.toml.tpl.sample` i den mappe, som du kan kopiere fra. Den viser hver variabel, du kan bruge, plus modifikatorerne `_strip` og `_rgb` til apps, der vil have deres farver uden `#` eller som decimal RGB. Dine skabeloner har forrang frem for Omarchys egne, så du kan også bruge dette til at tilsidesætte, hvordan en indbygget app får sit tema.

### Sådan distribuerer du dit tema

For at dele dit tema skal du lægge det på en offentlig git-server, som GitHub. Så kan folk installere det med den URL via _Installér > Stil > Tema_ i Omarchy-menuen (`Super + Space`).

Navngiv repoet `omarchy-[themename]-theme`, så vises temaet korrekt som bare `[themename]` i menuen til valg af tema efter installationen. Det `[themename]` bliver temaets mappenavn, så der gælder regler for det:

- Det skal starte med et bogstav, et tal eller en understreg.
- Resten må indeholde bogstaver, tal, `.`, `_`, `+` og `-`.
- Store bogstaver bliver lavet til små for dig.
- Alt andet, som et mellemrum, et anførselstegn eller et ikke-engelsk tegn, bliver afvist ved installationen.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` kan alle installeres uden problemer.

Du kan få dit tema tilføjet til [siden med ekstra temaer](https://omarchy.org/themes/) ved at sende en pull request til [omarchy-site-repoet](https://github.com/omacom-io/omarchy-site).

### Hvad et installeret tema kan indeholde

At installere en andens tema bør ændre, hvordan dit skrivebord ser ud, aldrig hvad det kører. Derfor behandler Omarchy de to slags temaer forskelligt:

- **Et tema, du selv skriver** i `~/.config/omarchy/themes`, kan indeholde lige, hvad du vil. Det er din maskine og din fil, og Omarchy anvender det hele.
- **Et tema installeret fra en andens repo** med `omarchy theme install` beholder alt, der er farve, og mister den håndfuld filer, der ville køre kode på din maskine.

Hvad der bliver fjernet fra et installeret tema, og hvorfor:

| Fil | Hvorfor den bliver fjernet |
| --- | --- |
| Enhver `.lua`-fil | Et temas `hyprland.lua` er Lua, som din compositor kører ved login |
| Terminalkonfigurationerne (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfiguration navngiver det program, din terminal starter |
| `vscode.json` | Den navngiver en VSCode-udvidelse, der skal installeres |

Alt andet virker stadig præcis, som temaets forfatter skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, baggrundene og forhåndsvisningerne bliver alle beholdt. Kun det, der blev fjernet, bliver genereret igen fra `colors.toml` på din maskine. Så hvis du distribuerer et tema, skal du ikke bygge det op omkring de filer.

Omarchy kender de to slags fra hinanden på, om temaet har sit eget git-repo inde i sig, hvilket er det, `omarchy theme install` efterlader, når det kloner.
