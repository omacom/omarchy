# Lav dit eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Dets hjerte er én fil med farver, `colors.toml`, som Omarchy laver til matchende konfigurationer for hver app, den sætter tema på. Så længe dit tema ligger i den mappe, er det med i menuen til valg af tema.

Der er tre måder at lave et på:

- **Med en agent.** Vælg _Vibe Studios > Theme_ i agentpanelet, åbn Theme Studio fra appstarteren, eller kør `omarchy studio theme`, og beskriv et udseende, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord, mens din agent arbejder på det. Klik på skrivebordet for at se menuen og panelerne, og igen for kun at se baggrunden, ændr selv en farve eller baggrund, og tryk på _Apply theme_, når du kan lide det. Sæt flueben ved _A full theme_ for at få et med alt, hvad et tema kan indeholde: lyst og mørkt, vindueshjørner, mellemrum og kanter, animationer, gennemsigtige terminaler, menuer, markører og logoer. _In this theme_ viser, hvad et tema har, og tilføjer det, det mangler, så et simpelt et kan vokse senere.
- **I hånden.** Kopiér et af de eksisterende temaer som udgangspunkt (se i `/usr/share/omarchy/themes`), og justér derefter løs til din store fornøjelse.
- **Med Aether.** Den medfølgende Aether-applikation lader dig oprette et nyt tema med en dejlig GUI, hvor du kan lege med farver og søge efter baggrunde. Start den fra appgitteret på `Super + Alt + Space`.

### Hvad `colors.toml` sætter tema på

Den vigtigste fil, du skal justere, er `colors.toml`. Den definerer det farvesæt, der bruges til at generere konfigurationer for:

- Hele Omarchy-skallen (øverste bjælke, menu, notifikationer, OSD og låseskærm) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-browsere
- Neovim, Helix, VSCode og Obsidian
- Qt-apps, appikonerne, inputmetoden og vælgeren til skærmdeling
- Baggrundsbelysningen på tastaturet
- Flere AI-værktøjer (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys tilstand

Hvis du laver et tema med lys tilstand, skal du sætte `mode = "light"` øverst i din `colors.toml`. Derefter bliver det automatisk parret med lys tilstand for alle apps. (Det virker også at smide en tom fil ved navn `light.mode` i roden af dit tema.)

### Opstarts- og loginskærme

Skærmen, der beder om drevadgangskoden ved opstart, og loginskærmen tegner Omarchy-logoet i dit temas `accent`-farve på dets `background`, med adgangskodefeltet i dets `foreground` og `red` ved en forkert adgangskode. Der er ikke noget ekstra at levere til dem, og et temas `unlock.png` eller `preview-unlock.png` bliver ikke brugt. På Apple Silicon Macs beholder skærmen til drevadgangskode Omarchys standardudseende, uanset temaet.

### Opstartslyd

Et tema kan hilse på dig med en lyd, når du logger ind. Tilføj en `startup.mp3`, `startup.ogg` eller `startup.wav` på cirka to sekunder i roden af dit tema; alt efter to et halvt sekund bliver skåret af. Opstartslyde er slået fra, indtil du slår dem til under _Appearance > Sounds > Startup_, som også afspiller det nuværende temas lyd, så du kan høre den. Kør `omarchy theme startup sound play` for at høre den igen.

### Tema til apps, som Omarchy ikke dækker

Hvis du bruger en app, der ikke er på listen ovenfor, kan du selv lære Omarchy at sætte tema på den med en skabelon. Smid en fil i `~/.config/omarchy/themed/` opkaldt efter den konfiguration, den genererer, plus en `.tpl`-endelse, og skriv konfigurationen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til og med `{{ color15 }}` og resten af paletten som pladsholdere. Hver gang du skifter tema, bliver filen genereret igen med det temas farver.

Der ligger en fuldt kommenteret `alacritty.toml.tpl.sample` i den mappe, du kan kopiere fra. Den lister hver variabel, du kan bruge, plus modifikatorerne `_strip` og `_rgb` til apps, der vil have deres farver uden `#` eller som decimale RGB. Dine skabeloner har forrang over Omarchys egne, så du kan også bruge dette til at tilsidesætte, hvordan en indbygget app får tema på.

### Sådan distribuerer du dit tema

For at dele dit tema skal du lægge det på en offentlig git-server, f.eks. GitHub. Derefter kan folk installere det med _Appearance > Theme > Install_ i Omarchy-menuen (`Super + Space`) med den URL.

Navngiv repoet `omarchy-[themename]-theme`, og temaet vises korrekt som kun `[themename]` i menuen til valg af tema efter installationen. Det `[themename]` bliver temaets mappenavn, så der er regler for det:

- Det skal starte med et bogstav, et ciffer eller en understreg.
- Resten må indeholde bogstaver, cifre, `.`, `_`, `+` og `-`.
- Store bogstaver bliver gjort til små for dig.
- Alt andet, f.eks. et mellemrum, et anførselstegn eller et ikke-engelsk tegn, bliver afvist ved installationen.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` installerer alle fint.

Du kan få dit tema tilføjet til [siden med ekstra temaer](https://omarchy.org/themes/) ved at sende en pull request til [omarchy-site-repoet](https://github.com/omacom-io/omarchy-site).

### Hvad et installeret tema kan indeholde

At installere en andens tema bør ændre, hvordan dit skrivebord ser ud, aldrig hvad det kører. Så Omarchy behandler de to slags temaer forskelligt:

- **Et tema, du selv skriver** i `~/.config/omarchy/themes`, kan indeholde, hvad du vil. Det er din maskine og din fil, og Omarchy anvender det hele.
- **Et tema installeret fra en andens repo** med `omarchy theme install` beholder alt, der er farve, og mister den håndfuld filer, der ville køre kode på din maskine.

Hvad der bliver droppet fra et installeret tema, og hvorfor:

| Fil | Hvorfor den droppes |
| --- | --- |
| Enhver `.lua`-fil | Et temas `hyprland.lua` er Lua, som din compositor kører ved login |
| Terminalkonfigurationerne (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfiguration navngiver det program, din terminal starter |
| `vscode.json` | Den navngiver en VSCode-udvidelse, der skal installeres |

Medmindre temaet har en `theme.toml`, virker alt andet stadig præcis, som temaets forfatter skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, baggrundene og forhåndsvisningerne bliver alle beholdt. Kun det, der blev droppet, bliver genereret igen fra `colors.toml` på din maskine. Så hvis du distribuerer et tema, skal du ikke bygge det op omkring de filer. Læg i stedet det samme udseende i en `theme.toml`, og de virker for alle, der installerer det.

Omarchy kender forskel på de to slags på, om temaet har sit eget git-repo inde i sig, hvilket er det, `omarchy theme install` efterlader, når det kloner.

## Én fil til hele temaet

En `theme.toml` kan indeholde alt: farverne, hvor gennemsigtige terminaler er, vinduernes layout, mellemrum, hjørner, skygger og animationer, bjælken, menuen og panelerne, musemarkørerne og logoet i About. Derefter ligger kun billederne ved siden af den, og de ældre filer bliver ignoreret. Den kan også indeholde en lys og en mørk version af temaet:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Skift mellem dem med `omarchy theme mode light` og `omarchy theme mode dark`. [Alle indstillinger er listet her](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
